import AppKit
import SwiftUI
import Vision
import CoreImage
import UniformTypeIdentifiers

// MARK: - Character Profile Definition

struct CharacterProfile: Identifiable, Equatable {
    let id: String
    let name: String
    let subtitle: String
    let icon: String
    let stageLabels: [String]
    let stageQuotes: [[String]]
    let reminderQuote: String
}

let BUILTIN_PROFILES: [CharacterProfile] = [
    CharacterProfile(
        id: "shaosiyuan",
        name: "少司缘",
        subtitle: "王者荣耀 · 聆愿之祝",
        icon: "🌸",
        stageLabels: ["0% 缺水趴睡", "40% 睡醒捧杯", "80% 元气牵缘", "100% 满水冒心"],
        stageQuotes: [
            [
                "唔……云梦泽都要干涸啦，快陪小缘喝口水嘛～",
                "口好渴呀，红绳都系不动咯……",
                "小红和小蓝都渴趴下啦，来杯温水吧！"
            ],
            [
                "吨吨吨～今日良缘签：宜多喝温水！",
                "活过来啦～再喝几口精神更好哦！",
                "小蓝记下笔记：今日饮水进度稳步上升～"
            ],
            [
                "因缘际会，水到渠成！今天状态超棒✨",
                "红绳摇呀摇～离今日饮水目标越来越近啦！",
                "精神百倍！今天的业绩和水分都要拉满～"
            ],
            [
                "哇！今日饮水大圆满，赐你一朵小红花♡",
                "元气满满！良缘与健康都向你奔来啦✨",
                "满分达成！小红和小蓝都在为你欢呼呢♡"
            ]
        ],
        reminderQuote: "🔔 叮铃～牵缘巫祝提醒：专注很久啦，快喝杯水补充元气吧！"
    ),
    CharacterProfile(
        id: "sunflower",
        name: "向日葵盆栽",
        subtitle: "经典桌面绿植同款",
        icon: "🌻",
        stageLabels: ["0% 破土嫩芽", "25% 含苞待放", "55% 初绽向阳", "90% 盛放金葵"],
        stageQuotes: [
            ["泥土有点干啦，浇口水让我发芽吧🌱", "只要一点点水分，我就能努力长大哦！"],
            ["长出小花苞啦！谢谢你的灌溉💧", "吸收水分中……很快就能开花咯！"],
            ["花瓣展开啦！今天也是向阳生长的一天☀️", "再喝两杯水，就能开成最大的向日葵啦！"],
            ["满水盛放🌻！今天的你和向日葵一样耀眼✨", "水分充足，满满光合作用正能量！"]
        ],
        reminderQuote: "🌱 小向日葵晃了晃叶子：该给自己浇杯水休息一下啦！"
    ),
    CharacterProfile(
        id: "texas",
        name: "德克萨斯",
        subtitle: "明日方舟 · 企鹅物流",
        icon: "🐺",
        stageLabels: ["0% 困倦小憩", "40% 日常待机", "80% 整装待发", "100% 状态全满"],
        stageQuotes: [
            ["……有点渴了。工作再忙也别勉强自己。", "企鹅物流休息时间，先去倒杯水吧。"],
            ["嗯，温水就很好。继续保持节奏吧。", "Pocky 分你一根，顺便把这杯水喝完。"],
            ["状态不错。离今天的目标只差一点了。", "补充水分也是战术的一环，干得漂亮。"],
            ["今日饮水目标达成。好好休息一下吧，博士。", "满分表现。接下来的委托也交给我吧。"]
        ],
        reminderQuote: "🔔 德克萨斯轻轻敲了敲桌面：……该喝水了，博士。"
    ),
    CharacterProfile(
        id: "lappland",
        name: "拉普兰德",
        subtitle: "明日方舟 · 叙拉古之狼",
        icon: "⚔️",
        stageLabels: ["0% 慵懒打盹", "40% 悠闲品茶", "80% 兴致高昂", "100% 狂欢干杯"],
        stageQuotes: [
            ["哈……再不喝水就要无聊到睡着咯！", "喂喂，嘴唇都干了，快去倒杯水来！"],
            ["不错嘛，千层酥配温水也别有一番风味～", "就是这样，再多喝几口精神起来吧！"],
            ["哈哈！德克萨斯做得到这么快喝完大半目标吗？", "状态渐入佳境了嘛，再来一杯如何？"],
            ["太棒了！今天的饮水挑战完美拿下，干杯✨", "满分！明天也要继续陪我玩这场喝水游戏哦！"]
        ],
        reminderQuote: "🔔 拉普兰德凑近提醒：哈！再不喝水的话，我可要替你喝光咯！"
    ),
    CharacterProfile(
        id: "peashooter",
        name: "豌豆射手",
        subtitle: "植物大战僵尸 · 进化链",
        icon: "🌱",
        stageLabels: ["0% 微蔫豌豆", "40% 寒冰射手", "80% 双重射手", "100% 三线射手"],
        stageQuotes: [
            ["噗……叶子都快晒干啦，快浇杯水救救小豌豆💧", "没水连一颗豌豆都吐不出来咯，先喝口水吧！"],
            ["哇凉飕飕❄️！进化成「寒冰射手」，瞬间清醒！", "冰晶凝结完毕～多喝水才能保持透心凉战斗力！"],
            ["啵啵！水分充足长出两个头，「双重射手」前后戒备🌿", "双倍水分，双倍火力！僵尸和口渴都别想靠近！"],
            ["芜湖！「三线射手」满水合体，三路火力全开✨", "今日浇水大丰收！三个小脑袋一起为你欢呼🎉"]
        ],
        reminderQuote: "🌱 一大波口渴正在接近！快喝杯水给豌豆射手补充能量吧！"
    ),
    CharacterProfile(
        id: "cattail",
        name: "猫尾草",
        subtitle: "植物大战僵尸 · 睡莲香蒲",
        icon: "🐱",
        stageLabels: ["0% 趴睡幼喵", "40% 经典香蒲", "80% 电击进阶", "100% 莲花觉醒"],
        stageQuotes: [
            ["呜……睡莲底下的池水都要干啦，快浇杯水救喵💧", "没水浮不起来咯，香蒲小尾巴都耷拉啦……"],
            ["汪汪！（没错我汪汪叫～）池水清凉，精神百倍🐾", "睡莲叶上露珠满满，全屏追踪口渴目标！"],
            ["滋滋⚡！升级「电击针刺」装扮，补水电力全开！", "护目镜就位！再喝两口就能触发能量豆大招啦～"],
            ["喵呜✨！满水盛开粉荷花，水晶激光尾火力全开👑", "今日浇水大圆满！戴上小皇冠为你欢呼🎉"]
        ],
        reminderQuote: "🐱 猫尾草摇了摇香蒲尾巴：汪汪！池塘水位下降，快喝杯水补充水分吧！"
    )
]

// MARK: - Image Cutout Helper (Built-in Vision AI + Flood-Fill Fallback)

enum PetImageProcessor {
    static func processImportedImage(from sourceURL: URL, autoRemoveBG: Bool) -> NSImage? {
        guard let nsImage = NSImage(contentsOf: sourceURL),
              let cgImage = nsImage.cgImage(forProposedRect: nil, context: nil, hints: nil) else {
            return nil
        }
        if !autoRemoveBG {
            return nsImage
        }

        var maskedCG: CGImage? = nil
        if #available(macOS 14.0, *) {
            let req = VNGenerateForegroundInstanceMaskRequest()
            let handler = VNImageRequestHandler(cgImage: cgImage, options: [:])
            if (try? handler.perform([req])) != nil, let obs = req.results?.first {
                if let buf = try? obs.generateMaskedImage(
                    ofInstances: obs.allInstances,
                    from: handler,
                    croppedToInstancesExtent: false
                ) {
                    let ci = CIImage(cvPixelBuffer: buf)
                    let ctx = CIContext()
                    maskedCG = ctx.createCGImage(ci, from: ci.extent)
                }
            }
        }
        let finalCG = cropAndNormalize(cgImage: maskedCG ?? cgImage, canvasSize: 512)
        return NSImage(cgImage: finalCG, size: NSSize(width: 512, height: 512))
    }

    static func cropAndNormalize(cgImage: CGImage, canvasSize: Int) -> CGImage {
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
                if buf[(y * w + x) * 4 + 3] > 20 {
                    if x < minX { minX = x }
                    if x > maxX { maxX = x }
                    if y < minY { minY = y }
                    if y > maxY { maxY = y }
                }
            }
        }
        if minX >= maxX || minY >= maxY { return cgImage }
        let cw = maxX - minX + 1, ch = maxY - minY + 1
        guard let full = ctx.makeImage(),
              let sub = full.cropping(to: CGRect(x: minX, y: minY, width: cw, height: ch)),
              let out = CGContext(
                data: nil, width: canvasSize, height: canvasSize,
                bitsPerComponent: 8, bytesPerRow: canvasSize * 4,
                space: space,
                bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue
              ) else { return cgImage }
        out.interpolationQuality = .high
        let pad = CGFloat(canvasSize) * 0.05
        let avail = CGFloat(canvasSize) - pad * 2
        let sc = min(avail / CGFloat(cw), avail / CGFloat(ch))
        let dw = CGFloat(cw) * sc, dh = CGFloat(ch) * sc
        out.draw(sub, in: CGRect(x: (CGFloat(canvasSize) - dw) / 2, y: pad, width: dw, height: dh))
        return out.makeImage() ?? cgImage
    }
}

// MARK: - Hydration Store

final class HydrationStore: ObservableObject {
    @Published var currentML: Int = 0 {
        didSet { saveState() }
    }
    @Published var goalML: Int = 2000 {
        didSet { saveState() }
    }
    @Published var selectedCharacterID: String = "shaosiyuan" {
        didSet {
            saveState()
            reloadImages()
        }
    }
    @Published var reminderMinutes: Int = 45 {
        didSet {
            saveState()
            rescheduleReminder()
        }
    }
    @Published var pinOnTop: Bool = true {
        didSet {
            saveState()
            onWindowLevelChanged?(pinOnTop)
        }
    }
    @Published var petScale: Double = 1.0 {
        didSet { saveState() }
    }
    @Published var rotateCharactersOnDrink: Bool = false {
        didSet { saveState() }
    }

    @Published var stageImages: [Int: NSImage] = [:]
    @Published var previewStageOverride: Int? = nil
    @Published var bubbleText: String? = nil
    @Published var isReminderBubble: Bool = false
    @Published var bounceTrigger: Int = 0
    @Published var celebrationBurst: Int = 0
    @Published var floatOffset: CGFloat = 0
    @Published var isBouncing: Bool = false
    @Published var showParticles: Bool = false
    @Published var particleRise: Bool = false
    @Published var autoCutoutOnImport: Bool = true

    var historyStack: [Int] = []
    var onWindowLevelChanged: ((Bool) -> Void)?
    var onOpenSettingsRequested: (() -> Void)?

    private var reminderTimer: Timer?
    private var bubbleDismissTimer: Timer?
    private var previewResetTimer: Timer?

    private let defaults = UserDefaults.standard

    init() {
        loadState()
        reloadImages()
        rescheduleReminder()

        // Show a gentle greeting on startup
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.8) { [weak self] in
            guard let self = self else { return }
            self.speak(self.randomQuoteForCurrentStage(), isReminder: false, duration: 4.5)
        }
    }

    var percentage: Double {
        guard goalML > 0 else { return 0 }
        return Double(currentML) / Double(goalML)
    }

    var percentInt: Int {
        Int(round(percentage * 100))
    }

    var activeStageIndex: Int {
        if let override = previewStageOverride { return override }
        let p = percentage
        if p < 0.25 { return 0 }
        if p < 0.55 { return 1 }
        if p < 0.90 { return 2 }
        return 3
    }

    var currentProfile: CharacterProfile {
        BUILTIN_PROFILES.first(where: { $0.id == selectedCharacterID }) ?? BUILTIN_PROFILES[0]
    }

    static func todayString() -> String {
        let f = DateFormatter()
        f.dateFormat = "yyyy-MM-dd"
        return f.string(from: Date())
    }

    func checkDayRollover() {
        let today = Self.todayString()
        let savedDay = defaults.string(forKey: "wp_day") ?? today
        if savedDay != today {
            defaults.set(today, forKey: "wp_day")
            historyStack.removeAll()
            currentML = 0
        }
    }

    private func loadState() {
        let today = Self.todayString()
        let savedDay = defaults.string(forKey: "wp_day")
        if savedDay == today {
            currentML = defaults.integer(forKey: "wp_currentML")
        } else {
            defaults.set(today, forKey: "wp_day")
            currentML = 0
        }
        let g = defaults.integer(forKey: "wp_goalML")
        goalML = g > 0 ? g : 2000
        if let cid = defaults.string(forKey: "wp_charID"), !cid.isEmpty {
            selectedCharacterID = cid
        }
        if defaults.object(forKey: "wp_reminderMin") != nil {
            reminderMinutes = defaults.integer(forKey: "wp_reminderMin")
        } else {
            reminderMinutes = 45
        }
        if defaults.object(forKey: "wp_pinOnTop") != nil {
            pinOnTop = defaults.bool(forKey: "wp_pinOnTop")
        }
        let sc = defaults.double(forKey: "wp_petScale")
        petScale = (sc >= 0.7 && sc <= 1.4) ? sc : 1.0
        rotateCharactersOnDrink = defaults.bool(forKey: "wp_rotateChars")
    }

    private func saveState() {
        defaults.set(Self.todayString(), forKey: "wp_day")
        defaults.set(currentML, forKey: "wp_currentML")
        defaults.set(goalML, forKey: "wp_goalML")
        defaults.set(selectedCharacterID, forKey: "wp_charID")
        defaults.set(reminderMinutes, forKey: "wp_reminderMin")
        defaults.set(pinOnTop, forKey: "wp_pinOnTop")
        defaults.set(petScale, forKey: "wp_petScale")
        defaults.set(rotateCharactersOnDrink, forKey: "wp_rotateChars")
    }

    func customStorageDir(for charID: String) -> URL {
        let appSupport = FileManager.default.urls(for: .applicationSupportDirectory, in: .userDomainMask).first
            ?? URL(fileURLWithPath: NSHomeDirectory()).appendingPathComponent("Library/Application Support")
        let dir = appSupport.appendingPathComponent("MacWaterPet/Characters/\(charID)", isDirectory: true)
        try? FileManager.default.createDirectory(at: dir, withIntermediateDirectories: true)
        return dir
    }

    func reloadImages() {
        var loaded: [Int: NSImage] = [:]
        let cid = selectedCharacterID
        let customDir = customStorageDir(for: cid)

        for idx in 0..<4 {
            let fileName = "stage\(idx + 1).png"
            let customFile = customDir.appendingPathComponent(fileName)
            if FileManager.default.fileExists(atPath: customFile.path),
               let img = NSImage(contentsOf: customFile) {
                loaded[idx] = img
                continue
            }
            // Fallback to bundled resources (for shaosiyuan or any pre-bundled character)
            if let resURL = Bundle.main.resourceURL?.appendingPathComponent("\(cid)/\(fileName)"),
               FileManager.default.fileExists(atPath: resURL.path),
               let img = NSImage(contentsOf: resURL) {
                loaded[idx] = img
            } else if cid == "shaosiyuan",
                      let flatURL = Bundle.main.resourceURL?.appendingPathComponent(fileName),
                      FileManager.default.fileExists(atPath: flatURL.path),
                      let img = NSImage(contentsOf: flatURL) {
                loaded[idx] = img
            }
        }
        stageImages = loaded
    }

    func importStageImage(stageIndex: Int, from url: URL, autoRemoveBG: Bool) {
        guard let processed = PetImageProcessor.processImportedImage(from: url, autoRemoveBG: autoRemoveBG),
              let tiff = processed.tiffRepresentation,
              let rep = NSBitmapImageRep(data: tiff),
              let png = rep.representation(using: .png, properties: [:]) else {
            return
        }
        let dest = customStorageDir(for: selectedCharacterID).appendingPathComponent("stage\(stageIndex + 1).png")
        try? png.write(to: dest)
        reloadImages()
        previewStage(stageIndex)
    }

    func resetCustomImagesForCurrentCharacter() {
        let dir = customStorageDir(for: selectedCharacterID)
        try? FileManager.default.removeItem(at: dir)
        reloadImages()
    }

    func addWater(_ ml: Int) {
        checkDayRollover()
        let oldStage = activeStageIndex
        historyStack.append(currentML)
        if historyStack.count > 20 { historyStack.removeFirst() }
        previewStageOverride = nil

        if rotateCharactersOnDrink {
            let ipCycle = ["shaosiyuan", "texas", "lappland", "peashooter", "cattail"]
            if let curIdx = ipCycle.firstIndex(of: selectedCharacterID) {
                selectedCharacterID = ipCycle[(curIdx + 1) % ipCycle.count]
            } else {
                selectedCharacterID = ipCycle[0]
            }
        }

        withAnimation(.spring(response: 0.62, dampingFraction: 0.76)) {
            currentML = max(0, currentML + ml)
            bounceTrigger += 1
            celebrationBurst += 1
        }

        let newStage = activeStageIndex
        if newStage > oldStage {
            NSSound(named: NSSound.Name("Glass"))?.play()
            speak("✨ 进阶成「\(currentProfile.stageLabels[newStage])」！\(randomQuoteForCurrentStage())", isReminder: false, duration: 5.0)
        } else {
            NSSound(named: NSSound.Name("Pop"))?.play()
            speak("💧 +\(ml) ml！\(randomQuoteForCurrentStage())", isReminder: false, duration: 3.8)
        }
        rescheduleReminder()
    }

    func undoLastDrink() {
        guard let prev = historyStack.popLast() else {
            withAnimation(.spring(response: 0.5, dampingFraction: 0.8)) {
                currentML = max(0, currentML - 100)
            }
            return
        }
        withAnimation(.spring(response: 0.5, dampingFraction: 0.8)) {
            currentML = prev
        }
    }

    func resetToday() {
        historyStack.append(currentML)
        withAnimation(.spring(response: 0.55, dampingFraction: 0.8)) {
            currentML = 0
        }
        speak("已重置今日饮水记录，从第一杯水重新开始吧～", isReminder: false, duration: 3.5)
    }

    func previewStage(_ index: Int) {
        previewStageOverride = index
        bounceTrigger += 1
        previewResetTimer?.invalidate()
        previewResetTimer = Timer.scheduledTimer(withTimeInterval: 3.5, repeats: false) { [weak self] _ in
            DispatchQueue.main.async {
                withAnimation(.easeInOut(duration: 0.3)) {
                    self?.previewStageOverride = nil
                }
            }
        }
    }

    func randomQuoteForCurrentStage() -> String {
        let quotes = currentProfile.stageQuotes[min(activeStageIndex, currentProfile.stageQuotes.count - 1)]
        return quotes.randomElement() ?? "记得按时喝水哦～"
    }

    func handlePetSingleTap() {
        withAnimation(.spring(response: 0.35, dampingFraction: 0.52)) {
            bounceTrigger += 1
        }
        // If current character has no custom images yet (e.g. Texas / Lappland slot), offer quick import hint
        if selectedCharacterID != "sunflower" && stageImages[activeStageIndex] == nil {
            speak("点右侧 ••• 即可为「\(currentProfile.name)」一键导入表情包（支持自动AI抠图）✨", isReminder: false, duration: 5.0)
            onOpenSettingsRequested?()
            return
        }
        speak(randomQuoteForCurrentStage(), isReminder: false, duration: 4.0)
    }

    func speak(_ text: String, isReminder: Bool, duration: TimeInterval) {
        bubbleDismissTimer?.invalidate()
        withAnimation(.spring(response: 0.38, dampingFraction: 0.78)) {
            isReminderBubble = isReminder
            bubbleText = text
        }
        bubbleDismissTimer = Timer.scheduledTimer(withTimeInterval: duration, repeats: false) { [weak self] _ in
            DispatchQueue.main.async {
                withAnimation(.easeOut(duration: 0.25)) {
                    self?.bubbleText = nil
                    self?.isReminderBubble = false
                }
            }
        }
    }

    func rescheduleReminder() {
        reminderTimer?.invalidate()
        guard reminderMinutes > 0 else { return }
        reminderTimer = Timer.scheduledTimer(withTimeInterval: TimeInterval(reminderMinutes * 60), repeats: true) { [weak self] _ in
            DispatchQueue.main.async {
                self?.triggerHydrationReminder()
            }
        }
    }

    func triggerHydrationReminder() {
        checkDayRollover()
        NSSound(named: NSSound.Name("Glass"))?.play()
        withAnimation(.spring(response: 0.4, dampingFraction: 0.5)) {
            bounceTrigger += 1
        }
        speak(currentProfile.reminderQuote, isReminder: true, duration: 15.0)
    }
}

// MARK: - AppKit Drag + Single/Double Tap Bridge

struct PetInteractiveOverlay: NSViewRepresentable {
    var onSingleTap: () -> Void
    var onDoubleTap: () -> Void
    var onRightClick: () -> Void

    func makeNSView(context: Context) -> InteractiveDragNSView {
        let v = InteractiveDragNSView()
        v.onSingleTap = onSingleTap
        v.onDoubleTap = onDoubleTap
        v.onRightClick = onRightClick
        return v
    }

    func updateNSView(_ nsView: InteractiveDragNSView, context: Context) {
        nsView.onSingleTap = onSingleTap
        nsView.onDoubleTap = onDoubleTap
        nsView.onRightClick = onRightClick
    }
}

final class InteractiveDragNSView: NSView {
    var onSingleTap: (() -> Void)?
    var onDoubleTap: (() -> Void)?
    var onRightClick: (() -> Void)?

    private var downPoint: NSPoint = .zero
    private var didDragWindow = false
    private var singleTapWorkItem: DispatchWorkItem?

    override func acceptsFirstMouse(for event: NSEvent?) -> Bool { true }

    override func mouseDown(with event: NSEvent) {
        downPoint = event.locationInWindow
        didDragWindow = false
    }

    override func mouseDragged(with event: NSEvent) {
        let cur = event.locationInWindow
        if hypot(cur.x - downPoint.x, cur.y - downPoint.y) > 3.5 {
            didDragWindow = true
            singleTapWorkItem?.cancel()
            window?.performDrag(with: event)
        }
    }

    override func mouseUp(with event: NSEvent) {
        guard !didDragWindow else { return }
        if event.clickCount >= 2 {
            singleTapWorkItem?.cancel()
            onDoubleTap?()
        } else {
            singleTapWorkItem?.cancel()
            let item = DispatchWorkItem { [weak self] in
                self?.onSingleTap?()
            }
            singleTapWorkItem = item
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.21, execute: item)
        }
    }

    override func rightMouseDown(with event: NSEvent) {
        onRightClick?()
    }
}

// MARK: - Built-in Vector Potted Sunflower View (Matching Reference Photo!)

struct PottedSunflowerView: View {
    let stage: Int // 0..3

    var body: some View {
        Canvas { context, size in
            let cx = size.width * 0.5
            let potBottom = size.height - 6
            let potTop = potBottom - 44
            let potTopHalfW: CGFloat = 34
            let potBotHalfW: CGFloat = 24

            // Stem height grows by stage
            let stemTopY: CGFloat = {
                switch stage {
                case 0: return potTop - 16
                case 1: return potTop - 36
                case 2: return potTop - 58
                default: return potTop - 74
                }
            }()

            // 1. Stem
            var stem = Path()
            stem.move(to: CGPoint(x: cx, y: potTop + 4))
            stem.addQuadCurve(
                to: CGPoint(x: cx, y: stemTopY),
                control: CGPoint(x: cx - 3, y: (potTop + stemTopY) * 0.5)
            )
            context.stroke(stem, with: .color(Color(red: 0.22, green: 0.62, blue: 0.32)), lineWidth: 5.5)

            // 2. Leaves
            if stage == 0 {
                drawLeaf(ctx: &context, base: CGPoint(x: cx, y: stemTopY + 4), angle: -0.65, length: 18)
                drawLeaf(ctx: &context, base: CGPoint(x: cx, y: stemTopY + 4), angle: 0.65, length: 18)
            } else {
                drawLeaf(ctx: &context, base: CGPoint(x: cx - 1, y: potTop - 16), angle: -0.85, length: 24)
                if stage >= 2 {
                    drawLeaf(ctx: &context, base: CGPoint(x: cx + 1, y: potTop - 26), angle: 0.85, length: 22)
                }
            }

            // 3. Bud or Sunflower Head
            if stage == 1 {
                // Closed green-yellow bud
                let budRect = CGRect(x: cx - 8, y: stemTopY - 18, width: 16, height: 24)
                context.fill(Path(ellipseIn: budRect), with: .color(Color(red: 0.42, green: 0.78, blue: 0.45)))
            } else if stage >= 2 {
                let petalRadius: CGFloat = stage == 2 ? 28 : 40
                let coreRadius: CGFloat = stage == 2 ? 11 : 15
                let petalCount = stage == 2 ? 16 : 20
                let center = CGPoint(x: cx, y: stemTopY)

                // Back ring of warm amber petals
                for i in 0..<petalCount {
                    let ang = (Double(i) + 0.5) / Double(petalCount) * Double.pi * 2
                    drawPetal(ctx: &context, center: center, angle: ang, innerR: coreRadius * 0.8, outerR: petalRadius * 0.96, width: stage == 2 ? 9 : 12, color: Color(red: 0.96, green: 0.72, blue: 0.18))
                }
                // Front ring of bright sunny yellow petals
                for i in 0..<petalCount {
                    let ang = Double(i) / Double(petalCount) * Double.pi * 2
                    drawPetal(ctx: &context, center: center, angle: ang, innerR: coreRadius * 0.75, outerR: petalRadius, width: stage == 2 ? 9.5 : 12.5, color: Color(red: 1.0, green: 0.85, blue: 0.26))
                }

                // Brown seed core
                let coreRect = CGRect(x: center.x - coreRadius, y: center.y - coreRadius, width: coreRadius * 2, height: coreRadius * 2)
                context.fill(Path(ellipseIn: coreRect), with: .color(Color(red: 0.38, green: 0.23, blue: 0.12)))
                let hiRect = CGRect(x: center.x - coreRadius * 0.55, y: center.y - coreRadius * 0.55, width: coreRadius * 0.55, height: coreRadius * 0.4)
                context.fill(Path(ellipseIn: hiRect), with: .color(Color.white.opacity(0.28)))
            }

            // 4. Terracotta Pot
            var potBody = Path()
            potBody.move(to: CGPoint(x: cx - potTopHalfW, y: potTop + 4))
            potBody.addLine(to: CGPoint(x: cx + potTopHalfW, y: potTop + 4))
            potBody.addLine(to: CGPoint(x: cx + potBotHalfW, y: potBottom))
            potBody.addLine(to: CGPoint(x: cx - potBotHalfW, y: potBottom))
            potBody.closeSubpath()
            context.fill(potBody, with: .color(Color(red: 0.93, green: 0.65, blue: 0.48)))

            // Pot Rim & Soil
            let rimRect = CGRect(x: cx - potTopHalfW - 5, y: potTop - 4, width: (potTopHalfW + 5) * 2, height: 12)
            context.fill(Path(roundedRect: rimRect, cornerRadius: 6), with: .color(Color(red: 0.97, green: 0.76, blue: 0.62)))
            let soilRect = CGRect(x: cx - potTopHalfW + 1, y: potTop - 1, width: (potTopHalfW - 1) * 2, height: 7)
            context.fill(Path(ellipseIn: soilRect), with: .color(Color(red: 0.38, green: 0.22, blue: 0.13)))
        }
    }

    private func drawLeaf(ctx: inout GraphicsContext, base: CGPoint, angle: Double, length: CGFloat) {
        ctx.drawLayer { layer in
            layer.translateBy(x: base.x, y: base.y)
            layer.rotate(by: .radians(angle))
            let rect = CGRect(x: -length * 0.32, y: -length, width: length * 0.64, height: length)
            layer.fill(Path(ellipseIn: rect), with: .color(Color(red: 0.30, green: 0.74, blue: 0.40)))
        }
    }

    private func drawPetal(ctx: inout GraphicsContext, center: CGPoint, angle: Double, innerR: CGFloat, outerR: CGFloat, width: CGFloat, color: Color) {
        ctx.drawLayer { layer in
            layer.translateBy(x: center.x, y: center.y)
            layer.rotate(by: .radians(angle))
            let len = outerR - innerR
            let rect = CGRect(x: -width * 0.5, y: -outerR, width: width, height: len)
            layer.fill(Path(ellipseIn: rect), with: .color(color))
        }
    }
}

// MARK: - Main Desktop Widget View (Pixel-Faithful Transparent Layout)

struct DesktopWidgetView: View {
    @ObservedObject var store: HydrationStore
    var onTogglePopover: (NSView?) -> Void

    private var stageScaleFactor: CGFloat {
        switch store.activeStageIndex {
        case 0: return 0.85
        case 1: return 0.92
        case 2: return 0.99
        default: return 1.05
        }
    }

    var body: some View {
        VStack(spacing: 2) {
            // Top Speech Bubble Slot (reserves space so window never jumps)
            ZStack(alignment: .bottom) {
                Color.clear.frame(height: 68)
                if let text = store.bubbleText {
                    SpeechBubbleView(
                        text: text,
                        isReminder: store.isReminderBubble,
                        onQuickDrink: { store.addWater(200) },
                        onDismiss: {
                            withAnimation(.easeOut(duration: 0.2)) {
                                store.bubbleText = nil
                            }
                        }
                    )
                    .transition(.scale(scale: 0.86, anchor: .bottom).combined(with: .opacity))
                }
            }
            .frame(width: 266, height: 68)

            // Main Left-Pet + Right-Water-Tube Row (Matching Reference Screenshot!)
            HStack(alignment: .bottom, spacing: 10) {
                // LEFT: Character / Plant Sprite
                ZStack(alignment: .bottom) {
                    if store.selectedCharacterID == "sunflower" {
                        PottedSunflowerView(stage: store.activeStageIndex)
                            .frame(width: 136, height: 158)
                            .shadow(color: .black.opacity(0.32), radius: 6, x: 0, y: 3)
                    } else if let img = store.stageImages[store.activeStageIndex] {
                        Image(nsImage: img)
                            .resizable()
                            .interpolation(.high)
                            .aspectRatio(contentMode: .fit)
                            .frame(width: 152, height: 158, alignment: .bottom)
                            .scaleEffect(stageScaleFactor, anchor: .bottom)
                            .shadow(color: .black.opacity(0.36), radius: 7, x: 0, y: 3)
                    } else {
                        // Placeholder card when user switches to Texas / Lappland before importing custom stickers
                        VStack(spacing: 6) {
                            Text(store.currentProfile.icon)
                                .font(.system(size: 40))
                            Text(store.currentProfile.name)
                                .font(.system(size: 13, weight: .bold, design: .rounded))
                                .foregroundColor(.white)
                            Text("点右侧 ••• 导入立绘")
                                .font(.system(size: 10.5, weight: .medium))
                                .foregroundColor(.white.opacity(0.85))
                        }
                        .frame(width: 126, height: 132)
                        .background(
                            RoundedRectangle(cornerRadius: 20, style: .continuous)
                                .fill(Color.black.opacity(0.42))
                                .overlay(
                                    RoundedRectangle(cornerRadius: 20, style: .continuous)
                                        .strokeBorder(Color.white.opacity(0.28), lineWidth: 1.2)
                                )
                        )
                    }

                    // Celebration floating droplets / hearts on drink
                    if store.showParticles {
                        CelebrationParticlesView(isFull: store.activeStageIndex >= 3, rise: store.particleRise)
                            .allowsHitTesting(false)
                    }

                    // Drag + Single/Double Tap Transparent Hit Layer
                    PetInteractiveOverlay(
                        onSingleTap: { store.handlePetSingleTap() },
                        onDoubleTap: { store.addWater(200) },
                        onRightClick: { onTogglePopover(nil) }
                    )
                    .frame(width: 154, height: 162)
                }
                .frame(width: 154, height: 164, alignment: .bottom)
                .offset(y: store.floatOffset + (store.isBouncing ? -11 : 0))

                // RIGHT: Percentage + Vertical Mint-Aqua Water Tube + ••• Circle Button + ml Label
                VStack(spacing: 5) {
                    // 1. Bold White Percentage (e.g. "86%")
                    HStack(alignment: .firstTextBaseline, spacing: 1) {
                        Text("\(store.percentInt)")
                            .font(.system(size: 23, weight: .heavy, design: .rounded))
                        Text("%")
                            .font(.system(size: 13.5, weight: .bold, design: .rounded))
                    }
                    .foregroundColor(.white)
                    .shadow(color: .black.opacity(0.68), radius: 3.5, x: 0, y: 1.5)

                    // 2. Frosted Capsule Water Tube + Bottom Circular ••• Button
                    ZStack(alignment: .bottom) {
                        WaterCapsuleGaugeView(progress: min(1.0, max(0.0, store.percentage)))
                            .frame(width: 28, height: 122)
                            .padding(.bottom, 13)
                            .onTapGesture(count: 2) {
                                store.addWater(200)
                            }

                        AnchorButtonView { anchorNSView in
                            onTogglePopover(anchorNSView)
                        }
                        .frame(width: 32, height: 32)
                    }
                    .frame(height: 135)

                    // 3. Bottom Milliliter Readout (e.g. "1710/2000 ml")
                    Text("\(store.currentML)/\(store.goalML) ml")
                        .font(.system(size: 11, weight: .semibold, design: .rounded))
                        .foregroundColor(.white)
                        .shadow(color: .black.opacity(0.72), radius: 3, x: 0, y: 1.2)
                        .lineLimit(1)
                        .fixedSize()
                }
                .frame(width: 88)
            }
        }
        .padding(.horizontal, 8)
        .padding(.bottom, 8)
        .scaleEffect(store.petScale)
        .onAppear {
            withAnimation(.easeInOut(duration: 2.3).repeatForever(autoreverses: true)) {
                store.floatOffset = -3.5
            }
        }
        .onChange(of: store.bounceTrigger) { _ in
            withAnimation(.spring(response: 0.24, dampingFraction: 0.45)) {
                store.isBouncing = true
            }
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.22) {
                withAnimation(.spring(response: 0.32, dampingFraction: 0.55)) {
                    store.isBouncing = false
                }
            }
        }
        .onChange(of: store.celebrationBurst) { _ in
            store.particleRise = false
            store.showParticles = true
            withAnimation(.easeOut(duration: 0.95)) {
                store.particleRise = true
            }
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.05) {
                store.showParticles = false
            }
        }
    }
}

// MARK: - Vertical Mint-Aqua Water Capsule Gauge (Exact Match to Screenshot)

struct WaterCapsuleGaugeView: View {
    let progress: Double

    var body: some View {
        GeometryReader { geo in
            let fullH = geo.size.height
            let fillH = max(0, CGFloat(progress) * (fullH - 6)) + (progress > 0 ? 6 : 0)

            ZStack(alignment: .bottom) {
                // Frosted translucent empty glass tube
                Capsule()
                    .fill(
                        LinearGradient(
                            colors: [
                                Color(red: 0.80, green: 0.87, blue: 0.90).opacity(0.46),
                                Color(red: 0.70, green: 0.79, blue: 0.83).opacity(0.38)
                            ],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )

                // Rising Mint-Aqua Water Column
                if progress > 0.005 {
                    ZStack(alignment: .top) {
                        Rectangle()
                            .fill(
                                LinearGradient(
                                    colors: [
                                        Color(red: 0.30, green: 0.84, blue: 0.72),
                                        Color(red: 0.49, green: 0.96, blue: 0.85)
                                    ],
                                    startPoint: .bottom,
                                    endPoint: .top
                                )
                            )

                        // Lighter surface meniscus highlight band (as seen in reference photo!)
                        Rectangle()
                            .fill(Color(red: 0.84, green: 1.0, blue: 0.96).opacity(0.88))
                            .frame(height: 4.5)

                        // Tiny decorative bubbles inside water
                        if fillH > 34 {
                            Circle()
                                .fill(Color.white.opacity(0.45))
                                .frame(width: 3.5, height: 3.5)
                                .offset(x: -4, y: fillH * 0.42)
                            Circle()
                                .fill(Color.white.opacity(0.35))
                                .frame(width: 2.5, height: 2.5)
                                .offset(x: 5, y: fillH * 0.68)
                        }
                    }
                    .frame(height: min(fullH, fillH))
                    .animation(.spring(response: 0.62, dampingFraction: 0.78), value: progress)
                }
            }
            .clipShape(Capsule())
            .overlay(
                Capsule()
                    .strokeBorder(
                        LinearGradient(
                            colors: [Color.white.opacity(0.55), Color.white.opacity(0.20)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        ),
                        lineWidth: 1.2
                    )
            )
            .shadow(color: .black.opacity(0.28), radius: 5, x: 0, y: 2)
        }
    }
}

// MARK: - Circular Green ••• Button with NSView Anchor for Popover

struct AnchorButtonView: NSViewRepresentable {
    var action: (NSView) -> Void

    func makeNSView(context: Context) -> DotsCircleButtonNSView {
        let v = DotsCircleButtonNSView()
        v.onClick = action
        return v
    }

    func updateNSView(_ nsView: DotsCircleButtonNSView, context: Context) {
        nsView.onClick = action
    }
}

final class DotsCircleButtonNSView: NSView {
    var onClick: ((NSView) -> Void)?
    private var isPressed = false

    override func acceptsFirstMouse(for event: NSEvent?) -> Bool { true }

    override func draw(_ dirtyRect: NSRect) {
        super.draw(dirtyRect)
        let insetRect = bounds.insetBy(dx: 2, dy: 2)
        let shadow = NSShadow()
        shadow.shadowColor = NSColor.black.withAlphaComponent(0.32)
        shadow.shadowBlurRadius = 4
        shadow.shadowOffset = NSSize(width: 0, height: -1.5)

        NSGraphicsContext.saveGraphicsState()
        shadow.set()

        let fillColor = isPressed
            ? NSColor(calibratedRed: 0.17, green: 0.66, blue: 0.50, alpha: 1.0)
            : NSColor(calibratedRed: 0.22, green: 0.78, blue: 0.59, alpha: 1.0)
        fillColor.setFill()
        let path = NSBezierPath(ovalIn: insetRect)
        path.fill()
        NSGraphicsContext.restoreGraphicsState()

        NSColor.white.setStroke()
        path.lineWidth = 2.3
        path.stroke()

        // Three crisp white dots •••
        NSColor.white.setFill()
        let cy = bounds.midY
        let cx = bounds.midX
        let dotR: CGFloat = 1.75
        for dx in [-6.0, 0.0, 6.0] {
            let r = NSRect(x: cx + CGFloat(dx) - dotR, y: cy - dotR, width: dotR * 2, height: dotR * 2)
            NSBezierPath(ovalIn: r).fill()
        }
    }

    override func mouseDown(with event: NSEvent) {
        isPressed = true
        needsDisplay = true
    }

    override func mouseUp(with event: NSEvent) {
        let inside = bounds.contains(convert(event.locationInWindow, from: nil))
        isPressed = false
        needsDisplay = true
        if inside {
            onClick?(self)
        }
    }
}

// MARK: - Floating Speech Bubble & Celebration Particles

struct SpeechBubbleView: View {
    let text: String
    let isReminder: Bool
    var onQuickDrink: () -> Void
    var onDismiss: () -> Void

    var body: some View {
        HStack(spacing: 8) {
            Text(text)
                .font(.system(size: 11.5, weight: .medium))
                .foregroundColor(.white)
                .lineLimit(2)
                .multilineTextAlignment(.leading)

            if isReminder {
                Button(action: onQuickDrink) {
                    Text("+200ml")
                        .font(.system(size: 11, weight: .bold, design: .rounded))
                        .foregroundColor(Color(red: 0.06, green: 0.22, blue: 0.18))
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background(Capsule().fill(Color(red: 0.48, green: 0.96, blue: 0.84)))
                }
                .buttonStyle(.plain)
            }
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 8)
        .background(
            RoundedRectangle(cornerRadius: 14, style: .continuous)
                .fill(Color(red: 0.08, green: 0.12, blue: 0.20).opacity(0.86))
                .overlay(
                    RoundedRectangle(cornerRadius: 14, style: .continuous)
                        .strokeBorder(
                            isReminder ? Color(red: 0.48, green: 0.96, blue: 0.84).opacity(0.8) : Color.white.opacity(0.24),
                            lineWidth: 1.1
                        )
                )
        )
        .shadow(color: .black.opacity(0.35), radius: 6, x: 0, y: 3)
        .onTapGesture {
            onDismiss()
        }
    }
}

struct CelebrationParticlesView: View {
    let isFull: Bool
    let rise: Bool

    var body: some View {
        ZStack {
            ForEach(0..<5, id: \.self) { i in
                Text(isFull ? (i % 2 == 0 ? "♡" : "✨") : (i % 2 == 0 ? "💧" : "✨"))
                    .font(.system(size: i % 2 == 0 ? 15 : 12))
                    .foregroundColor(Color(red: 1.0, green: 0.55, blue: 0.68))
                    .offset(
                        x: CGFloat((i - 2) * 22),
                        y: rise ? CGFloat(-115 - (i % 3) * 18) : -35
                    )
                    .opacity(rise ? 0 : 0.95)
            }
        }
    }
}

// MARK: - Control Panel Popover (••• Menu)

struct ControlPanelPopoverView: View {
    @ObservedObject var store: HydrationStore

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            // Header
            HStack {
                Text("\(store.currentProfile.icon) \(store.currentProfile.name) · 喝水小宠")
                    .font(.system(size: 13.5, weight: .bold))
                Spacer()
                Text("\(store.currentML) / \(store.goalML) ml (\(store.percentInt)%)")
                    .font(.system(size: 11.5, weight: .semibold, design: .rounded))
                    .foregroundColor(.secondary)
            }

            // 1. Quick Drink Buttons
            VStack(alignment: .leading, spacing: 6) {
                Text("记录饮水（双击桌面角色也可快捷 +200ml）")
                    .font(.system(size: 11, weight: .medium))
                    .foregroundColor(.secondary)
                HStack(spacing: 6) {
                    quickDrinkBtn(title: "💧 +100", ml: 100)
                    quickDrinkBtn(title: "🍵 +200", ml: 200)
                    quickDrinkBtn(title: "🥤 +350", ml: 350)
                    Button(action: { store.undoLastDrink() }) {
                        Text("↩ 撤销")
                            .font(.system(size: 11.5, weight: .medium))
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 6)
                    }
                    .buttonStyle(.bordered)
                }
            }

            Divider()

            // 2. Character Switcher
            VStack(alignment: .leading, spacing: 6) {
                HStack {
                    Text("切换桌面伙伴 IP")
                        .font(.system(size: 11, weight: .medium))
                        .foregroundColor(.secondary)
                    Spacer()
                    Toggle("喝水自动轮换角色", isOn: $store.rotateCharactersOnDrink)
                        .toggleStyle(.checkbox)
                        .font(.system(size: 10.5))
                }
                LazyVGrid(columns: [GridItem(.adaptive(minimum: 92), spacing: 6)], spacing: 6) {
                    ForEach(BUILTIN_PROFILES) { prof in
                        let selected = store.selectedCharacterID == prof.id
                        Button(action: {
                            store.selectedCharacterID = prof.id
                            store.speak(store.randomQuoteForCurrentStage(), isReminder: false, duration: 3.5)
                        }) {
                            HStack(spacing: 3) {
                                Text(prof.icon)
                                Text(prof.name)
                                    .font(.system(size: 11.5, weight: selected ? .bold : .regular))
                                    .lineLimit(1)
                            }
                            .frame(maxWidth: .infinity)
                            .padding(.horizontal, 6)
                            .padding(.vertical, 5)
                            .background(
                                RoundedRectangle(cornerRadius: 8, style: .continuous)
                                    .fill(selected ? Color.accentColor.opacity(0.18) : Color.secondary.opacity(0.08))
                            )
                            .overlay(
                                RoundedRectangle(cornerRadius: 8, style: .continuous)
                                    .strokeBorder(selected ? Color.accentColor : Color.clear, lineWidth: 1)
                            )
                        }
                        .buttonStyle(.plain)
                    }
                }
            }

            // 3. Four-Stage Preview & Custom Sticker Importer
            if store.selectedCharacterID != "sunflower" {
                VStack(alignment: .leading, spacing: 6) {
                    HStack {
                        Text("四阶段形态（点缩略图预览 · 点「换图」自定义）")
                            .font(.system(size: 11, weight: .medium))
                            .foregroundColor(.secondary)
                        Spacer()
                        Toggle("自动AI抠图", isOn: $store.autoCutoutOnImport)
                            .toggleStyle(.checkbox)
                            .font(.system(size: 10.5))
                    }

                    HStack(spacing: 8) {
                        ForEach(0..<4, id: \.self) { idx in
                            VStack(spacing: 4) {
                                ZStack {
                                    RoundedRectangle(cornerRadius: 10, style: .continuous)
                                        .fill(Color.secondary.opacity(0.10))
                                        .frame(width: 62, height: 62)

                                    if let img = store.stageImages[idx] {
                                        Image(nsImage: img)
                                            .resizable()
                                            .aspectRatio(contentMode: .fit)
                                            .frame(width: 54, height: 54)
                                    } else {
                                        Text("➕")
                                            .font(.system(size: 18))
                                            .foregroundColor(.secondary)
                                    }
                                }
                                .overlay(
                                    RoundedRectangle(cornerRadius: 10, style: .continuous)
                                        .strokeBorder(
                                            store.activeStageIndex == idx ? Color.accentColor : Color.clear,
                                            lineWidth: 1.5
                                        )
                                )
                                .onTapGesture {
                                    store.previewStage(idx)
                                }

                                Text(store.currentProfile.stageLabels[idx])
                                    .font(.system(size: 9.5))
                                    .foregroundColor(.secondary)
                                    .lineLimit(1)

                                Button("换图") {
                                    pickImageForStage(idx)
                                }
                                .font(.system(size: 10))
                                .controlSize(.mini)
                            }
                            .frame(maxWidth: .infinity)
                        }
                    }
                }
            }

            Divider()

            // 4. Daily Goal & Reminder Settings
            HStack(spacing: 12) {
                VStack(alignment: .leading, spacing: 4) {
                    Text("每日目标")
                        .font(.system(size: 11, weight: .medium))
                        .foregroundColor(.secondary)
                    Picker("", selection: $store.goalML) {
                        Text("1500 ml").tag(1500)
                        Text("2000 ml").tag(2000)
                        Text("2500 ml").tag(2500)
                        Text("3000 ml").tag(3000)
                    }
                    .labelsHidden()
                    .controlSize(.small)
                }

                VStack(alignment: .leading, spacing: 4) {
                    Text("定时提醒")
                        .font(.system(size: 11, weight: .medium))
                        .foregroundColor(.secondary)
                    Picker("", selection: $store.reminderMinutes) {
                        Text("每 30 分钟").tag(30)
                        Text("每 45 分钟").tag(45)
                        Text("每 60 分钟").tag(60)
                        Text("关闭提醒").tag(0)
                    }
                    .labelsHidden()
                    .controlSize(.small)
                }

                VStack(alignment: .leading, spacing: 4) {
                    Text("测试")
                        .font(.system(size: 11, weight: .medium))
                        .foregroundColor(.secondary)
                    Button("🔔 试一下") {
                        store.triggerHydrationReminder()
                    }
                    .controlSize(.small)
                }
            }

            // 5. Window Level & Size Slider
            HStack(spacing: 10) {
                Toggle("置顶悬浮（取消则贴合桌面壁纸层）", isOn: $store.pinOnTop)
                    .toggleStyle(.checkbox)
                    .font(.system(size: 11.5))
                Spacer()
            }

            HStack(spacing: 8) {
                Text("大小")
                    .font(.system(size: 11))
                    .foregroundColor(.secondary)
                Slider(value: $store.petScale, in: 0.75...1.30)
                    .controlSize(.small)
                Button("重置今日") {
                    store.resetToday()
                }
                .controlSize(.small)
                Button("退出") {
                    NSApplication.shared.terminate(nil)
                }
                .controlSize(.small)
            }
        }
        .padding(14)
        .frame(width: 326)
    }

    private func quickDrinkBtn(title: String, ml: Int) -> some View {
        Button(action: { store.addWater(ml) }) {
            Text(title)
                .font(.system(size: 11.5, weight: .semibold, design: .rounded))
                .frame(maxWidth: .infinity)
                .padding(.vertical, 6)
        }
        .buttonStyle(.borderedProminent)
        .tint(Color(red: 0.18, green: 0.73, blue: 0.58))
    }

    private func pickImageForStage(_ idx: Int) {
        let panel = NSOpenPanel()
        panel.title = "选择「\(store.currentProfile.name)」\(store.currentProfile.stageLabels[idx]) 图片"
        panel.allowedContentTypes = [.image, .png, .jpeg, .gif, .webP]
        panel.allowsMultipleSelection = false
        panel.canChooseDirectories = false
        NSApp.activate(ignoringOtherApps: true)
        if panel.runModal() == .OK, let url = panel.url {
            store.importStageImage(stageIndex: idx, from: url, autoRemoveBG: store.autoCutoutOnImport)
        }
    }
}

// MARK: - Transparent Floating Desktop NSPanel & AppDelegate

final class TransparentPetWindow: NSPanel {
    override var canBecomeKey: Bool { true }
    override var canBecomeMain: Bool { false }
}

final class AppDelegate: NSObject, NSApplicationDelegate {
    let store = HydrationStore()
    var petWindow: TransparentPetWindow!
    var popover: NSPopover!
    var statusItem: NSStatusItem!
    private var cancellableObserver: Any?

    func applicationDidFinishLaunching(_ notification: Notification) {
        // Gracefully replace any older running instance so hot-upgrades never duplicate pets
        let myPID = ProcessInfo.processInfo.processIdentifier
        for running in NSRunningApplication.runningApplications(withBundleIdentifier: "com.antigravity.waterpet") where running.processIdentifier != myPID {
            running.terminate()
        }

        // Accessory app: sits cleanly on desktop + Menu Bar without cluttering the Dock
        NSApp.setActivationPolicy(.accessory)

        setupPopover()
        setupFloatingPetWindow()
        setupMenuBarStatusItem()

        store.onWindowLevelChanged = { [weak self] pinOnTop in
            self?.applyWindowLevel(pinOnTop: pinOnTop)
        }
        store.onOpenSettingsRequested = { [weak self] in
            self?.togglePopover(anchor: nil)
        }
    }

    private func setupPopover() {
        popover = NSPopover()
        popover.behavior = .transient
        popover.animates = true
        popover.contentSize = NSSize(width: 338, height: 416)
        popover.contentViewController = NSHostingController(rootView: ControlPanelPopoverView(store: store))
    }

    private func setupFloatingPetWindow() {
        let winSize = NSSize(width: 320, height: 280)
        let screenFrame = NSScreen.main?.visibleFrame ?? NSRect(x: 0, y: 0, width: 1440, height: 900)

        // Restore saved position or place neatly in bottom-right desktop area
        let defaults = UserDefaults.standard
        let defaultX = screenFrame.maxX - winSize.width - 48
        let defaultY = screenFrame.minY + 64
        let startX = defaults.object(forKey: "wp_winX") != nil ? defaults.double(forKey: "wp_winX") : defaultX
        let startY = defaults.object(forKey: "wp_winY") != nil ? defaults.double(forKey: "wp_winY") : defaultY

        petWindow = TransparentPetWindow(
            contentRect: NSRect(x: startX, y: startY, width: winSize.width, height: winSize.height),
            styleMask: [.borderless, .nonactivatingPanel],
            backing: .buffered,
            defer: false
        )
        petWindow.isOpaque = false
        petWindow.backgroundColor = .clear
        petWindow.hasShadow = false
        petWindow.hidesOnDeactivate = false
        petWindow.isFloatingPanel = true
        petWindow.isMovableByWindowBackground = true
        petWindow.collectionBehavior = [.canJoinAllSpaces, .stationary, .ignoresCycle]
        applyWindowLevel(pinOnTop: store.pinOnTop)

        let rootView = DesktopWidgetView(store: store) { [weak self] anchorView in
            self?.togglePopover(anchor: anchorView)
        }
        let hostingView = NSHostingView(rootView: rootView)
        hostingView.wantsLayer = true
        hostingView.layer?.backgroundColor = NSColor.clear.cgColor
        petWindow.contentView = hostingView
        petWindow.orderFrontRegardless()

        NotificationCenter.default.addObserver(
            forName: NSWindow.didMoveNotification,
            object: petWindow,
            queue: .main
        ) { [weak self] _ in
            guard let frame = self?.petWindow.frame else { return }
            UserDefaults.standard.set(frame.origin.x, forKey: "wp_winX")
            UserDefaults.standard.set(frame.origin.y, forKey: "wp_winY")
        }
    }

    private func applyWindowLevel(pinOnTop: Bool) {
        if pinOnTop {
            petWindow.level = .floating
        } else {
            let desktopLevel = Int(CGWindowLevelForKey(.desktopIconWindow)) + 1
            petWindow.level = NSWindow.Level(rawValue: desktopLevel)
        }
    }

    func togglePopover(anchor: NSView?) {
        if popover.isShown {
            popover.performClose(nil)
            return
        }
        guard let contentView = petWindow.contentView else { return }
        let targetView = anchor ?? contentView
        NSApp.activate(ignoringOtherApps: true)
        popover.show(relativeTo: targetView.bounds, of: targetView, preferredEdge: .maxX)
    }

    private func setupMenuBarStatusItem() {
        statusItem = NSStatusBar.system.statusItem(withLength: NSStatusItem.variableLength)
        updateStatusTitle()

        let menu = NSMenu()
        menu.addItem(NSMenuItem(title: "🍵 喝一杯水 (+200 ml)", action: #selector(menuDrink200), keyEquivalent: "d"))
        menu.addItem(NSMenuItem(title: "💧 喝一口水 (+100 ml)", action: #selector(menuDrink100), keyEquivalent: ""))
        menu.addItem(NSMenuItem.separator())
        menu.addItem(NSMenuItem(title: "🌸 切换：少司缘（王者荣耀）", action: #selector(menuPickShaoSiyuan), keyEquivalent: "1"))
        menu.addItem(NSMenuItem(title: "🐺 切换：德克萨斯（明日方舟）", action: #selector(menuPickTexas), keyEquivalent: "2"))
        menu.addItem(NSMenuItem(title: "⚔️ 切换：拉普兰德（明日方舟）", action: #selector(menuPickLappland), keyEquivalent: "3"))
        menu.addItem(NSMenuItem(title: "🌱 切换：豌豆射手（植物大战僵尸）", action: #selector(menuPickPeashooter), keyEquivalent: "4"))
        menu.addItem(NSMenuItem(title: "🐱 切换：猫尾草（植物大战僵尸）", action: #selector(menuPickCattail), keyEquivalent: "5"))
        menu.addItem(NSMenuItem(title: "🌻 切换：向日葵盆栽", action: #selector(menuPickSunflower), keyEquivalent: "6"))
        menu.addItem(NSMenuItem.separator())
        menu.addItem(NSMenuItem(title: "⚙️ 打开小宠设置面板", action: #selector(menuOpenSettings), keyEquivalent: ","))
        menu.addItem(NSMenuItem(title: "📍 召唤小宠回到屏幕右下角", action: #selector(menuResetPosition), keyEquivalent: ""))
        menu.addItem(NSMenuItem.separator())
        menu.addItem(NSMenuItem(title: "退出喝水小宠", action: #selector(menuQuit), keyEquivalent: "q"))
        menu.items.forEach { $0.target = self }
        statusItem.menu = menu

        Timer.scheduledTimer(withTimeInterval: 1.5, repeats: true) { [weak self] _ in
            self?.updateStatusTitle()
        }
    }

    private func updateStatusTitle() {
        statusItem?.button?.title = "💧\(store.percentInt)%"
    }

    @objc private func menuDrink200() { store.addWater(200) }
    @objc private func menuDrink100() { store.addWater(100) }
    @objc private func menuPickShaoSiyuan() { store.selectedCharacterID = "shaosiyuan"; store.speak(store.randomQuoteForCurrentStage(), isReminder: false, duration: 3.5) }
    @objc private func menuPickTexas() { store.selectedCharacterID = "texas"; store.speak(store.randomQuoteForCurrentStage(), isReminder: false, duration: 3.5) }
    @objc private func menuPickLappland() { store.selectedCharacterID = "lappland"; store.speak(store.randomQuoteForCurrentStage(), isReminder: false, duration: 3.5) }
    @objc private func menuPickPeashooter() { store.selectedCharacterID = "peashooter"; store.speak(store.randomQuoteForCurrentStage(), isReminder: false, duration: 3.5) }
    @objc private func menuPickCattail() { store.selectedCharacterID = "cattail"; store.speak(store.randomQuoteForCurrentStage(), isReminder: false, duration: 3.5) }
    @objc private func menuPickSunflower() { store.selectedCharacterID = "sunflower"; store.speak(store.randomQuoteForCurrentStage(), isReminder: false, duration: 3.5) }
    @objc private func menuOpenSettings() {
        petWindow.orderFrontRegardless()
        togglePopover(anchor: nil)
    }
    @objc private func menuResetPosition() {
        guard let screenFrame = NSScreen.main?.visibleFrame else { return }
        let newOrigin = NSPoint(x: screenFrame.maxX - petWindow.frame.width - 48, y: screenFrame.minY + 64)
        petWindow.setFrameOrigin(newOrigin)
        petWindow.orderFrontRegardless()
    }
    @objc private func menuQuit() {
        NSApplication.shared.terminate(nil)
    }
}

// MARK: - Application Entry Point

@main
struct WaterPetMain {
    static func main() {
        let app = NSApplication.shared
        let delegate = AppDelegate()
        app.delegate = delegate
        app.run()
    }
}
