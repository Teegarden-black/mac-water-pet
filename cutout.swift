import AppKit
import CoreImage
import Vision

/// Removes solid/near-white or studio backgrounds into a clean alpha-transparent PNG,
/// using macOS Vision VNGenerateForegroundInstanceMaskRequest when available,
/// with an edge-connected flood-fill alpha-matting fallback that preserves interior whites (eyes/clothes).
func removeBackground(inputPath: String, outputPath: String) throws {
    let url = URL(fileURLWithPath: inputPath)
    guard let nsImage = NSImage(contentsOf: url),
          let cgImage = nsImage.cgImage(forProposedRect: nil, context: nil, hints: nil) else {
        throw NSError(domain: "Cutout", code: 1, userInfo: [NSLocalizedDescriptionKey: "Failed to load image: \(inputPath)"])
    }

    var resultCG: CGImage? = nil

    // 1. Try Apple Vision Foreground Instance Mask (macOS 14+)
    if #available(macOS 14.0, *) {
        let request = VNGenerateForegroundInstanceMaskRequest()
        let handler = VNImageRequestHandler(cgImage: cgImage, options: [:])
        do {
            try handler.perform([request])
            if let obs = request.results?.first {
                let maskedBuffer = try obs.generateMaskedImage(
                    ofInstances: obs.allInstances,
                    from: handler,
                    croppedToInstancesExtent: false
                )
                let ciImage = CIImage(cvPixelBuffer: maskedBuffer)
                let ciCtx = CIContext(options: [.useSoftwareRenderer: false])
                resultCG = ciCtx.createCGImage(ciImage, from: ciImage.extent)
            }
        } catch {
            // Fall back to corner flood-fill matting below
        }
    }

    // 2. Fallback (or if Vision returned mostly empty): Corner-seeded connected flood-fill matting
    if resultCG == nil || isMostlyEmpty(resultCG!) {
        resultCG = floodFillWhiteBackground(cgImage: cgImage)
    }

    guard let rawUncropped = resultCG else {
        throw NSError(domain: "Cutout", code: 2, userInfo: [NSLocalizedDescriptionKey: "Masking failed"])
    }

    // 2.5 Clean small trapped pure-white background holes (e.g. inside hair strand gaps & rope loops)
    // while protecting face/eyes, inner collar, socks, and large objects like cushions.
    let finalUncropped = removeTrappedWhitePockets(cgImage: rawUncropped) ?? rawUncropped

    // 3. Tight crop to non-transparent bounding box with proportional padding so all stages align nicely
    let cropped = cropToAlphaBounds(cgImage: finalUncropped, targetCanvas: 512, paddingFraction: 0.06)

    let rep = NSBitmapImageRep(cgImage: cropped)
    guard let pngData = rep.representation(using: .png, properties: [:]) else {
        throw NSError(domain: "Cutout", code: 3, userInfo: [NSLocalizedDescriptionKey: "PNG encode failed"])
    }
    try pngData.write(to: URL(fileURLWithPath: outputPath))
}

func isMostlyEmpty(_ cg: CGImage) -> Bool {
    let w = cg.width, h = cg.height
    guard w > 0, h > 0 else { return true }
    var buf = [UInt8](repeating: 0, count: w * h * 4)
    guard let ctx = CGContext(
        data: &buf, width: w, height: h,
        bitsPerComponent: 8, bytesPerRow: w * 4,
        space: CGColorSpaceCreateDeviceRGB(),
        bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue
    ) else { return true }
    ctx.draw(cg, in: CGRect(x: 0, y: 0, width: w, height: h))
    var opaqueCount = 0
    for i in stride(from: 3, to: buf.count, by: 16) {
        if buf[i] > 40 { opaqueCount += 1 }
    }
    let sampled = (w * h) / 4
    return opaqueCount < sampled / 25 // less than 4% foreground
}

func floodFillWhiteBackground(cgImage: CGImage) -> CGImage? {
    let w = cgImage.width
    let h = cgImage.height
    var pixels = [UInt8](repeating: 0, count: w * h * 4)
    let colorSpace = CGColorSpaceCreateDeviceRGB()
    guard let ctx = CGContext(
        data: &pixels, width: w, height: h,
        bitsPerComponent: 8, bytesPerRow: w * 4,
        space: colorSpace,
        bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue
    ) else { return nil }
    ctx.draw(cgImage, in: CGRect(x: 0, y: 0, width: w, height: h))

    // Sample corner color (typically white #FFFFFF)
    let bgR = Int(pixels[0]), bgG = Int(pixels[1]), bgB = Int(pixels[2])

    func colorDist(_ idx: Int) -> Int {
        let dr = abs(Int(pixels[idx]) - bgR)
        let dg = abs(Int(pixels[idx + 1]) - bgG)
        let db = abs(Int(pixels[idx + 2]) - bgB)
        return max(dr, max(dg, db))
    }

    var visited = [Bool](repeating: false, count: w * h)
    var isBg = [Bool](repeating: false, count: w * h)
    var queue = [Int]()
    queue.reserveCapacity(w * h / 2)

    let seeds = [0, w - 1, (h - 1) * w, (h - 1) * w + (w - 1), w / 2, (h - 1) * w + w / 2]
    for s in seeds where s >= 0 && s < w * h {
        if !visited[s] && colorDist(s * 4) < 34 {
            visited[s] = true
            queue.append(s)
        }
    }

    var head = 0
    let dirs = [-1, 1, -w, w]
    while head < queue.count {
        let cur = queue[head]
        head += 1
        isBg[cur] = true
        let cx = cur % w
        for d in dirs {
            if d == -1 && cx == 0 { continue }
            if d == 1 && cx == w - 1 { continue }
            let nxt = cur + d
            if nxt >= 0 && nxt < w * h && !visited[nxt] {
                if colorDist(nxt * 4) < 28 {
                    visited[nxt] = true
                    queue.append(nxt)
                }
            }
        }
    }

    // Apply transparent alpha to background + 1px soft feather on boundary
    for i in 0..<(w * h) {
        if isBg[i] {
            let p = i * 4
            pixels[p] = 0
            pixels[p + 1] = 0
            pixels[p + 2] = 0
            pixels[p + 3] = 0
        } else {
            let cx = i % w, cy = i / w
            var touchesBg = false
            if cx > 0 && isBg[i - 1] { touchesBg = true }
            else if cx < w - 1 && isBg[i + 1] { touchesBg = true }
            else if cy > 0 && isBg[i - w] { touchesBg = true }
            else if cy < h - 1 && isBg[i + w] { touchesBg = true }
            if touchesBg {
                let dist = colorDist(i * 4)
                if dist < 60 {
                    let alphaScale = Float(dist) / 60.0
                    let p = i * 4
                    pixels[p] = UInt8(Float(pixels[p]) * alphaScale)
                    pixels[p + 1] = UInt8(Float(pixels[p + 1]) * alphaScale)
                    pixels[p + 2] = UInt8(Float(pixels[p + 2]) * alphaScale)
                    pixels[p + 3] = UInt8(Float(pixels[p + 3]) * alphaScale)
                }
            }
        }
    }

    return ctx.makeImage()
}

func removeTrappedWhitePockets(cgImage: CGImage) -> CGImage? {
    let w = cgImage.width, h = cgImage.height
    var buf = [UInt8](repeating: 0, count: w * h * 4)
    let space = CGColorSpaceCreateDeviceRGB()
    guard let ctx = CGContext(
        data: &buf, width: w, height: h,
        bitsPerComponent: 8, bytesPerRow: w * 4,
        space: space,
        bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue
    ) else { return nil }
    ctx.draw(cgImage, in: CGRect(x: 0, y: 0, width: w, height: h))

    var visited = [Bool](repeating: false, count: w * h)
    let dirs = [-1, 1, -w, w]

    func isPureWhite(_ p: Int) -> Bool {
        return buf[p + 3] > 180 && buf[p] >= 244 && buf[p + 1] >= 244 && buf[p + 2] >= 244
    }

    // Protected regions (normalized 0..1): face/eyes, V-neck collar, and socks
    func isProtectedZone(_ nx: Double, _ ny: Double) -> Bool {
        // Face & eyes
        if nx >= 0.34 && nx <= 0.66 && ny >= 0.24 && ny <= 0.54 { return true }
        // V-neck white collar
        if nx >= 0.43 && nx <= 0.57 && ny >= 0.50 && ny <= 0.68 { return true }
        // Socks near feet
        if nx >= 0.32 && nx <= 0.62 && ny >= 0.76 && ny <= 0.96 { return true }
        return false
    }

    for start in 0..<(w * h) {
        if visited[start] || !isPureWhite(start * 4) { continue }
        var comp = [Int]()
        var queue = [start]
        visited[start] = true
        var head = 0
        var touchesProtected = false
        var boundaryTotal = 0
        var boundaryDarkInk = 0

        while head < queue.count {
            let cur = queue[head]
            head += 1
            comp.append(cur)
            let cx = cur % w, cy = cur / w
            if isProtectedZone(Double(cx) / Double(w), Double(cy) / Double(h)) {
                touchesProtected = true
            }
            for d in dirs {
                if d == -1 && cx == 0 { continue }
                if d == 1 && cx == w - 1 { continue }
                let nxt = cur + d
                if nxt >= 0 && nxt < w * h {
                    let np = nxt * 4
                    if isPureWhite(np) {
                        if !visited[nxt] {
                            visited[nxt] = true
                            queue.append(nxt)
                        }
                    } else {
                        boundaryTotal += 1
                        // True background holes sit directly against dark cel-shaded ink outlines (or already-transparent bg),
                        // whereas white hair/fur/clothes/water-gloss border soft grey/silver/cyan shading!
                        let lum = (Int(buf[np]) + Int(buf[np + 1]) + Int(buf[np + 2])) / 3
                        if buf[np + 3] < 40 || lum < 135 {
                            boundaryDarkInk += 1
                        }
                    }
                }
            }
        }

        let darkRatio = boundaryTotal > 0 ? Double(boundaryDarkInk) / Double(boundaryTotal) : 0.0
        if !touchesProtected && darkRatio > 0.78 && comp.count < 3600 {
            for idx in comp {
                let p = idx * 4
                buf[p] = 0; buf[p + 1] = 0; buf[p + 2] = 0; buf[p + 3] = 0
            }
        }
    }

    // Soften remaining outer 1px pure-white fringe adjacent to transparent pixels
    let copyBuf = buf
    for y in 1..<(h - 1) {
        for x in 1..<(w - 1) {
            let i = y * w + x
            let p = i * 4
            if copyBuf[p + 3] > 0 && copyBuf[p] >= 240 && copyBuf[p + 1] >= 240 && copyBuf[p + 2] >= 240 {
                if copyBuf[(i - 1) * 4 + 3] == 0 || copyBuf[(i + 1) * 4 + 3] == 0 ||
                   copyBuf[(i - w) * 4 + 3] == 0 || copyBuf[(i + w) * 4 + 3] == 0 {
                    buf[p] = 0; buf[p + 1] = 0; buf[p + 2] = 0; buf[p + 3] = 0
                }
            }
        }
    }

    return ctx.makeImage()
}

func cropToAlphaBounds(cgImage: CGImage, targetCanvas: Int, paddingFraction: CGFloat) -> CGImage {
    let w = cgImage.width, h = cgImage.height
    var buf = [UInt8](repeating: 0, count: w * h * 4)
    let space = CGColorSpaceCreateDeviceRGB()
    guard let ctx = CGContext(
        data: &buf, width: w, height: h,
        bitsPerComponent: 8, bytesPerRow: w * 4,
        space: space,
        bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue
    ) else { return cgImage }
    ctx.draw(cgImage, in: CGRect(x: 0, y: 0, width: w, height: h))

    var minX = w, minY = h, maxX = 0, maxY = 0
    for y in 0..<h {
        for x in 0..<w {
            let a = buf[(y * w + x) * 4 + 3]
            if a > 20 {
                if x < minX { minX = x }
                if x > maxX { maxX = x }
                if y < minY { minY = y }
                if y > maxY { maxY = y }
            }
        }
    }
    if minX >= maxX || minY >= maxY { return cgImage }

    // Note: CGContext buffer row 0 is top of image when drawn in standard coords; convert to CGImage cropping rect
    let cropW = maxX - minX + 1
    let cropH = maxY - minY + 1
    // In CGBitmapContext, y=0 in buffer corresponds to bottom of CGContext coordinate space,
    // which corresponds to y = (h - 1 - maxY) in CGImage top-left coordinates!
    let cgRect = CGRect(x: minX, y: minY, width: cropW, height: cropH)
    // Wait: let's draw directly from cgImage into a clean square targetCanvas using calculated scale!
    // Even cleaner: create an NSImage/CGContext of targetCanvas x targetCanvas, bottom-aligned so feet rest consistently!
    guard let outCtx = CGContext(
        data: nil, width: targetCanvas, height: targetCanvas,
        bitsPerComponent: 8, bytesPerRow: targetCanvas * 4,
        space: space,
        bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue
    ) else { return cgImage }

    outCtx.interpolationQuality = .high
    // Verify crop orientation by cropping from ctx.makeImage()!
    // In CGBitmapContext memory, row 0 is TOP of the bitmap! And CGImage.cropping(to:) ALSO uses top-left origin!
    guard let cleanFull = ctx.makeImage(),
          let subImg = cleanFull.cropping(to: cgRect) else { return cgImage }

    let pad = CGFloat(targetCanvas) * paddingFraction
    let availW = CGFloat(targetCanvas) - pad * 2
    let availH = CGFloat(targetCanvas) - pad * 2
    let scale = min(availW / CGFloat(cropW), availH / CGFloat(cropH))
    let drawW = CGFloat(cropW) * scale
    let drawH = CGFloat(cropH) * scale
    let drawX = (CGFloat(targetCanvas) - drawW) / 2.0
    // Bottom-align with bottom padding so the character's feet/base sit steadily on the same baseline!
    let drawY = pad

    outCtx.draw(subImg, in: CGRect(x: drawX, y: drawY, width: drawW, height: drawH))
    return outCtx.makeImage() ?? cgImage
}

let args = CommandLine.arguments
if args.count < 3 {
    fputs("Usage: cutout <input> <output>\n", stderr)
    exit(1)
}
do {
    try removeBackground(inputPath: args[1], outputPath: args[2])
    print("Saved transparent cutout -> \(args[2])")
} catch {
    fputs("Error: \(error.localizedDescription)\n", stderr)
    exit(1)
}
