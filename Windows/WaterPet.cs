using System;
using System.Collections.Generic;
using System.Diagnostics;
using System.IO;
using System.Media;
using System.Reflection;
using System.Runtime.InteropServices;
using System.Text;
using System.Web.Script.Serialization;
using System.Windows;
using System.Windows.Controls;
using System.Windows.Controls.Primitives;
using System.Windows.Input;
using System.Windows.Media;
using System.Windows.Media.Animation;
using System.Windows.Media.Effects;
using System.Windows.Media.Imaging;
using System.Windows.Shapes;
using System.Windows.Threading;
using Microsoft.Win32;

namespace WaterPetWin
{
    public class CharacterProfile
    {
        public string Id;
        public string Name;
        public string Subtitle;
        public string Icon;
        public string[] StageLabels;
        public string[][] StageQuotes;
        public string ReminderQuote;
    }

    public class SavedState
    {
        public string Day { get; set; }
        public int CurrentML { get; set; }
        public int GoalML { get; set; }
        public string SelectedCharacterID { get; set; }
        public int ReminderMinutes { get; set; }
        public bool PinOnTop { get; set; }
        public double PetScale { get; set; }
        public bool RotateCharactersOnDrink { get; set; }
        public bool AutoCutoutOnImport { get; set; }
        public double WinX { get; set; }
        public double WinY { get; set; }
        public bool HasWinPos { get; set; }
    }

    public static class Profiles
    {
        public static readonly CharacterProfile[] All = new CharacterProfile[]
        {
            new CharacterProfile
            {
                Id = "shaosiyuan",
                Name = "少司缘",
                Subtitle = "王者荣耀 · 聆愿之祝",
                Icon = "🌸",
                StageLabels = new string[] { "0% 缺水趴睡", "40% 睡醒捧杯", "80% 元气牵缘", "100% 满水冒心" },
                StageQuotes = new string[][]
                {
                    new string[] { "唔……云梦泽都要干涸啦，快陪小缘喝口水嘛～", "口好渴呀，红绳都系不动咯……", "小红和小蓝都渴趴下啦，来杯温水吧！" },
                    new string[] { "吨吨吨～今日良缘签：宜多喝温水！", "活过来啦～再喝几口精神更好哦！", "小蓝记下笔记：今日饮水进度稳步上升～" },
                    new string[] { "因缘际会，水到渠成！今天状态超棒✨", "红绳摇呀摇～离今日饮水目标越来越近啦！", "精神百倍！今天的业绩和水分都要拉满～" },
                    new string[] { "哇！今日饮水大圆满，赐你一朵小红花♥", "元气满满！良缘与健康都向你奔来啦✨", "满分达成！小红和小蓝都在为你欢呼呢♥" }
                },
                ReminderQuote = "🔔 叮铃～牵缘巫祝提醒：专注很久啦，快喝杯水补充元气吧！"
            },
            new CharacterProfile
            {
                Id = "texas",
                Name = "德克萨斯",
                Subtitle = "明日方舟 · 企鹅物流",
                Icon = "🐺",
                StageLabels = new string[] { "0% 困倦小憩", "40% 日常待机", "80% 持剑待发", "100% 举杯浅笑" },
                StageQuotes = new string[][]
                {
                    new string[] { "……有点渴了。工作再忙也别勉强自己。", "企鹅物流休息时间，先去倒杯水吧。" },
                    new string[] { "嗯，温水就很好。继续保持节奏吧。", "Pocky 分你一根，顺便把这杯水喝完。" },
                    new string[] { "状态不错。离今天的目标只差一点了。", "补充水分也是战术的一环，干得漂亮。" },
                    new string[] { "今日饮水目标达成。好好休息一下吧，博士。", "满分表现。接下来的委托也交给我吧。" }
                },
                ReminderQuote = "🔔 德克萨斯轻轻敲了敲桌面：……该喝水了，博士。"
            },
            new CharacterProfile
            {
                Id = "lappland",
                Name = "拉普兰德",
                Subtitle = "明日方舟 · 叙拉古之狼",
                Icon = "⚔️",
                StageLabels = new string[] { "0% 慵懒打盹", "40% 悠闲品茶", "80% 兴致高昂", "100% 狂欢干杯" },
                StageQuotes = new string[][]
                {
                    new string[] { "哈……再不喝水就要无聊到睡着咯！", "喂喂，嘴唇都干了，快去倒杯水来！" },
                    new string[] { "不错嘛，千层酥配温水也别有一番风味～", "就是这样，再多喝几口精神起来吧！" },
                    new string[] { "哈哈！德克萨斯做得到这么快喝完大半目标吗？", "状态渐入佳境了嘛，再来一杯如何？" },
                    new string[] { "太棒了！今天的饮水挑战完美拿下，干杯✨", "满分！明天也要继续陪我玩这场喝水游戏哦！" }
                },
                ReminderQuote = "🔔 拉普兰德凑近提醒：哈！再不喝水的话，我可要替你喝光咯！"
            },
            new CharacterProfile
            {
                Id = "peashooter",
                Name = "豌豆射手",
                Subtitle = "植物大战僵尸 · 进化链",
                Icon = "🌱",
                StageLabels = new string[] { "0% 微蔫豌豆", "40% 寒冰射手", "80% 双重射手", "100% 三线射手" },
                StageQuotes = new string[][]
                {
                    new string[] { "噗……叶子都快晒干啦，快浇杯水救救小豌豆💧", "没水连一颗豌豆都吐不出来咯，先喝口水吧！" },
                    new string[] { "哇凉飕飕❄️！进化成「寒冰射手」，瞬间清醒！", "冰晶凝结完毕～多喝水才能保持透心凉战斗力！" },
                    new string[] { "啵啵！水分充足长出两个头，「双重射手」前后戒备🌿", "双倍水分，双倍火力！僵尸和口渴都别想靠近！" },
                    new string[] { "芜湖！「三线射手」满水合体，三路火力全开✨", "今日浇水大丰收！三个小脑袋一起为你欢呼🎉" }
                },
                ReminderQuote = "🌱 一大波口渴正在接近！快喝杯水给豌豆射手补充能量吧！"
            },
            new CharacterProfile
            {
                Id = "cattail",
                Name = "猫尾草",
                Subtitle = "植物大战僵尸 · 睡莲香蒲",
                Icon = "🐱",
                StageLabels = new string[] { "0% 趴睡幼喵", "40% 经典香蒲", "80% 电击进阶", "100% 莲花觉醒" },
                StageQuotes = new string[][]
                {
                    new string[] { "呜……睡莲底下的池水都要干啦，快浇杯水救喵💧", "没水浮不起来咯，香蒲小尾巴都耷拉啦……" },
                    new string[] { "汪汪！（没错我汪汪叫～）池水清凉，精神百倍🐾", "睡莲叶上露珠满满，全屏追踪口渴目标！" },
                    new string[] { "滋滋⚡！升级「电击针刺」装扮，补水电力全开！", "护目镜就位！再喝两口就能触发能量豆大招啦～" },
                    new string[] { "喵呜✨！满水盛开粉荷花，水晶激光尾火力全开👑", "今日浇水大圆满！戴上小皇冠为你欢呼🎉" }
                },
                ReminderQuote = "🐱 猫尾草摇了摇香蒲尾巴：汪汪！池塘水位下降，快喝杯水补充水分吧！"
            },
            new CharacterProfile
            {
                Id = "sunflower",
                Name = "向日葵盆栽",
                Subtitle = "经典桌面绿植同款",
                Icon = "🌻",
                StageLabels = new string[] { "0% 破土嫩芽", "40% 含苞待放", "80% 初绽向阳", "100% 盛放金葵" },
                StageQuotes = new string[][]
                {
                    new string[] { "泥土有点干啦，浇口水让我发芽吧🌱", "只要一点点水分，我就能努力长大哦！" },
                    new string[] { "长出小花苞啦！谢谢你的灌溉💧", "吸收水分中……很快就能开花咯！" },
                    new string[] { "花瓣展开啦！今天也是向阳生长的一天☀️", "再喝两杯水，就能开成最大的向日葵啦！" },
                    new string[] { "满水盛放🌻！今天的你和向日葵一样耀眼✨", "水分充足，满满光合作用正能量！" }
                },
                ReminderQuote = "🌱 小向日葵晃了晃叶子：该给自己浇杯水休息一下啦！"
            }
        };

        public static CharacterProfile Find(string id)
        {
            for (int i = 0; i < All.Length; i++)
            {
                if (All[i].Id == id) return All[i];
            }
            return All[0];
        }
    }

    public static class ImageCutoutUtil
    {
        public static void ImportImage(string srcPath, string dstPath, bool autoRemoveWhiteBG)
        {
            using (System.Drawing.Bitmap raw = new System.Drawing.Bitmap(srcPath))
            {
                int w = raw.Width;
                int h = raw.Height;
                using (System.Drawing.Bitmap bmp = new System.Drawing.Bitmap(w, h, System.Drawing.Imaging.PixelFormat.Format32bppArgb))
                {
                    using (System.Drawing.Graphics g = System.Drawing.Graphics.FromImage(bmp))
                    {
                        g.DrawImage(raw, 0, 0, w, h);
                    }

                    if (autoRemoveWhiteBG && w > 4 && h > 4)
                    {
                        System.Drawing.Color bgCol = bmp.GetPixel(0, 0);
                        if (bgCol.A > 200 && bgCol.R > 225 && bgCol.G > 225 && bgCol.B > 225)
                        {
                            bool[] visited = new bool[w * h];
                            Queue<int> q = new Queue<int>();
                            int[] seeds = new int[] { 0, w - 1, (h - 1) * w, (h - 1) * w + (w - 1) };
                            for (int s = 0; s < seeds.Length; s++)
                            {
                                visited[seeds[s]] = true;
                                q.Enqueue(seeds[s]);
                            }
                            int[] dx = new int[] { -1, 1, 0, 0 };
                            int[] dy = new int[] { 0, 0, -1, 1 };
                            while (q.Count > 0)
                            {
                                int cur = q.Dequeue();
                                int cx = cur % w;
                                int cy = cur / w;
                                bmp.SetPixel(cx, cy, System.Drawing.Color.FromArgb(0, 0, 0, 0));
                                for (int d = 0; d < 4; d++)
                                {
                                    int nx = cx + dx[d];
                                    int ny = cy + dy[d];
                                    if (nx >= 0 && nx < w && ny >= 0 && ny < h)
                                    {
                                        int ni = ny * w + nx;
                                        if (!visited[ni])
                                        {
                                            System.Drawing.Color c = bmp.GetPixel(nx, ny);
                                            int dist = Math.Max(Math.Abs(c.R - bgCol.R), Math.Max(Math.Abs(c.G - bgCol.G), Math.Abs(c.B - bgCol.B)));
                                            if (c.A < 30 || dist < 28)
                                            {
                                                visited[ni] = true;
                                                q.Enqueue(ni);
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }

                    string dir = System.IO.Path.GetDirectoryName(dstPath);
                    if (!Directory.Exists(dir)) Directory.CreateDirectory(dir);
                    bmp.Save(dstPath, System.Drawing.Imaging.ImageFormat.Png);
                }
            }
        }
    }

    public class HydrationController
    {
        public SavedState State;
        public List<int> HistoryStack = new List<int>();
        public int? PreviewStageOverride = null;
        public BitmapImage[] StageBitmaps = new BitmapImage[4];

        public event Action OnStateChanged;
        public event Action<string, bool, double> OnSpeak;
        public event Action<bool> OnDrinkEffects;

        private DispatcherTimer reminderTimer;
        private DispatcherTimer previewResetTimer;
        private Random rng = new Random();

        public HydrationController()
        {
            LoadState();
            ReloadImages();
            SetupTimers();
        }

        public static string TodayString()
        {
            return DateTime.Now.ToString("yyyy-MM-dd");
        }

        public static string AppDataDir()
        {
            string baseDir = Environment.GetFolderPath(Environment.SpecialFolder.ApplicationData);
            string dir = System.IO.Path.Combine(baseDir, "MacWaterPet");
            if (!Directory.Exists(dir)) Directory.CreateDirectory(dir);
            return dir;
        }

        public static string StateFilePath()
        {
            return System.IO.Path.Combine(AppDataDir(), "state.json");
        }

        public string CustomCharDir(string charId)
        {
            string d = System.IO.Path.Combine(AppDataDir(), "Characters", charId);
            if (!Directory.Exists(d)) Directory.CreateDirectory(d);
            return d;
        }

        public static string BundledAssetsRoot()
        {
            string exeDir = AppDomain.CurrentDomain.BaseDirectory;
            string direct = System.IO.Path.Combine(exeDir, "Assets");
            if (Directory.Exists(direct)) return direct;
            string parent = System.IO.Path.GetFullPath(System.IO.Path.Combine(exeDir, "..", "Assets"));
            if (Directory.Exists(parent)) return parent;
            return direct;
        }

        public double Percentage
        {
            get
            {
                if (State.GoalML <= 0) return 0.0;
                return (double)State.CurrentML / (double)State.GoalML;
            }
        }

        public int PercentInt
        {
            get { return (int)Math.Round(Percentage * 100.0); }
        }

        public int ActiveStageIndex
        {
            get
            {
                if (PreviewStageOverride.HasValue) return PreviewStageOverride.Value;
                double p = Percentage;
                if (p < 0.25) return 0;
                if (p < 0.55) return 1;
                if (p < 0.90) return 2;
                return 3;
            }
        }

        public CharacterProfile CurrentProfile
        {
            get { return Profiles.Find(State.SelectedCharacterID); }
        }

        public void LoadState()
        {
            string today = TodayString();
            JavaScriptSerializer ser = new JavaScriptSerializer();
            try
            {
                if (File.Exists(StateFilePath()))
                {
                    string json = File.ReadAllText(StateFilePath(), Encoding.UTF8);
                    State = ser.Deserialize<SavedState>(json);
                }
            }
            catch { State = null; }

            if (State == null)
            {
                State = new SavedState
                {
                    Day = today,
                    CurrentML = 0,
                    GoalML = 2000,
                    SelectedCharacterID = "shaosiyuan",
                    ReminderMinutes = 45,
                    PinOnTop = true,
                    PetScale = 1.0,
                    RotateCharactersOnDrink = false,
                    AutoCutoutOnImport = true,
                    HasWinPos = false
                };
            }
            else
            {
                if (State.Day != today)
                {
                    State.Day = today;
                    State.CurrentML = 0;
                }
                if (State.GoalML <= 0) State.GoalML = 2000;
                if (string.IsNullOrEmpty(State.SelectedCharacterID)) State.SelectedCharacterID = "shaosiyuan";
                if (State.PetScale < 0.7 || State.PetScale > 1.4) State.PetScale = 1.0;
            }
        }

        public void SaveState()
        {
            try
            {
                State.Day = TodayString();
                JavaScriptSerializer ser = new JavaScriptSerializer();
                File.WriteAllText(StateFilePath(), ser.Serialize(State), Encoding.UTF8);
            }
            catch { }
        }

        public void CheckDayRollover()
        {
            string today = TodayString();
            if (State.Day != today)
            {
                State.Day = today;
                State.CurrentML = 0;
                HistoryStack.Clear();
                SaveState();
                NotifyChanged();
            }
        }

        public void ReloadImages()
        {
            string cid = State.SelectedCharacterID;
            string customDir = CustomCharDir(cid);
            string bundledDir = System.IO.Path.Combine(BundledAssetsRoot(), cid);

            for (int i = 0; i < 4; i++)
            {
                StageBitmaps[i] = null;
                string fname = String.Format("stage{0}.png", i + 1);
                string cPath = System.IO.Path.Combine(customDir, fname);
                string bPath = System.IO.Path.Combine(bundledDir, fname);
                string chosen = File.Exists(cPath) ? cPath : (File.Exists(bPath) ? bPath : null);
                if (chosen != null)
                {
                    try
                    {
                        BitmapImage bi = new BitmapImage();
                        bi.BeginInit();
                        bi.CacheOption = BitmapCacheOption.OnLoad;
                        bi.UriSource = new Uri(chosen, UriKind.Absolute);
                        bi.EndInit();
                        bi.Freeze();
                        StageBitmaps[i] = bi;
                    }
                    catch { }
                }
            }
        }

        private void SetupTimers()
        {
            reminderTimer = new DispatcherTimer();
            reminderTimer.Tick += delegate { TriggerReminder(); };
            RescheduleReminder();

            previewResetTimer = new DispatcherTimer();
            previewResetTimer.Interval = TimeSpan.FromSeconds(3.5);
            previewResetTimer.Tick += delegate
            {
                previewResetTimer.Stop();
                PreviewStageOverride = null;
                NotifyChanged();
            };
        }

        public void RescheduleReminder()
        {
            if (reminderTimer == null) return;
            reminderTimer.Stop();
            if (State.ReminderMinutes > 0)
            {
                reminderTimer.Interval = TimeSpan.FromMinutes(State.ReminderMinutes);
                reminderTimer.Start();
            }
        }

        public string RandomStageQuote()
        {
            CharacterProfile p = CurrentProfile;
            int idx = Math.Min(ActiveStageIndex, p.StageQuotes.Length - 1);
            string[] arr = p.StageQuotes[idx];
            return arr[rng.Next(arr.Length)];
        }

        public void SelectCharacter(string id)
        {
            State.SelectedCharacterID = id;
            PreviewStageOverride = null;
            SaveState();
            ReloadImages();
            NotifyChanged();
            EmitSpeak(RandomStageQuote(), false, 3.8);
        }

        public void AddWater(int ml)
        {
            CheckDayRollover();
            int oldStage = ActiveStageIndex;
            HistoryStack.Add(State.CurrentML);
            if (HistoryStack.Count > 25) HistoryStack.RemoveAt(0);
            PreviewStageOverride = null;

            if (State.RotateCharactersOnDrink)
            {
                string[] cycle = new string[] { "shaosiyuan", "texas", "lappland", "peashooter", "cattail" };
                int pos = Array.IndexOf(cycle, State.SelectedCharacterID);
                State.SelectedCharacterID = cycle[(pos >= 0 ? pos + 1 : 0) % cycle.Length];
                ReloadImages();
            }

            State.CurrentML = Math.Max(0, State.CurrentML + ml);
            SaveState();
            NotifyChanged();

            int newStage = ActiveStageIndex;
            if (OnDrinkEffects != null) OnDrinkEffects(newStage >= 3);

            if (newStage > oldStage)
            {
                SystemSounds.Asterisk.Play();
                EmitSpeak(String.Format("✨ 进阶成「{0}」！{1}", CurrentProfile.StageLabels[newStage], RandomStageQuote()), false, 5.0);
            }
            else
            {
                EmitSpeak(String.Format("💧 +{0} ml！{1}", ml, RandomStageQuote()), false, 3.8);
            }
            RescheduleReminder();
        }

        public void UndoLastDrink()
        {
            if (HistoryStack.Count > 0)
            {
                int prev = HistoryStack[HistoryStack.Count - 1];
                HistoryStack.RemoveAt(HistoryStack.Count - 1);
                State.CurrentML = prev;
            }
            else
            {
                State.CurrentML = Math.Max(0, State.CurrentML - 100);
            }
            SaveState();
            NotifyChanged();
        }

        public void ResetToday()
        {
            HistoryStack.Add(State.CurrentML);
            State.CurrentML = 0;
            SaveState();
            NotifyChanged();
            EmitSpeak("已重置今日饮水记录，从第一杯水重新开始吧～", false, 3.5);
        }

        public void PreviewStage(int idx)
        {
            PreviewStageOverride = idx;
            previewResetTimer.Stop();
            previewResetTimer.Start();
            NotifyChanged();
        }

        public void TriggerReminder()
        {
            CheckDayRollover();
            SystemSounds.Asterisk.Play();
            if (OnDrinkEffects != null) OnDrinkEffects(false);
            EmitSpeak(CurrentProfile.ReminderQuote, true, 15.0);
        }

        public void NotifyChanged()
        {
            if (OnStateChanged != null) OnStateChanged();
        }

        public void EmitSpeak(string text, bool isReminder, double sec)
        {
            if (OnSpeak != null) OnSpeak(text, isReminder, sec);
        }

        public static bool IsStartupEnabled()
        {
            try
            {
                using (RegistryKey rk = Registry.CurrentUser.OpenSubKey(@"Software\Microsoft\Windows\CurrentVersion\Run", false))
                {
                    return rk != null && rk.GetValue("MacWaterPetWin") != null;
                }
            }
            catch { return false; }
        }

        public static void SetStartupEnabled(bool enable)
        {
            try
            {
                using (RegistryKey rk = Registry.CurrentUser.OpenSubKey(@"Software\Microsoft\Windows\CurrentVersion\Run", true))
                {
                    if (rk == null) return;
                    if (enable)
                    {
                        string exePath = Process.GetCurrentProcess().MainModule.FileName;
                        rk.SetValue("MacWaterPetWin", "\"" + exePath + "\"");
                    }
                    else
                    {
                        rk.DeleteValue("MacWaterPetWin", false);
                    }
                }
            }
            catch { }
        }
    }

    public static class SunflowerRenderer
    {
        public static void DrawSunflower(Canvas canvas, int stage)
        {
            canvas.Children.Clear();
            double cx = 68;
            double potBottom = 152;
            double potTop = potBottom - 44;
            double stemTopY = stage == 0 ? potTop - 16 : (stage == 1 ? potTop - 36 : (stage == 2 ? potTop - 58 : potTop - 74));

            // Stem
            Line stem = new Line
            {
                X1 = cx, Y1 = potTop + 4,
                X2 = cx, Y2 = stemTopY,
                Stroke = new SolidColorBrush(Color.FromRgb(56, 158, 82)),
                StrokeThickness = 5.5,
                StrokeStartLineCap = PenLineCap.Round,
                StrokeEndLineCap = PenLineCap.Round
            };
            canvas.Children.Add(stem);

            // Leaves
            if (stage == 0)
            {
                AddLeaf(canvas, cx, stemTopY + 4, -38, 18);
                AddLeaf(canvas, cx, stemTopY + 4, 38, 18);
            }
            else
            {
                AddLeaf(canvas, cx - 1, potTop - 16, -48, 24);
                if (stage >= 2) AddLeaf(canvas, cx + 1, potTop - 26, 48, 22);
            }

            // Bud or Sunflower Bloom
            if (stage == 1)
            {
                Ellipse bud = new Ellipse
                {
                    Width = 16, Height = 24,
                    Fill = new SolidColorBrush(Color.FromRgb(107, 199, 115))
                };
                Canvas.SetLeft(bud, cx - 8);
                Canvas.SetTop(bud, stemTopY - 18);
                canvas.Children.Add(bud);
            }
            else if (stage >= 2)
            {
                double petalR = stage == 2 ? 28 : 40;
                double coreR = stage == 2 ? 11 : 15;
                int count = stage == 2 ? 16 : 20;
                double pw = stage == 2 ? 9.5 : 12.5;

                for (int i = 0; i < count; i++)
                {
                    double ang = (i + 0.5) * 360.0 / count;
                    AddPetal(canvas, cx, stemTopY, ang, coreR * 0.8, petalR * 0.95, pw, Color.FromRgb(245, 184, 46));
                }
                for (int i = 0; i < count; i++)
                {
                    double ang = i * 360.0 / count;
                    AddPetal(canvas, cx, stemTopY, ang, coreR * 0.75, petalR, pw, Color.FromRgb(255, 217, 66));
                }

                Ellipse core = new Ellipse
                {
                    Width = coreR * 2, Height = coreR * 2,
                    Fill = new SolidColorBrush(Color.FromRgb(97, 59, 31))
                };
                Canvas.SetLeft(core, cx - coreR);
                Canvas.SetTop(core, stemTopY - coreR);
                canvas.Children.Add(core);
            }

            // Terracotta Pot
            Polygon pot = new Polygon
            {
                Fill = new SolidColorBrush(Color.FromRgb(237, 166, 122)),
                Points = new PointCollection
                {
                    new Point(cx - 34, potTop + 4),
                    new Point(cx + 34, potTop + 4),
                    new Point(cx + 24, potBottom),
                    new Point(cx - 24, potBottom)
                }
            };
            canvas.Children.Add(pot);

            Rectangle rim = new Rectangle
            {
                Width = 78, Height = 12, RadiusX = 6, RadiusY = 6,
                Fill = new SolidColorBrush(Color.FromRgb(247, 194, 158))
            };
            Canvas.SetLeft(rim, cx - 39);
            Canvas.SetTop(rim, potTop - 4);
            canvas.Children.Add(rim);

            Ellipse soil = new Ellipse
            {
                Width = 66, Height = 7,
                Fill = new SolidColorBrush(Color.FromRgb(97, 56, 33))
            };
            Canvas.SetLeft(soil, cx - 33);
            Canvas.SetTop(soil, potTop - 1);
            canvas.Children.Add(soil);
        }

        private static void AddLeaf(Canvas c, double bx, double by, double deg, double len)
        {
            Ellipse leaf = new Ellipse
            {
                Width = len * 0.64, Height = len,
                Fill = new SolidColorBrush(Color.FromRgb(77, 189, 102)),
                RenderTransformOrigin = new Point(0.5, 1.0),
                RenderTransform = new RotateTransform(deg)
            };
            Canvas.SetLeft(leaf, bx - len * 0.32);
            Canvas.SetTop(leaf, by - len);
            c.Children.Add(leaf);
        }

        private static void AddPetal(Canvas c, double cx, double cy, double deg, double innerR, double outerR, double w, Color col)
        {
            double len = outerR - innerR;
            Ellipse p = new Ellipse
            {
                Width = w, Height = len,
                Fill = new SolidColorBrush(col),
                RenderTransform = new RotateTransform(deg, w * 0.5, outerR)
            };
            Canvas.SetLeft(p, cx - w * 0.5);
            Canvas.SetTop(p, cy - outerR);
            c.Children.Add(p);
        }
    }

    public class ControlPanelWindow : Window
    {
        private HydrationController ctrl;
        private TextBlock headerInfo;
        private WrapPanel charGrid;
        private Grid stageRow;
        private CheckBox rotateChk;
        private CheckBox cutoutChk;
        private CheckBox topChk;
        private CheckBox startupChk;

        public ControlPanelWindow(HydrationController controller)
        {
            this.ctrl = controller;
            WindowStyle = WindowStyle.None;
            AllowsTransparency = true;
            Background = Brushes.Transparent;
            ShowInTaskbar = false;
            Topmost = true;
            Width = 356;
            SizeToContent = SizeToContent.Height;

            Border card = new Border
            {
                CornerRadius = new CornerRadius(16),
                Background = new SolidColorBrush(Color.FromArgb(245, 22, 28, 42)),
                BorderBrush = new SolidColorBrush(Color.FromArgb(75, 255, 255, 255)),
                BorderThickness = new Thickness(1.2),
                Margin = new Thickness(10),
                Padding = new Thickness(14),
                Effect = new DropShadowEffect { BlurRadius = 16, Opacity = 0.45, ShadowDepth = 4 }
            };

            StackPanel root = new StackPanel();

            // Header
            DockPanel header = new DockPanel { Margin = new Thickness(0, 0, 0, 10) };
            headerInfo = new TextBlock
            {
                Foreground = Brushes.White,
                FontSize = 13.5,
                FontWeight = FontWeights.Bold,
                VerticalAlignment = VerticalAlignment.Center
            };
            Button closeBtn = MakeSmallFlatButton("✕", delegate { this.Hide(); });
            closeBtn.Width = 24;
            DockPanel.SetDock(closeBtn, Dock.Right);
            header.Children.Add(closeBtn);
            header.Children.Add(headerInfo);
            root.Children.Add(header);

            // 1. Quick Drink Row
            root.Children.Add(MakeSectionLabel("记录饮水（双击桌面小宠也可快捷 +200ml）"));
            UniformGrid drinkGrid = new UniformGrid { Columns = 4, Margin = new Thickness(0, 4, 0, 10) };
            drinkGrid.Children.Add(MakeMintButton("💧 +100", delegate { ctrl.AddWater(100); }));
            drinkGrid.Children.Add(MakeMintButton("🍵 +200", delegate { ctrl.AddWater(200); }));
            drinkGrid.Children.Add(MakeMintButton("🥤 +350", delegate { ctrl.AddWater(350); }));
            drinkGrid.Children.Add(MakeDarkButton("↩ 撤销", delegate { ctrl.UndoLastDrink(); }));
            root.Children.Add(drinkGrid);

            // 2. Character Switcher
            DockPanel charHeader = new DockPanel { Margin = new Thickness(0, 2, 0, 4) };
            rotateChk = new CheckBox
            {
                Content = "喝水自动轮换角色",
                Foreground = new SolidColorBrush(Color.FromRgb(200, 212, 230)),
                FontSize = 11,
                IsChecked = ctrl.State.RotateCharactersOnDrink,
                VerticalAlignment = VerticalAlignment.Center
            };
            rotateChk.Click += delegate
            {
                ctrl.State.RotateCharactersOnDrink = rotateChk.IsChecked == true;
                ctrl.SaveState();
            };
            DockPanel.SetDock(rotateChk, Dock.Right);
            charHeader.Children.Add(rotateChk);
            charHeader.Children.Add(MakeSectionLabel("切换桌面伙伴 IP"));
            root.Children.Add(charHeader);

            charGrid = new WrapPanel { Margin = new Thickness(0, 2, 0, 10) };
            root.Children.Add(charGrid);

            // 3. Stage Thumbnails & Importer
            DockPanel stageHeader = new DockPanel { Margin = new Thickness(0, 0, 0, 4) };
            cutoutChk = new CheckBox
            {
                Content = "自动去白底",
                Foreground = new SolidColorBrush(Color.FromRgb(200, 212, 230)),
                FontSize = 11,
                IsChecked = ctrl.State.AutoCutoutOnImport
            };
            cutoutChk.Click += delegate
            {
                ctrl.State.AutoCutoutOnImport = cutoutChk.IsChecked == true;
                ctrl.SaveState();
            };
            DockPanel.SetDock(cutoutChk, Dock.Right);
            stageHeader.Children.Add(cutoutChk);
            stageHeader.Children.Add(MakeSectionLabel("四阶段形态（点图预览 · 点「换图」自定义）"));
            root.Children.Add(stageHeader);

            stageRow = new Grid { Margin = new Thickness(0, 2, 0, 10) };
            for (int c = 0; c < 4; c++) stageRow.ColumnDefinitions.Add(new ColumnDefinition());
            root.Children.Add(stageRow);

            // 4. Goal & Reminder Row
            Grid optGrid = new Grid { Margin = new Thickness(0, 2, 0, 8) };
            optGrid.ColumnDefinitions.Add(new ColumnDefinition { Width = new GridLength(1, GridUnitType.Star) });
            optGrid.ColumnDefinitions.Add(new ColumnDefinition { Width = new GridLength(1, GridUnitType.Star) });
            optGrid.ColumnDefinitions.Add(new ColumnDefinition { Width = GridLength.Auto });

            ComboBox goalBox = new ComboBox { Margin = new Thickness(0, 0, 6, 0), FontSize = 11.5 };
            int[] goals = new int[] { 1500, 2000, 2500, 3000 };
            for (int i = 0; i < goals.Length; i++)
            {
                ComboBoxItem item = new ComboBoxItem { Content = goals[i] + " ml", Tag = goals[i] };
                if (ctrl.State.GoalML == goals[i]) item.IsSelected = true;
                goalBox.Items.Add(item);
            }
            goalBox.SelectionChanged += delegate
            {
                ComboBoxItem sel = goalBox.SelectedItem as ComboBoxItem;
                if (sel != null) { ctrl.State.GoalML = (int)sel.Tag; ctrl.SaveState(); ctrl.NotifyChanged(); }
            };
            Grid.SetColumn(goalBox, 0);
            optGrid.Children.Add(goalBox);

            ComboBox remBox = new ComboBox { Margin = new Thickness(0, 0, 6, 0), FontSize = 11.5 };
            int[] mins = new int[] { 30, 45, 60, 0 };
            string[] minLabels = new string[] { "每 30 分钟提醒", "每 45 分钟提醒", "每 60 分钟提醒", "关闭提醒" };
            for (int i = 0; i < mins.Length; i++)
            {
                ComboBoxItem item = new ComboBoxItem { Content = minLabels[i], Tag = mins[i] };
                if (ctrl.State.ReminderMinutes == mins[i]) item.IsSelected = true;
                remBox.Items.Add(item);
            }
            remBox.SelectionChanged += delegate
            {
                ComboBoxItem sel = remBox.SelectedItem as ComboBoxItem;
                if (sel != null) { ctrl.State.ReminderMinutes = (int)sel.Tag; ctrl.SaveState(); ctrl.RescheduleReminder(); }
            };
            Grid.SetColumn(remBox, 1);
            optGrid.Children.Add(remBox);

            Button testBtn = MakeDarkButton("🔔 试一下", delegate { ctrl.TriggerReminder(); });
            testBtn.Padding = new Thickness(10, 4, 10, 4);
            Grid.SetColumn(testBtn, 2);
            optGrid.Children.Add(testBtn);
            root.Children.Add(optGrid);

            // 5. Checkboxes: Topmost & Startup
            WrapPanel chkRow = new WrapPanel { Margin = new Thickness(0, 2, 0, 8) };
            topChk = new CheckBox
            {
                Content = "置顶悬浮显示",
                Foreground = Brushes.White,
                FontSize = 11.5,
                Margin = new Thickness(0, 0, 16, 0),
                IsChecked = ctrl.State.PinOnTop
            };
            topChk.Click += delegate
            {
                ctrl.State.PinOnTop = topChk.IsChecked == true;
                ctrl.SaveState();
                ctrl.NotifyChanged();
            };
            startupChk = new CheckBox
            {
                Content = "开机自动启动",
                Foreground = Brushes.White,
                FontSize = 11.5,
                IsChecked = HydrationController.IsStartupEnabled()
            };
            startupChk.Click += delegate
            {
                HydrationController.SetStartupEnabled(startupChk.IsChecked == true);
            };
            chkRow.Children.Add(topChk);
            chkRow.Children.Add(startupChk);
            root.Children.Add(chkRow);

            // 6. Scale Slider + Reset + Quit
            DockPanel bottomBar = new DockPanel();
            Button quitBtn = MakeDarkButton("退出", delegate { Application.Current.Shutdown(); });
            quitBtn.Padding = new Thickness(10, 4, 10, 4);
            DockPanel.SetDock(quitBtn, Dock.Right);

            Button resetBtn = MakeDarkButton("重置今日", delegate { ctrl.ResetToday(); });
            resetBtn.Padding = new Thickness(10, 4, 10, 4);
            resetBtn.Margin = new Thickness(0, 0, 6, 0);
            DockPanel.SetDock(resetBtn, Dock.Right);

            TextBlock sizeLbl = new TextBlock
            {
                Text = "大小",
                Foreground = new SolidColorBrush(Color.FromRgb(180, 195, 215)),
                FontSize = 11,
                VerticalAlignment = VerticalAlignment.Center,
                Margin = new Thickness(0, 0, 6, 0)
            };
            DockPanel.SetDock(sizeLbl, Dock.Left);

            Slider scaleSlider = new Slider
            {
                Minimum = 0.75, Maximum = 1.30,
                Value = ctrl.State.PetScale,
                VerticalAlignment = VerticalAlignment.Center,
                Margin = new Thickness(0, 0, 10, 0)
            };
            scaleSlider.ValueChanged += delegate
            {
                ctrl.State.PetScale = scaleSlider.Value;
                ctrl.SaveState();
                ctrl.NotifyChanged();
            };

            bottomBar.Children.Add(quitBtn);
            bottomBar.Children.Add(resetBtn);
            bottomBar.Children.Add(sizeLbl);
            bottomBar.Children.Add(scaleSlider);
            root.Children.Add(bottomBar);

            card.Child = root;
            Content = card;

            Deactivated += delegate { this.Hide(); };
            ctrl.OnStateChanged += RefreshUI;
            RefreshUI();
        }

        public void RefreshUI()
        {
            CharacterProfile cp = ctrl.CurrentProfile;
            headerInfo.Text = String.Format("{0} {1} · {2}/{3} ml ({4}%)",
                cp.Icon, cp.Name, ctrl.State.CurrentML, ctrl.State.GoalML, ctrl.PercentInt);

            charGrid.Children.Clear();
            for (int i = 0; i < Profiles.All.Length; i++)
            {
                CharacterProfile p = Profiles.All[i];
                bool sel = p.Id == ctrl.State.SelectedCharacterID;
                Border b = new Border
                {
                    Width = 96,
                    Margin = new Thickness(0, 0, 5, 5),
                    Padding = new Thickness(6, 5, 6, 5),
                    CornerRadius = new CornerRadius(8),
                    Cursor = Cursors.Hand,
                    Background = new SolidColorBrush(sel ? Color.FromArgb(75, 56, 199, 150) : Color.FromArgb(28, 255, 255, 255)),
                    BorderBrush = new SolidColorBrush(sel ? Color.FromRgb(56, 199, 150) : Colors.Transparent),
                    BorderThickness = new Thickness(1)
                };
                TextBlock tb = new TextBlock
                {
                    Text = p.Icon + " " + p.Name,
                    Foreground = Brushes.White,
                    FontSize = 11.5,
                    FontWeight = sel ? FontWeights.Bold : FontWeights.Normal,
                    HorizontalAlignment = HorizontalAlignment.Center
                };
                b.Child = tb;
                string pid = p.Id;
                b.MouseLeftButtonUp += delegate { ctrl.SelectCharacter(pid); };
                charGrid.Children.Add(b);
            }

            stageRow.Children.Clear();
            stageRow.Visibility = ctrl.State.SelectedCharacterID == "sunflower" ? Visibility.Collapsed : Visibility.Visible;
            if (ctrl.State.SelectedCharacterID != "sunflower")
            {
                for (int idx = 0; idx < 4; idx++)
                {
                    int stageIdx = idx;
                    StackPanel sp = new StackPanel { Margin = new Thickness(2, 0, 2, 0) };
                    Border box = new Border
                    {
                        Height = 60,
                        CornerRadius = new CornerRadius(10),
                        Cursor = Cursors.Hand,
                        Background = new SolidColorBrush(Color.FromArgb(30, 255, 255, 255)),
                        BorderBrush = new SolidColorBrush(ctrl.ActiveStageIndex == idx ? Color.FromRgb(78, 238, 205) : Colors.Transparent),
                        BorderThickness = new Thickness(1.4)
                    };
                    if (ctrl.StageBitmaps[idx] != null)
                    {
                        Image im = new Image { Source = ctrl.StageBitmaps[idx], Width = 50, Height = 50, Stretch = Stretch.Uniform };
                        RenderOptions.SetBitmapScalingMode(im, BitmapScalingMode.HighQuality);
                        box.Child = im;
                    }
                    else
                    {
                        box.Child = new TextBlock { Text = "+", Foreground = Brushes.Gray, HorizontalAlignment = HorizontalAlignment.Center, VerticalAlignment = VerticalAlignment.Center };
                    }
                    box.MouseLeftButtonUp += delegate { ctrl.PreviewStage(stageIdx); };
                    sp.Children.Add(box);

                    sp.Children.Add(new TextBlock
                    {
                        Text = cp.StageLabels[idx],
                        Foreground = new SolidColorBrush(Color.FromRgb(180, 195, 215)),
                        FontSize = 9.5,
                        HorizontalAlignment = HorizontalAlignment.Center,
                        Margin = new Thickness(0, 3, 0, 3)
                    });

                    Button impBtn = MakeDarkButton("换图", delegate { PickStageImage(stageIdx); });
                    impBtn.FontSize = 10;
                    impBtn.Padding = new Thickness(4, 2, 4, 2);
                    sp.Children.Add(impBtn);

                    Grid.SetColumn(sp, idx);
                    stageRow.Children.Add(sp);
                }
            }
        }

        private void PickStageImage(int stageIdx)
        {
            System.Windows.Forms.OpenFileDialog dlg = new System.Windows.Forms.OpenFileDialog();
            dlg.Title = "选择阶段透明贴纸或表情包";
            dlg.Filter = "图片文件|*.png;*.jpg;*.jpeg;*.webp;*.bmp";
            if (dlg.ShowDialog() == System.Windows.Forms.DialogResult.OK)
            {
                string dst = System.IO.Path.Combine(ctrl.CustomCharDir(ctrl.State.SelectedCharacterID), String.Format("stage{0}.png", stageIdx + 1));
                try
                {
                    ImageCutoutUtil.ImportImage(dlg.FileName, dst, ctrl.State.AutoCutoutOnImport);
                    ctrl.ReloadImages();
                    ctrl.PreviewStage(stageIdx);
                }
                catch { }
            }
        }

        private static TextBlock MakeSectionLabel(string txt)
        {
            return new TextBlock
            {
                Text = txt,
                Foreground = new SolidColorBrush(Color.FromRgb(175, 190, 212)),
                FontSize = 11
            };
        }

        private static Button MakeMintButton(string title, RoutedEventHandler onClick)
        {
            Button b = new Button
            {
                Content = title,
                Margin = new Thickness(2),
                Padding = new Thickness(4, 6, 4, 6),
                Foreground = new SolidColorBrush(Color.FromRgb(10, 38, 30)),
                Background = new SolidColorBrush(Color.FromRgb(72, 226, 184)),
                BorderThickness = new Thickness(0),
                FontWeight = FontWeights.Bold,
                FontSize = 11.5,
                Cursor = Cursors.Hand
            };
            b.Click += onClick;
            return b;
        }

        private static Button MakeDarkButton(string title, RoutedEventHandler onClick)
        {
            Button b = new Button
            {
                Content = title,
                Margin = new Thickness(2),
                Padding = new Thickness(4, 5, 4, 5),
                Foreground = Brushes.White,
                Background = new SolidColorBrush(Color.FromArgb(48, 255, 255, 255)),
                BorderBrush = new SolidColorBrush(Color.FromArgb(60, 255, 255, 255)),
                BorderThickness = new Thickness(1),
                FontSize = 11.5,
                Cursor = Cursors.Hand
            };
            b.Click += onClick;
            return b;
        }

        private static Button MakeSmallFlatButton(string title, RoutedEventHandler onClick)
        {
            Button b = new Button
            {
                Content = title,
                Background = Brushes.Transparent,
                Foreground = Brushes.LightGray,
                BorderThickness = new Thickness(0),
                Cursor = Cursors.Hand
            };
            b.Click += onClick;
            return b;
        }
    }

    public class PetFloatingWindow : Window
    {
        private HydrationController ctrl;
        private ControlPanelWindow panelWin;
        private System.Windows.Forms.NotifyIcon trayIcon;

        private ScaleTransform rootScale;
        private TranslateTransform petFloatTransform;
        private ScaleTransform petStageScale;
        private Image petImage;
        private Canvas sunflowerCanvas;
        private Canvas particleCanvas;

        private Border speechBubble;
        private TextBlock speechText;
        private Button speechQuickBtn;
        private DispatcherTimer speechDismissTimer;

        private TextBlock pctNumText;
        private TextBlock mlReadoutText;
        private Border waterFillBar;

        private Point mouseDownScreenPt;
        private bool mouseIsDown = false;
        private DispatcherTimer singleClickTimer;
        private double animPhase = 0;

        public PetFloatingWindow(HydrationController controller)
        {
            this.ctrl = controller;
            Title = "少司缘喝水小宠";
            WindowStyle = WindowStyle.None;
            AllowsTransparency = true;
            Background = Brushes.Transparent;
            ShowInTaskbar = false;
            ResizeMode = ResizeMode.NoResize;
            Width = 330;
            Height = 290;
            Topmost = ctrl.State.PinOnTop;

            Rect workArea = SystemParameters.WorkArea;
            if (ctrl.State.HasWinPos)
            {
                Left = Math.Max(workArea.Left, Math.Min(workArea.Right - Width, ctrl.State.WinX));
                Top = Math.Max(workArea.Top, Math.Min(workArea.Bottom - Height, ctrl.State.WinY));
            }
            else
            {
                Left = workArea.Right - Width - 36;
                Top = workArea.Bottom - Height - 36;
            }

            BuildVisualTree();
            SetupTrayIcon();

            LocationChanged += delegate
            {
                ctrl.State.WinX = Left;
                ctrl.State.WinY = Top;
                ctrl.State.HasWinPos = true;
                ctrl.SaveState();
            };

            ctrl.OnStateChanged += RefreshFromState;
            ctrl.OnSpeak += ShowBubble;
            ctrl.OnDrinkEffects += PlayCelebration;

            // 60fps gentle breathing animation
            DispatcherTimer floatTimer = new DispatcherTimer { Interval = TimeSpan.FromMilliseconds(33) };
            floatTimer.Tick += delegate
            {
                animPhase += 0.085;
                petFloatTransform.Y = Math.Sin(animPhase) * 3.0;
            };
            floatTimer.Start();

            singleClickTimer = new DispatcherTimer { Interval = TimeSpan.FromMilliseconds(210) };
            singleClickTimer.Tick += delegate
            {
                singleClickTimer.Stop();
                PlayBounce();
                ShowBubble(ctrl.RandomStageQuote(), false, 4.0);
            };

            speechDismissTimer = new DispatcherTimer();
            speechDismissTimer.Tick += delegate
            {
                speechDismissTimer.Stop();
                speechBubble.Visibility = Visibility.Collapsed;
            };

            RefreshFromState();

            DispatcherTimer greetTimer = new DispatcherTimer { Interval = TimeSpan.FromMilliseconds(700) };
            greetTimer.Tick += delegate
            {
                greetTimer.Stop();
                ShowBubble(ctrl.RandomStageQuote(), false, 4.5);
            };
            greetTimer.Start();
        }

        private void BuildVisualTree()
        {
            rootScale = new ScaleTransform(ctrl.State.PetScale, ctrl.State.PetScale);
            StackPanel outer = new StackPanel
            {
                RenderTransformOrigin = new Point(0.5, 0.8),
                RenderTransform = rootScale,
                Margin = new Thickness(8, 4, 8, 6)
            };

            // 1. Speech Bubble Slot (Fixed 68px height so layout never shifts)
            Grid bubbleSlot = new Grid { Height = 68, Width = 286 };
            speechBubble = new Border
            {
                Visibility = Visibility.Collapsed,
                VerticalAlignment = VerticalAlignment.Bottom,
                HorizontalAlignment = HorizontalAlignment.Center,
                CornerRadius = new CornerRadius(14),
                Background = new SolidColorBrush(Color.FromArgb(224, 18, 26, 44)),
                BorderBrush = new SolidColorBrush(Color.FromArgb(95, 120, 245, 215)),
                BorderThickness = new Thickness(1.1),
                Padding = new Thickness(12, 7, 12, 7),
                Effect = new DropShadowEffect { BlurRadius = 10, Opacity = 0.38, ShadowDepth = 2 }
            };
            StackPanel bubbleRow = new StackPanel { Orientation = Orientation.Horizontal };
            speechText = new TextBlock
            {
                Foreground = Brushes.White,
                FontSize = 11.5,
                MaxWidth = 195,
                TextWrapping = TextWrapping.Wrap,
                VerticalAlignment = VerticalAlignment.Center
            };
            speechQuickBtn = new Button
            {
                Content = "+200ml",
                Visibility = Visibility.Collapsed,
                Margin = new Thickness(8, 0, 0, 0),
                Padding = new Thickness(8, 3, 8, 3),
                FontSize = 11,
                FontWeight = FontWeights.Bold,
                Foreground = new SolidColorBrush(Color.FromRgb(12, 42, 34)),
                Background = new SolidColorBrush(Color.FromRgb(110, 244, 212)),
                BorderThickness = new Thickness(0),
                Cursor = Cursors.Hand
            };
            speechQuickBtn.Click += delegate { ctrl.AddWater(200); };
            bubbleRow.Children.Add(speechText);
            bubbleRow.Children.Add(speechQuickBtn);
            speechBubble.Child = bubbleRow;
            speechBubble.MouseLeftButtonUp += delegate { speechBubble.Visibility = Visibility.Collapsed; };
            bubbleSlot.Children.Add(speechBubble);
            outer.Children.Add(bubbleSlot);

            // 2. Main Row: Left Character + Right Water Tube
            StackPanel mainRow = new StackPanel
            {
                Orientation = Orientation.Horizontal,
                HorizontalAlignment = HorizontalAlignment.Center,
                VerticalAlignment = VerticalAlignment.Bottom
            };

            // LEFT: Pet Container
            Grid petContainer = new Grid
            {
                Width = 158,
                Height = 166,
                Background = new SolidColorBrush(Color.FromArgb(1, 0, 0, 0)), // hit-testable transparent
                Cursor = Cursors.SizeAll
            };
            petFloatTransform = new TranslateTransform(0, 0);
            petStageScale = new ScaleTransform(1.0, 1.0);
            TransformGroup petTransforms = new TransformGroup();
            petTransforms.Children.Add(petStageScale);
            petTransforms.Children.Add(petFloatTransform);

            Grid spriteHolder = new Grid
            {
                Width = 154, Height = 160,
                VerticalAlignment = VerticalAlignment.Bottom,
                RenderTransformOrigin = new Point(0.5, 1.0),
                RenderTransform = petTransforms,
                Effect = new DropShadowEffect { BlurRadius = 10, Opacity = 0.36, ShadowDepth = 3 }
            };

            petImage = new Image
            {
                Width = 152, Height = 158,
                Stretch = Stretch.Uniform,
                VerticalAlignment = VerticalAlignment.Bottom
            };
            RenderOptions.SetBitmapScalingMode(petImage, BitmapScalingMode.HighQuality);

            sunflowerCanvas = new Canvas { Width = 136, Height = 158, Visibility = Visibility.Collapsed };
            particleCanvas = new Canvas { Width = 154, Height = 160, IsHitTestVisible = false };

            spriteHolder.Children.Add(petImage);
            spriteHolder.Children.Add(sunflowerCanvas);
            petContainer.Children.Add(spriteHolder);
            petContainer.Children.Add(particleCanvas);

            petContainer.MouseLeftButtonDown += Pet_MouseLeftButtonDown;
            petContainer.MouseMove += Pet_MouseMove;
            petContainer.MouseLeftButtonUp += Pet_MouseLeftButtonUp;
            petContainer.MouseRightButtonUp += delegate { ToggleControlPanel(); };
            mainRow.Children.Add(petContainer);

            // RIGHT: Percentage + Frosted Water Capsule + ••• Circle Button + ml Label
            StackPanel gaugeCol = new StackPanel
            {
                Width = 90,
                Margin = new Thickness(8, 0, 0, 0),
                VerticalAlignment = VerticalAlignment.Bottom
            };

            DropShadowEffect textShadow = new DropShadowEffect { BlurRadius = 5, Opacity = 0.75, ShadowDepth = 1.5 };

            // Percentage Header ("86%")
            StackPanel pctHeader = new StackPanel
            {
                Orientation = Orientation.Horizontal,
                HorizontalAlignment = HorizontalAlignment.Center,
                Margin = new Thickness(0, 0, 0, 4),
                Effect = textShadow
            };
            pctNumText = new TextBlock
            {
                Text = "0",
                Foreground = Brushes.White,
                FontSize = 23,
                FontWeight = FontWeights.ExtraBold
            };
            TextBlock pctSign = new TextBlock
            {
                Text = "%",
                Foreground = Brushes.White,
                FontSize = 13.5,
                FontWeight = FontWeights.Bold,
                VerticalAlignment = VerticalAlignment.Bottom,
                Margin = new Thickness(1, 0, 0, 3)
            };
            pctHeader.Children.Add(pctNumText);
            pctHeader.Children.Add(pctSign);
            gaugeCol.Children.Add(pctHeader);

            // Tube + ••• Circle Button Stack
            Grid tubeStack = new Grid { Height = 136, Width = 40 };

            Border glassTube = new Border
            {
                Width = 28, Height = 122,
                VerticalAlignment = VerticalAlignment.Top,
                HorizontalAlignment = HorizontalAlignment.Center,
                CornerRadius = new CornerRadius(14),
                Background = new SolidColorBrush(Color.FromArgb(115, 196, 216, 224)),
                BorderBrush = new SolidColorBrush(Color.FromArgb(128, 255, 255, 255)),
                BorderThickness = new Thickness(1.2),
                Clip = new RectangleGeometry(new Rect(0, 0, 28, 122), 14, 14),
                Effect = new DropShadowEffect { BlurRadius = 7, Opacity = 0.28, ShadowDepth = 2 }
            };
            glassTube.MouseLeftButtonDown += delegate(object s, MouseButtonEventArgs ev)
            {
                if (ev.ClickCount >= 2) ctrl.AddWater(200);
            };

            Grid liquidContainer = new Grid { VerticalAlignment = VerticalAlignment.Bottom };
            LinearGradientBrush aquaBrush = new LinearGradientBrush(
                Color.FromRgb(74, 214, 184),
                Color.FromRgb(126, 246, 220),
                new Point(0.5, 1.0),
                new Point(0.5, 0.0)
            );
            waterFillBar = new Border
            {
                Width = 28,
                Height = 0,
                VerticalAlignment = VerticalAlignment.Bottom,
                Background = aquaBrush
            };
            Border meniscus = new Border
            {
                Height = 4.5,
                VerticalAlignment = VerticalAlignment.Top,
                Background = new SolidColorBrush(Color.FromArgb(228, 218, 255, 246))
            };
            waterFillBar.Child = meniscus;
            liquidContainer.Children.Add(waterFillBar);
            glassTube.Child = liquidContainer;
            tubeStack.Children.Add(glassTube);

            // Circular Emerald ••• Button at Bottom of Tube
            Border dotsBtn = new Border
            {
                Width = 32, Height = 32,
                CornerRadius = new CornerRadius(16),
                VerticalAlignment = VerticalAlignment.Bottom,
                HorizontalAlignment = HorizontalAlignment.Center,
                Background = new SolidColorBrush(Color.FromRgb(56, 199, 150)),
                BorderBrush = Brushes.White,
                BorderThickness = new Thickness(2.3),
                Cursor = Cursors.Hand,
                Effect = new DropShadowEffect { BlurRadius = 6, Opacity = 0.35, ShadowDepth = 1.5 }
            };
            StackPanel dotsInner = new StackPanel
            {
                Orientation = Orientation.Horizontal,
                HorizontalAlignment = HorizontalAlignment.Center,
                VerticalAlignment = VerticalAlignment.Center
            };
            for (int d = 0; d < 3; d++)
            {
                dotsInner.Children.Add(new Ellipse
                {
                    Width = 3.5, Height = 3.5,
                    Fill = Brushes.White,
                    Margin = new Thickness(1.4, 0, 1.4, 0)
                });
            }
            dotsBtn.Child = dotsInner;
            dotsBtn.MouseLeftButtonUp += delegate { ToggleControlPanel(); };
            tubeStack.Children.Add(dotsBtn);
            gaugeCol.Children.Add(tubeStack);

            // Bottom Milliliter Label ("1710/2000 ml")
            mlReadoutText = new TextBlock
            {
                Text = "0/2000 ml",
                Foreground = Brushes.White,
                FontSize = 11,
                FontWeight = FontWeights.SemiBold,
                HorizontalAlignment = HorizontalAlignment.Center,
                Margin = new Thickness(0, 5, 0, 0),
                Effect = textShadow
            };
            gaugeCol.Children.Add(mlReadoutText);

            mainRow.Children.Add(gaugeCol);
            outer.Children.Add(mainRow);
            Content = outer;
        }

        private void Pet_MouseLeftButtonDown(object sender, MouseButtonEventArgs e)
        {
            if (e.ClickCount >= 2)
            {
                singleClickTimer.Stop();
                mouseIsDown = false;
                ctrl.AddWater(200);
                return;
            }
            mouseIsDown = true;
            mouseDownScreenPt = PointToScreen(e.GetPosition(this));
        }

        private void Pet_MouseMove(object sender, MouseEventArgs e)
        {
            if (!mouseIsDown || e.LeftButton != MouseButtonState.Pressed) return;
            Point cur = PointToScreen(e.GetPosition(this));
            if (Math.Abs(cur.X - mouseDownScreenPt.X) > 4 || Math.Abs(cur.Y - mouseDownScreenPt.Y) > 4)
            {
                mouseIsDown = false;
                singleClickTimer.Stop();
                try { this.DragMove(); } catch { }
            }
        }

        private void Pet_MouseLeftButtonUp(object sender, MouseButtonEventArgs e)
        {
            if (mouseIsDown)
            {
                mouseIsDown = false;
                singleClickTimer.Stop();
                singleClickTimer.Start();
            }
        }

        private void RefreshFromState()
        {
            Topmost = ctrl.State.PinOnTop;
            rootScale.ScaleX = ctrl.State.PetScale;
            rootScale.ScaleY = ctrl.State.PetScale;

            int st = ctrl.ActiveStageIndex;
            double[] scales = new double[] { 0.85, 0.92, 0.99, 1.05 };
            petStageScale.ScaleX = scales[st];
            petStageScale.ScaleY = scales[st];

            if (ctrl.State.SelectedCharacterID == "sunflower")
            {
                petImage.Visibility = Visibility.Collapsed;
                sunflowerCanvas.Visibility = Visibility.Visible;
                SunflowerRenderer.DrawSunflower(sunflowerCanvas, st);
            }
            else
            {
                sunflowerCanvas.Visibility = Visibility.Collapsed;
                petImage.Visibility = Visibility.Visible;
                petImage.Source = ctrl.StageBitmaps[st];
            }

            pctNumText.Text = ctrl.PercentInt.ToString();
            mlReadoutText.Text = String.Format("{0}/{1} ml", ctrl.State.CurrentML, ctrl.State.GoalML);

            double clamped = Math.Max(0.0, Math.Min(1.0, ctrl.Percentage));
            double targetH = clamped > 0.005 ? Math.Max(10.0, clamped * 122.0) : 0.0;
            DoubleAnimation hAnim = new DoubleAnimation(targetH, TimeSpan.FromMilliseconds(420))
            {
                EasingFunction = new QuadraticEase { EasingMode = EasingMode.EaseOut }
            };
            waterFillBar.BeginAnimation(FrameworkElement.HeightProperty, hAnim);

            if (trayIcon != null)
            {
                trayIcon.Text = String.Format("喝水小宠 · {0}% ({1}/{2} ml)", ctrl.PercentInt, ctrl.State.CurrentML, ctrl.State.GoalML);
            }
        }

        private void ShowBubble(string text, bool isReminder, double sec)
        {
            speechText.Text = text;
            speechQuickBtn.Visibility = isReminder ? Visibility.Visible : Visibility.Collapsed;
            speechBubble.Visibility = Visibility.Visible;
            speechDismissTimer.Stop();
            speechDismissTimer.Interval = TimeSpan.FromSeconds(sec);
            speechDismissTimer.Start();
        }

        private void PlayBounce()
        {
            double[] scales = new double[] { 0.85, 0.92, 0.99, 1.05 };
            double baseS = scales[ctrl.ActiveStageIndex];
            DoubleAnimation bounce = new DoubleAnimation(baseS, baseS * 1.09, TimeSpan.FromMilliseconds(130))
            {
                AutoReverse = true,
                FillBehavior = FillBehavior.Stop
            };
            petStageScale.BeginAnimation(ScaleTransform.ScaleYProperty, bounce);
        }

        private void PlayCelebration(bool isFull)
        {
            PlayBounce();
            particleCanvas.Children.Clear();
            for (int i = 0; i < 5; i++)
            {
                TextBlock p = new TextBlock
                {
                    Text = isFull ? (i % 2 == 0 ? "♥" : "✨") : (i % 2 == 0 ? "💧" : "✨"),
                    FontSize = i % 2 == 0 ? 15 : 12,
                    Foreground = new SolidColorBrush(Color.FromRgb(255, 130, 170))
                };
                double startX = 68 + (i - 2) * 22;
                Canvas.SetLeft(p, startX);
                Canvas.SetTop(p, 110);
                particleCanvas.Children.Add(p);

                DoubleAnimation moveUp = new DoubleAnimation(110, 12 - (i % 3) * 14, TimeSpan.FromMilliseconds(900));
                DoubleAnimation fadeOut = new DoubleAnimation(1.0, 0.0, TimeSpan.FromMilliseconds(900));
                p.BeginAnimation(Canvas.TopProperty, moveUp);
                p.BeginAnimation(UIElement.OpacityProperty, fadeOut);
            }
        }

        private void ToggleControlPanel()
        {
            if (panelWin == null)
            {
                panelWin = new ControlPanelWindow(ctrl);
            }
            if (panelWin.IsVisible)
            {
                panelWin.Hide();
                return;
            }
            panelWin.RefreshUI();
            Rect wa = SystemParameters.WorkArea;
            double px = Left - panelWin.Width + 10;
            if (px < wa.Left + 8) px = Left + Width - 10;
            double py = Math.Max(wa.Top + 8, Math.Min(wa.Bottom - 430, Top - 40));
            panelWin.Left = px;
            panelWin.Top = py;
            panelWin.Show();
            panelWin.Activate();
        }

        private void SetupTrayIcon()
        {
            trayIcon = new System.Windows.Forms.NotifyIcon();
            try
            {
                string exePath = Process.GetCurrentProcess().MainModule.FileName;
                trayIcon.Icon = System.Drawing.Icon.ExtractAssociatedIcon(exePath);
            }
            catch
            {
                trayIcon.Icon = System.Drawing.SystemIcons.Information;
            }
            trayIcon.Visible = true;
            trayIcon.DoubleClick += delegate { ToggleControlPanel(); };

            System.Windows.Forms.ContextMenuStrip menu = new System.Windows.Forms.ContextMenuStrip();
            menu.Items.Add("🍵 喝一杯水 (+200 ml)", null, delegate { Dispatcher.Invoke(new Action(delegate { ctrl.AddWater(200); })); });
            menu.Items.Add("💧 喝一口水 (+100 ml)", null, delegate { Dispatcher.Invoke(new Action(delegate { ctrl.AddWater(100); })); });
            menu.Items.Add("-");
            for (int i = 0; i < Profiles.All.Length; i++)
            {
                CharacterProfile p = Profiles.All[i];
                string pid = p.Id;
                menu.Items.Add("切换：" + p.Icon + " " + p.Name, null, delegate
                {
                    Dispatcher.Invoke(new Action(delegate { ctrl.SelectCharacter(pid); }));
                });
            }
            menu.Items.Add("-");
            menu.Items.Add("⚙️ 打开小宠设置面板", null, delegate { Dispatcher.Invoke(new Action(ToggleControlPanel)); });
            menu.Items.Add("📍 召唤小宠回到屏幕右下角", null, delegate
            {
                Dispatcher.Invoke(new Action(delegate
                {
                    Rect wa = SystemParameters.WorkArea;
                    Left = wa.Right - Width - 36;
                    Top = wa.Bottom - Height - 36;
                    Activate();
                }));
            });
            menu.Items.Add("-");
            menu.Items.Add("退出喝水小宠", null, delegate
            {
                trayIcon.Visible = false;
                Dispatcher.Invoke(new Action(delegate { Application.Current.Shutdown(); }));
            });
            trayIcon.ContextMenuStrip = menu;

            Application.Current.Exit += delegate
            {
                if (trayIcon != null)
                {
                    trayIcon.Visible = false;
                    trayIcon.Dispose();
                }
            };
        }
    }

    public static class Program
    {
        [DllImport("user32.dll")]
        private static extern bool SetProcessDPIAware();

        [STAThread]
        public static void Main()
        {
            try { SetProcessDPIAware(); } catch { }

            // Gracefully replace any older running instance
            try
            {
                int myId = Process.GetCurrentProcess().Id;
                Process[] existing = Process.GetProcessesByName("WaterPet");
                for (int i = 0; i < existing.Length; i++)
                {
                    if (existing[i].Id != myId)
                    {
                        try { existing[i].Kill(); } catch { }
                    }
                }
            }
            catch { }

            Application app = new Application();
            app.ShutdownMode = ShutdownMode.OnMainWindowClose;
            HydrationController controller = new HydrationController();
            PetFloatingWindow win = new PetFloatingWindow(controller);
            app.MainWindow = win;
            win.Show();
            app.Run();
        }
    }
}
