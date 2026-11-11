using Communication;
using Communication.Base;
using Communication.Configs;
using Communication.PLC;
using DataBase.DAL;
using DataBase.Entity;
using DocumentFormat.OpenXml.Wordprocessing;
using JSH.Device.Caches;
using JSH.Device.Configs.GradingMachineConfig;
using JSH.Device.Controls;
using JSH.Device.Tools.ScannerBase;
using JSH.Device.View.InternalView;
using System;
using System.Collections.Generic;
using System.Collections.ObjectModel;
using System.ComponentModel;
using System.Linq;
using System.Windows.Data;
using Wpf.Ui.Controls;

namespace JSH.Device.ViewModel
{
    /// <summary>
    /// 分档机上位机(骨架)
    /// 设备：分档前(PLC1)+分档后(PLC2)双PLC，共用一个视图
    /// 读码器：分档前3把电芯枪(每把2电芯=6)；分档后6把电芯枪(2组x3把)+12把托盘枪
    /// 交互：DB150(PLC→PC) / DB151(PC→PLC) 请求-响应握手，响应码最后写入
    /// 点位：
    ///   PLC1 读 DB150: DBW0报警 DBW2自动 DBW4心跳 DBW10电芯扫码请求
    ///   PLC1 写 DB151: DBW0软件启动 DBW4心跳 DBW10电芯响应(1OK/2扫码NG/3MES校验NG) DBW12~22通道1-6档位(101-112)
    ///   PLC2 读 DB150: DBW0报警 DBW2自动 DBW4心跳 DBW10/24电芯1/2扫码请求 DBW40/42电芯1/2移位请求
    ///                  DBW50~72托盘1-12扫码请求 DBW80~102托盘1-12出盘请求
    ///                  DBW120~130上爪1-6请求(值701-706=抓取位1第1-6格 707-712=抓取位2第1-6格) DBW160~170下爪1-6请求(值750-774=NG拉带 1001-1199托盘1...3201-3399托盘12)
    ///   PLC2 写 DB151: 与读区同址响应(扫码响应1OK/2扫码NG/3MES校验NG，托盘响应1OK/2扫码NG/3异常排，移位/上爪/下爪1OK/2NG)
    ///                  DBW200起托盘电芯数据块(每托盘200字节, 值=电芯状态)
    /// </summary>
    public class GradingMachineVM : DeviceViewModel<GradingMachineDataAccess, GradingMachineConfig, GradingMachineCache>
    {
        #region PLC点位定义
        // ===== 分档前 PLC1 DB150(读) =====
        private const int PRE_ALARM = 0;
        private const int PRE_AUTO = 2;
        private const int PRE_CELL_SCAN_REQ = 10;
        // ===== 分档前 PLC1 DB151(写) =====
        private const int PRE_SOFT_START = 0;
        private const int PRE_HEART_BEAT = 4;
        private const int PRE_CELL_SCAN_RESP = 10;
        private const int PRE_LEVEL_BASE = 12;      // 通道1-6档位 DBW12~22

        // ===== 分档后 PLC2 DB150(读) =====
        private const int POST_ALARM = 0;
        private const int POST_AUTO = 2;
        private const int POST_CELL1_SCAN_REQ = 10;
        private const int POST_CELL2_SCAN_REQ = 24;
        private const int POST_CELL1_MOVE_REQ = 40;
        private const int POST_CELL2_MOVE_REQ = 42;
        private const int POST_TRAY_SCAN_REQ_BASE = 50;  // 托盘1-12扫码请求 DBW50~72
        private const int POST_TRAY_OUT_REQ_BASE = 80;   // 托盘1-12出盘请求 DBW80~102
        private const int GRIP_ON_REQ_BASE = 120;        // 上爪1-6请求 DBW120~130(值: 0无请求 701-734来料拉带)
        private const int GRIP_OFF_REQ_BASE = 160;       // 下爪1-6请求 DBW160~170(值: 750-774=NG拉带 1001-1199托盘1 ... 3201-3399托盘12)
        // ===== 分档后 PLC2 DB151(写) =====
        private const int POST_SOFT_START = 0;
        private const int POST_HEART_BEAT = 4;
        private const int POST_CELL_SCAN_RESP_BASE = 10; // 组0=10 组1=24
        private const int POST_CELL_LEVEL_BASE0 = 12;    // 组1通道档位 DBW12~22
        private const int POST_CELL_LEVEL_BASE1 = 26;    // 组2通道档位 DBW26~36
        private const int POST_CELL_MOVE_RESP_BASE = 40; // 组0=40 组1=42
        private const int POST_TRAY_SCAN_RESP_BASE = 50;
        private const int POST_TRAY_OUT_RESP_BASE = 80;
        private const int GRIP_ON_RESP_BASE = 120;       // 上爪1-6响应 DBW120~130(1OK/2NG)
        private const int GRIP_OFF_RESP_BASE = 160;      // 下爪1-6响应 DBW160~170(1OK/2NG)
        // 托盘电芯数据块: 托盘1 DBW200起, 每托盘200字节(100字), 值=电芯状态(0无/1OK/2复测1/3复测2/4NG1/5NG2)
        private const int TRAY_BLOCK_BASE = 200;
        private const int TRAY_BLOCK_SIZE = 200;
        // 下爪请求NG拉带值范围
        private const int GRIPOFF_NG_MIN = 750;
        private const int GRIPOFF_NG_MAX = 774;
        #endregion

        #region 界面信号Id定义
        private const int SIG_PRE_ALARM = 1, SIG_PRE_AUTO = 2, SIG_PRE_CELLREQ = 3;
        private const int SIG_POST_ALARM = 4, SIG_POST_AUTO = 5, SIG_POST_CELL1REQ = 6, SIG_POST_CELL2REQ = 7,
                          SIG_POST_MOVE1REQ = 8, SIG_POST_MOVE2REQ = 9;
        private const int SIG_TRAYSCANREQ_BASE = 10; // 10..21
        private const int SIG_TRAYOUTREQ_BASE = 22;  // 22..33
        private const int SIG_GRIPONREQ_BASE = 34;   // 34..39 上爪请求
        private const int SIG_GRIPOFFREQ_BASE = 40;  // 40..45 下爪请求

        private const int SIGW_PRE_SOFTSTART = 1, SIGW_PRE_CELLRESP = 2;
        private const int SIGW_POST_SOFTSTART = 3, SIGW_POST_CELL1RESP = 4, SIGW_POST_CELL2RESP = 5,
                          SIGW_POST_MOVE1RESP = 6, SIGW_POST_MOVE2RESP = 7;
        private const int SIGW_TRAYSCANRESP_BASE = 8;  // 8..19
        private const int SIGW_TRAYOUTRESP_BASE = 20;  // 20..31
        private const int SIGW_GRIPONRESP_BASE = 32;   // 32..37 上爪响应
        private const int SIGW_GRIPOFFRESP_BASE = 38;  // 38..43 下爪响应
        #endregion

        /// <summary>分档前PLC</summary>
        private CommunicationBase commPLC1;
        /// <summary>分档后PLC</summary>
        private CommunicationBase commPLC2;
        /// <summary>分档后PLC的信号监控器(基类MO只绑定分档前PLC)</summary>
        public SignalMonitor MO2 { get; private set; }
        public bool PlcAuto2 { get; set; }
        public bool PlcInAlarm2 { get; set; }

        /// <summary>分档前电芯读码器(3把)</summary>
        private readonly Scanner[] preCellScanners = new Scanner[3];
        /// <summary>分档后电芯读码器(6把，组1=0-2，组2=3-5)</summary>
        private readonly Scanner[] postCellScanners = new Scanner[6];
        /// <summary>分档后托盘读码器(12把)</summary>
        private readonly Scanner[] trayScanners = new Scanner[12];

        private short heartBeat;

        #region PLC信号模拟(分档后自动化测试)
        /// <summary>PLC模拟开关(true=上位机模拟PLC自动跑完整分档后流程)</summary>
        public bool PlcSimEnable { get; set; } = true;
        private int plcSimTrayScanIdx;                  // 阶段A: 托盘扫码索引 0..12(12=全部完成)
        private int plcSimTrayScanSub;                  // 阶段A子步: 0发请求/1等响应/2等清零
        private readonly int[] simGrpStep = new int[2]; // 电芯组g: 0发扫码/1等resp/2等清零/3发移位/4等resp/5等清零
        private readonly bool[] simGripReady = new bool[2]; // 抓位g有料待上爪
        private readonly int[] simGripStage = new int[2];   // 0等料/1上爪中/2下爪中
        private readonly int[] simGripClaw = new int[2];    // 当前夹爪 0~5
        private readonly int[] simGripSub = new int[2];     // 子步: 0发请求/1等resp/2等清零
        private readonly int[] simTrayCellCnt = new int[12];// 各托盘已装电芯数
        private int simOutTray = -1;                    // 出盘中托盘索引(-1=无)
        private int simOutSub;                          // 出盘子步
        #endregion

        public GradingMachineVM() : base()
        {
            Initialzation();
        }

        #region 框架模板方法
        protected override bool SelfCheck()
        {
            // 两台PLC
            if (ConfigData.PLCConfig.Enanble)
                if (!ConnectDevice<SiemensPLC>(ref commPLC1, ConfigData.PLCConfig)) return false;
            if (ConfigData.PLCConfig2.Enanble)
                if (!ConnectDevice<SiemensPLC>(ref commPLC2, ConfigData.PLCConfig2)) return false;
            if (commPLC1 is PLCBase pb1) InitMO(pb1);
            if (commPLC2 is PLCBase pb2) MO2 = CreateSignalMonitor(pb2);

            // 21把读码器(3+6+12)
            if (!ConnectScanners(preCellScanners, ConfigData.GetPreCellScannerConfigs(), "分档前电芯")) return false;
            if (!ConnectScanners(postCellScanners, ConfigData.GetPostCellScannerConfigs(), "分档后电芯")) return false;
            if (!ConnectScanners(trayScanners, ConfigData.GetTrayScannerConfigs(), "分档后托盘")) return false;

            SystemToPC.SetSignalStatus(2, 1);
            SystemToPC.SetSignalStatus(1, ConfigData.OfflineMode ? 1 : 0);
            // 软件启动：两台PLC都写1(上位机持续写1，PLC持续清零——Run()中每周期重写)
            WritePlc1(PRE_SOFT_START, 1);
            WritePlc2(POST_SOFT_START, 1);
            PCtoPLC.SetSignalStatus(SIGW_PRE_SOFTSTART, 1);
            PCtoPLC.SetSignalStatus(SIGW_POST_SOFTSTART, 1);
            ShowMsg("自检成功！");
            return true;
        }

        public override void RunTask()
        {
            base.RunTask();
            RegisterPlc1Listeners();
            RegisterPlc2Listeners();
            MO?.Start();
            MO2?.Start();
        }

        /// <summary>
        /// 主循环(基类800ms轮询)：心跳+软件启动保活
        /// </summary>
        protected override void Run()
        {
            // 心跳 0/1 翻转(需求2Hz，骨架用主循环节拍；如需严格2Hz可单独开定时器)
            heartBeat = (short)(heartBeat == 0 ? 1 : 0);
            WritePlc1(PRE_HEART_BEAT, heartBeat);
            WritePlc2(POST_HEART_BEAT, heartBeat);
            // 软件启动保活：PLC会持续清零，上位机需持续写1
            WritePlc1(PRE_SOFT_START, 1);
            WritePlc2(POST_SOFT_START, 1);
            // 模拟PLC自动跑完整分档后流程(开关true时)
            if (PlcSimEnable) PlcSimulator();
        }

     
        protected override bool Stop()
        {
            MO?.Stop();
            MO?.ClearListeners();
            MO2?.Stop();
            MO2?.ClearListeners();

            WritePlc1(PRE_SOFT_START, 0);
            WritePlc2(POST_SOFT_START, 0);
            commPLC1?.Disconnect();
            commPLC2?.Disconnect();
            foreach (var s in preCellScanners) s?.Disconnection();
            foreach (var s in postCellScanners) s?.Disconnection();
            foreach (var s in trayScanners) s?.Disconnection();

            // 流程步由VM字段托管，程序重启自动归零

            WriteCache();
            SystemToPC.SetAllStatus(0);
            PLCtoPC.SetAllStatus(0);
            PCtoPLC.SetAllStatus(0);
            cahceMsg.Clear();
            ShowError("停止运行！");
            return true;
        }

        protected override DeviceData SelectData()
        {
            var data = new DeviceData { DeviceId = ConfigData.DeviceId };
            data.DtFunc = (s1, s2, s3, s4) =>
            {
                return DA?.GetDTGrading(s1, s2, s3, s4);

            };
            data.Dt = data.DtFunc("", "", "", "");
            return data;
        }
        #endregion

        #region 信号监听注册
        /// <summary>分档前(PLC1)监听：走基类MOAddListener(自带PlcAuto/PlcInAlarm守卫+自动WriteCache)</summary>
        private void RegisterPlc1Listeners()
        {
            if (MO == null) return;
            MO.AddListener(new SignalPoint { DbNumber = 150, ByteOffset = PRE_ALARM, DataType = AddressType.Int16 }, (s, e) =>
            {
                PLCtoPC.SetSignalStatus(SIG_PRE_ALARM, Convert.ToInt16(e.NewValue));
                PlcInAlarm = Convert.ToInt16(e.NewValue) > 0;
            });
            MO.AddListener(new SignalPoint { DbNumber = 150, ByteOffset = PRE_AUTO, DataType = AddressType.Int16 }, (s, e) =>
            {
                PLCtoPC.SetSignalStatus(SIG_PRE_AUTO, Convert.ToInt16(e.NewValue));
                PlcAuto = Convert.ToInt16(e.NewValue) == 1;
            });
            MOAddListener(PRE_CELL_SCAN_REQ, (s, e) =>
            {
                PLCtoPC.SetSignalStatus(SIG_PRE_CELLREQ, Convert.ToInt16(e.NewValue));
                if (Convert.ToInt16(e.NewValue) == 1)
                {
                    PreCellScan();
                    if (preCellScanStep == 1) 
                        e.IsFinished = false; // 扫码中：下轮重触发推进状态机
                }
                else preCellScanStep = 0;
            });
        }

        /// <summary>分档后(PLC2)监听：MO2无基类包装，守卫与WriteCache在MO2AddListener中手写</summary>
        private void RegisterPlc2Listeners()
        {
            if (MO2 == null) return;
            MO2.AddListener(new SignalPoint { DbNumber = 150, ByteOffset = POST_ALARM, DataType = AddressType.Int16 }, (s, e) =>
            {
                PLCtoPC.SetSignalStatus(SIG_POST_ALARM, Convert.ToInt16(e.NewValue));
                PlcInAlarm2 = Convert.ToInt16(e.NewValue) > 0;
            });
            MO2.AddListener(new SignalPoint { DbNumber = 150, ByteOffset = POST_AUTO, DataType = AddressType.Int16 }, (s, e) =>
            {
                PLCtoPC.SetSignalStatus(SIG_POST_AUTO, Convert.ToInt16(e.NewValue));
                PlcAuto2 = Convert.ToInt16(e.NewValue) == 1;
            });
            // 两组电芯扫码请求
            MO2AddListener(POST_CELL1_SCAN_REQ, (s, e) =>
            {
                PLCtoPC.SetSignalStatus(SIG_POST_CELL1REQ, Convert.ToInt16(e.NewValue));
                if (Convert.ToInt16(e.NewValue) == 1)
                {
                    PostCellScan(0);
                    if (postCellScanStep[0] == 1) e.IsFinished = false;
                }
                else postCellScanStep[0] = 0;
            });
            MO2AddListener(POST_CELL2_SCAN_REQ, (s, e) =>
            {
                PLCtoPC.SetSignalStatus(SIG_POST_CELL2REQ, Convert.ToInt16(e.NewValue));
                if (Convert.ToInt16(e.NewValue) == 1)
                {
                    PostCellScan(1);
                    if (postCellScanStep[1] == 1) e.IsFinished = false;
                }
                else postCellScanStep[1] = 0;
            });
            // 两组电芯移位请求
            MO2AddListener(POST_CELL1_MOVE_REQ, (s, e) =>
            {
                PLCtoPC.SetSignalStatus(SIG_POST_MOVE1REQ, Convert.ToInt16(e.NewValue));
                if (Convert.ToInt16(e.NewValue) == 1) CellMove(0);
                else postCellMoveStep[0] = 0;
            });
            MO2AddListener(POST_CELL2_MOVE_REQ, (s, e) =>
            {
                PLCtoPC.SetSignalStatus(SIG_POST_MOVE2REQ, Convert.ToInt16(e.NewValue));
                if (Convert.ToInt16(e.NewValue) == 1) CellMove(1);
                else postCellMoveStep[1] = 0;
            });
            // 12托盘扫码请求 + 12出盘请求
            for (int i = 0; i < 12; i++)
            {
                int idx = i;
                MO2AddListener(POST_TRAY_SCAN_REQ_BASE + idx * 2, (s, e) =>
                {
                    PLCtoPC.SetSignalStatus(SIG_TRAYSCANREQ_BASE + idx, Convert.ToInt16(e.NewValue));
                    if (Convert.ToInt16(e.NewValue) == 1)
                    {
                        TrayScan(idx);
                        if (trayScanStep[idx] == 1) e.IsFinished = false;
                    }
                    else trayScanStep[idx] = 0;
                });
                MO2AddListener(POST_TRAY_OUT_REQ_BASE + idx * 2, (s, e) =>
                {
                    PLCtoPC.SetSignalStatus(SIG_TRAYOUTREQ_BASE + idx, Convert.ToInt16(e.NewValue));
                    if (Convert.ToInt16(e.NewValue) == 1) TrayOut(idx);
                    else trayOutStep[idx] = 0;
                });
            }
            // 上爪请求1-6 / 下爪请求1-6(请求值非0即触发)
            for (int i = 0; i < 6; i++)
            {
                int idx = i;
                MO2AddListener(GRIP_ON_REQ_BASE + idx * 2, (s, e) =>
                {
                    PLCtoPC.SetSignalStatus(SIG_GRIPONREQ_BASE + idx, Convert.ToInt16(e.NewValue));
                    if (Convert.ToInt16(e.NewValue) != 0) GripOn(idx, Convert.ToInt16(e.NewValue));
                    else gripOnStep[idx] = 0;
                });
                MO2AddListener(GRIP_OFF_REQ_BASE + idx * 2, (s, e) =>
                {
                    PLCtoPC.SetSignalStatus(SIG_GRIPOFFREQ_BASE + idx, Convert.ToInt16(e.NewValue));
                    if (Convert.ToInt16(e.NewValue) != 0) GripOff(idx, Convert.ToInt16(e.NewValue));
                    else gripOffStep[idx] = 0;
                });
            }
        }

        /// <summary>
        /// 第二台PLC的监听包装：复制基类MOAddListener的守卫逻辑(自动模式且无报警才执行，异常置IsFinished=false重试)
        /// </summary>
        private void MO2AddListener(int byteOffset, Action<object, SignalChangedEventArgs> handler)
        {
            MO2.AddListener(new SignalPoint { DbNumber = 150, ByteOffset = byteOffset, DataType = AddressType.Int16 }, (s, e) =>
            {
                if (PlcAuto2 && !PlcInAlarm2)
                {
                    try { handler(s, e); }
                    catch (Exception) { e.IsFinished = false; throw; }
                    finally { WriteCache(); }
                }
                else { e.IsFinished = false; }
            });
        }
        #endregion

        #region 流程步状态字段（从 GradingMachineCache 迁移）
        // ===== 分档前 =====
        /// <summary>分档前电芯扫码步次(单次请求，一组6个电芯)</summary>
        int preCellScanStep = 0;

        // ===== 分档后 =====
        /// <summary>分档后电芯扫码步次[组0=电芯1, 组1=电芯2]</summary>
        int[] postCellScanStep = new int[2];
        /// <summary>分档后电芯移位步次[组0/组1]</summary>
        int[] postCellMoveStep = new int[2];
        /// <summary>托盘扫码步次[12]</summary>
        int[] trayScanStep = new int[12];
        /// <summary>托盘出盘步次[12]</summary>
        int[] trayOutStep = new int[12];
        /// <summary>上爪步次[6]</summary>
        int[] gripOnStep = new int[6];
        /// <summary>下爪步次[6]</summary>
        int[] gripOffStep = new int[6];
        #endregion

        #region 托盘电芯数据（12 个独立集合，不保存到 json，放在 VM 里）
        // 内部统一用数组 trayCells[i] 访问（i=0~11），对应托盘 1~12
        private readonly ObservableCollection<wcs_gradestacking_test>[] trayCells = new ObservableCollection<wcs_gradestacking_test>[12];
        // XAML 绑定用公开属性（照搬 SortingMachine 的 Tray1BatteryCodes 模式）
        public ObservableCollection<wcs_gradestacking_test> Tray1BatteryCodes => trayCells[0];
        public ObservableCollection<wcs_gradestacking_test> Tray2BatteryCodes => trayCells[1];
        public ObservableCollection<wcs_gradestacking_test> Tray3BatteryCodes => trayCells[2];
        public ObservableCollection<wcs_gradestacking_test> Tray4BatteryCodes => trayCells[3];
        public ObservableCollection<wcs_gradestacking_test> Tray5BatteryCodes => trayCells[4];
        public ObservableCollection<wcs_gradestacking_test> Tray6BatteryCodes => trayCells[5];
        public ObservableCollection<wcs_gradestacking_test> Tray7BatteryCodes => trayCells[6];
        public ObservableCollection<wcs_gradestacking_test> Tray8BatteryCodes => trayCells[7];
        public ObservableCollection<wcs_gradestacking_test> Tray9BatteryCodes => trayCells[8];
        public ObservableCollection<wcs_gradestacking_test> Tray10BatteryCodes => trayCells[9];
        public ObservableCollection<wcs_gradestacking_test> Tray11BatteryCodes => trayCells[10];
        public ObservableCollection<wcs_gradestacking_test> Tray12BatteryCodes => trayCells[11];
        #endregion

        /// <summary>把动作切到 UI 线程执行（后台线程修改 ObservableCollection 必须走这里）</summary>
        private static void UIThread(Action act)
        {
            if (System.Windows.Application.Current?.Dispatcher?.CheckAccess() == false)
                System.Windows.Application.Current.Dispatcher.Invoke(act);
            else
                act();
        }

        #region 分档前业务：电芯扫码(1请求→3把枪→6电芯)

        /// <summary>
        /// 分档前电芯扫码状态机：0启动扫码 1等待收齐 2MES校验+写档位/响应 9已响应(NG)
        /// </summary>
        private void PreCellScan()
        {
            if (preCellScanStep == 0)
            {
                if (ConfigData.OfflineMode  && !ConfigData.EnableScan)
                {
                    var codes = Enumerable.Range(1, 6).Select(i => $"PRE{DateTime.Now:HHmmss}{i}").ToArray();
                  //  codes[0] = "NG";
                    UpdateCells(CacheData.PreCells, codes);
                    preCellScanStep = 2;
                    ShowMsg($"分档前本地模式生成6个电芯条码");
                }
                else
                {
                    preCellScanStep = 1;
                    StartScanners(preCellScanners, "分档前电芯");
                }
            }
            if (preCellScanStep == 1)
            {
                if (!preCellScanners.Where(s => s != null).All(s => s.ReadEnd))
                    return; // 未收齐，等下次重触发
                var codes = CollectCellCodes(preCellScanners, ConfigData.GetPreCellScannerReverse());
                ShowMsg($"分档前扫码组获取条码：{string.Join(",", codes)}");

                UpdateCells(CacheData.PreCells, codes); // 成功/失败都显示(失败占位ScanNG,Result=3)
                if (codes.Any(c => !IsValidCode(c)))
                {
                    ShowError("分档前电芯扫码NG发送PLC");
                    WritePlc1(PRE_CELL_SCAN_RESP, 2); // 2=扫码NG
                    PCtoPLC.SetSignalStatus(SIGW_PRE_CELLRESP, 2);
                    preCellScanStep = 9;
                    return;
                }
                preCellScanStep = 2;
            }
            if (preCellScanStep == 2)
            {
                var codes = CacheData.PreCells.Select(c => c.BatteryCode).ToArray();
                // TODO: MES校验电芯条码(不通过写响应3)
                if (!MesCheckCells(codes, out string ngMsg))
                {
                    ShowError($"分档前MES校验NG:{ngMsg},发送PLC");
                    WritePlc1(PRE_CELL_SCAN_RESP, 3);
                    PCtoPLC.SetSignalStatus(SIGW_PRE_CELLRESP, 3);
                    preCellScanStep = 9;
                    return;
                }

                string str = "";
                // 先写6通道档位(101-112档)，再写响应=握手提交
                for (int ch = 0; ch < 6; ch++)
                {
                    short level = QueryGradingLevel(codes[ch]); // TODO: MES查询档位
                    str += $"[{level}],";
                    WritePlc1(PRE_LEVEL_BASE + ch * 2, level);
                    // Result存档位值(发给PLC的档位信息)，无效码保持3
                    if (IsValidCode(codes[ch])) SetCell(CacheData.PreCells, ch, codes[ch], level.ToString());
                }

                ShowMsg($"分档前电芯扫码响应OK，档位已下发:{str}");
                preCellScanStep = 9;
                WritePlc1(PRE_CELL_SCAN_RESP, 1);
                PCtoPLC.SetSignalStatus(SIGW_PRE_CELLRESP, 1);
            }
        }
        #endregion

        #region 分档后业务：电芯扫码/移位、托盘扫码/出盘
        /// <summary>
        /// 分档后电芯扫码状态机(group: 0=电芯1组/枪0-2, 1=电芯2组/枪3-5)
        /// </summary>
        private void PostCellScan(int group)
        {
            string name = group == 0 ? "分档后电芯1" : "分档后电芯2";
            var guns = postCellScanners.Skip(group * 3).Take(3).ToArray();
            var cells = group == 0 ? CacheData.PostCells1 : CacheData.PostCells2;
            int respAddr = POST_CELL_SCAN_RESP_BASE + group * 14;      // 组0=10 组1=24
            int levelBase = group == 0 ? POST_CELL_LEVEL_BASE0 : POST_CELL_LEVEL_BASE1;
            int sigResp = group == 0 ? SIGW_POST_CELL1RESP : SIGW_POST_CELL2RESP;

            if (postCellScanStep[group] == 0)
            {
                if (ConfigData.OfflineMode && !ConfigData.EnableScan)
                {
                    var codes = Enumerable.Range(1, 6).Select(i => $"POST{group + 1}_{DateTime.Now:HHmmss}{i}").ToArray();
                    UpdateCells(cells, codes);
                    postCellScanStep[group] = 2;
                    ShowMsg($"{name}本地模式生成6个电芯条码【{string.Join(",", codes)}】");
                }
                else
                {
                    postCellScanStep[group] = 1;
                    StartScanners(guns, name);
                }
            }
            if (postCellScanStep[group] == 1)
            {
                if (!guns.Where(s => s != null).All(s => s.ReadEnd)) return;
                var codes = CollectCellCodes(guns, ConfigData.GetPostCellScannerReverse().Skip(group * 3).Take(3).ToArray());
                ShowMsg($"{name}获取条码：{string.Join(",", codes)}");

                UpdateCells(cells, codes); // 成功/失败都显示(失败占位ScanNG,Result=3)
                if (codes.Any(c => !IsValidCode(c)))
                {
                    ShowError($"{name}扫码NG");
                    WritePlc2(respAddr, 2);
                    PCtoPLC.SetSignalStatus(sigResp, 2);
                    postCellScanStep[group] = 9;
                    return;
                }
                postCellScanStep[group] = 2;
            }
            if (postCellScanStep[group] == 2)
            {
                var codes = cells.Select(c => c.BatteryCode).ToArray();
                // TODO: MES校验
                if (!MesCheckCells(codes, out string ngMsg))
                {
                    ShowError($"{name}MES校验NG:{ngMsg}");
                    WritePlc2(respAddr, 3);
                    PCtoPLC.SetSignalStatus(sigResp, 3);
                    postCellScanStep[group] = 9;
                    return;
                }

                string str = "";
                for (int ch = 0; ch < 6; ch++)
                {
                    short level = QueryGradingLevel(codes[ch]); // TODO: MES查询档位
                    str += $"[{level}],";   // str += $"[{codes[ch]}:{level}],";
                    WritePlc2(levelBase + ch * 2, level);
                    // Result存档位值(发给PLC的档位信息)，无效码保持3
                    if (IsValidCode(codes[ch])) SetCell(cells, ch, codes[ch], level.ToString());
                }
                WritePlc2(respAddr, 1);
                PCtoPLC.SetSignalStatus(sigResp, 1);
                ShowMsg($"{name}扫码响应OK，档位已下发:{str}");
                postCellScanStep[group] = 9;
            }
        }

        /// <summary>
        /// 电芯移位(group: 0/1)——TODO按实际工艺补充数据处理
        /// </summary>
        private void CellMove(int group)
        {
            string name = group == 0 ? "电芯1移位" : "电芯2移位";
            int sigResp = group == 0 ? SIGW_POST_MOVE1RESP : SIGW_POST_MOVE2RESP;
            if (postCellMoveStep[group] == 0)
            {
                try
                {
                    // 移位: 扫码位条码整组转移到抓取位
                    TransferCells(group == 0 ? CacheData.PostCells1 : CacheData.PostCells2,
                                  group == 0 ? CacheData.GrabCells1 : CacheData.GrabCells2);

                    ShowMsg($"{name}响应OK(扫码位->抓取位{group + 1})");
                    WritePlc2(POST_CELL_MOVE_RESP_BASE + group * 2, 1);
                    PCtoPLC.SetSignalStatus(sigResp, 1);
                }
                catch (Exception ex)
                {
                    ShowError($"{name}处理失败:{ex.Message}，下次触发重试");
                    return; // 步次不进，重试
                }
                postCellMoveStep[group] = 1;
            }
        }

        /// <summary>
        /// <summary>托盘扫码成功：清除 DB + 内存中该托盘的旧电芯数据（刷新托盘）</summary>
        private void RefreshTrayCellsFromDB(int i)
        {
            int trayCellCount = ConfigData?.TrayCellCount ?? 12;
            try
            {
                var freshRows = DA?.ClearOneGradestackingTest(i, trayCellCount);
                if (freshRows != null && i < 12)
                {
                    UIThread(() =>
                    {
                        trayCells[i].Clear();
                        foreach (var row in freshRows)
                            trayCells[i].Add(row);
                    });
                }
            }
            catch (Exception ex)
            {
                ShowError($"托盘{i + 1}清除旧数据失败: {ex.Message}");
            }
        }

        /// <summary>托盘扫码状态机(i: 0-11)：0启动 1等待 收齐后写响应(1OK/2扫码NG/3异常排)
        /// </summary>
        private void TrayScan(int i)
        {
            string name = $"托盘{i + 1}扫码";
            if (trayScanStep[i] == 0)
            {
                if (ConfigData.OfflineMode && !ConfigData.EnableScan)
                {
                    var code = $"TRAY{i + 1}_{DateTime.Now:HHmmss}";
                    SetTrayCode(i, code, 1);
                    RefreshTrayCellsFromDB(i);
                    ShowMsg($"{name}本地模式获取条码[{code}]");
                    WritePlc2(POST_TRAY_SCAN_RESP_BASE + i * 2, 1);
                    PCtoPLC.SetSignalStatus(SIGW_TRAYSCANRESP_BASE + i, 1);
                    trayScanStep[i] = 2;
                    return;
                }
                if (trayScanners[i] != null)
                {
                    trayScanStep[i] = 1;
                    StartScanners(new[] { trayScanners[i] }, name);
                }
                else
                {
                    ShowError($"{name}读码器未连接");
                    WritePlc2(POST_TRAY_SCAN_RESP_BASE + i * 2, 2);
                    PCtoPLC.SetSignalStatus(SIGW_TRAYSCANRESP_BASE + i, 2);
                    trayScanStep[i] = 9;
                }
            }
            if (trayScanStep[i] == 1)
            {
                var sc = trayScanners[i];
                if (sc == null || !sc.ReadEnd) return;
                var code = sc.Barcode ?? "";
                if (IsValidCode(code))
                {
                    SetTrayCode(i, code, 1);
                    RefreshTrayCellsFromDB(i);
                    ShowMsg($"{name}获取条码成功[{code}]");
                    WritePlc2(POST_TRAY_SCAN_RESP_BASE + i * 2, 1);
                    PCtoPLC.SetSignalStatus(SIGW_TRAYSCANRESP_BASE + i, 1);
                }
                else
                {
                    ShowError($"{name}获取条码失败[{code}]");
                    SetTrayCode(i, code, 4);
                    WritePlc2(POST_TRAY_SCAN_RESP_BASE + i * 2, 2);
                    PCtoPLC.SetSignalStatus(SIGW_TRAYSCANRESP_BASE + i, 2);
                }
                trayScanStep[i] = 2;
            }
        }

        /// <summary>
        /// 托盘出盘(i: 0-11)：校验条码→出盘数据处理→响应(1OK/2扫码NG/3异常排)
        /// </summary>
        private void TrayOut(int i)
        {
            string name = $"托盘{i + 1}出盘";
            if (trayOutStep[i] == 0)
            {
                string code = CacheData.TrayBatteryCodes[i] ?? "";
                if (string.IsNullOrWhiteSpace(code))
                {
                    ShowError($"{name}:当前托盘条码为空，异常排出！");
                    WritePlc2(POST_TRAY_OUT_RESP_BASE + i * 2, 3);
                    PCtoPLC.SetSignalStatus(SIGW_TRAYOUTRESP_BASE + i, 3);
                    trayOutStep[i] = 1;
                    return;
                }
                try
                {
                    int trayCellCount = ConfigData?.TrayCellCount ?? 12;
                    // 1. 把 test 表里有数据的记录搬到 h 历史表
                    int moved = DA?.MoveTrayTestToHistory(i, trayCellCount) ?? 0;
                    // 2. 清空 test 表对应托盘的所有记录
                    var freshRows = DA?.ClearOneGradestackingTest(i, trayCellCount);
                    // 3. 刷新内存 trayCells[i] 内层集合
                    if (freshRows != null && i < 12)
                    {
                        UIThread(() =>
                        {
                            trayCells[i].Clear();
                            foreach (var row in freshRows)
                                trayCells[i].Add(row);
                        });
                    }
                    WritePlc2(POST_TRAY_OUT_RESP_BASE + i * 2, 1);
                    PCtoPLC.SetSignalStatus(SIGW_TRAYOUTRESP_BASE + i, 1);
                    ShowMsg($"{name}响应OK[{code}]，归档 {moved} 条");
                    SetTrayCode(i, "", 0);
                }
                catch (Exception ex)
                {
                    ShowError($"{name}出盘数据处理失败:{ex.Message}，下次触发重试");
                    return;
                }
                trayOutStep[i] = 1;
            }
        }

        /// <summary>
        /// 上爪(i: 0-5)：抓取位电芯转移到机器人夹爪
        /// reqValue: 701-706=抓取位1第1-6格, 707-712=抓取位2第1-6格
        /// 响应(DB151 DBW120+2i): 1OK 2NG
        /// </summary>
        private void GripOn(int i, int reqValue)
        {
            string name = $"上爪{i + 1}";
            if (gripOnStep[i] != 0) return;
            try
            {
                // 解码来源: 701-706=抓取位1, 707-712=抓取位2
                int grabNo = reqValue >= 701 && reqValue <= 706 ? 1
                           : reqValue >= 707 && reqValue <= 712 ? 2 : 0;
                if (grabNo == 0)
                {
                    WritePlc2(GRIP_ON_RESP_BASE + i * 2, 2);
                    PCtoPLC.SetSignalStatus(SIGW_GRIPONRESP_BASE + i, 2);
                    ShowError($"{name}响应NG:请求值{reqValue}非法(701-706=抓取位1 707-712=抓取位2)");
                    gripOnStep[i] = 1;
                    return;
                }
                var grab = grabNo == 1 ? CacheData.GrabCells1 : CacheData.GrabCells2;
                int cellIdx = grabNo == 1 ? reqValue - 701 : reqValue - 707; // 0-5
                if (grab.Count > cellIdx && !string.IsNullOrEmpty(grab[cellIdx].BatteryCode))
                {
                    string code = grab[cellIdx].BatteryCode;
                    string state = grab[cellIdx].Result;
                    SetCell(CacheData.ClawCells, cellIdx, code, state);
                    SetCell(grab, cellIdx, "", "0");
                    WritePlc2(GRIP_ON_RESP_BASE + i * 2, 1);
                    PCtoPLC.SetSignalStatus(SIGW_GRIPONRESP_BASE + i, 1);
                    ShowMsg($"{name}响应OK[{code}](抓取位{grabNo}第{cellIdx + 1}格)");
                }
                else
                {
                    WritePlc2(GRIP_ON_RESP_BASE + i * 2, 2);
                    PCtoPLC.SetSignalStatus(SIGW_GRIPONRESP_BASE + i, 2);
                    ShowError($"{name}响应NG:抓取位{grabNo}第{cellIdx + 1}格无电芯");
                }
            }
            catch (Exception ex)
            {
                ShowError($"{name}处理失败:{ex.Message}，下次触发重试");
                return; // 步次不进，重试
            }
            gripOnStep[i] = 1;
        }

        /// <summary>
        /// 下爪(i: 0-5)：夹爪第i+1格电芯转移到托盘(或NG拉带排出)
        /// reqValue: 750-774=NG拉带; 1001-1199托盘1 / 1201-1399托盘2 ... 3201-3399托盘12(低3位=格位号1-199)
        /// 响应(DB151 DBW160+2i): 1OK 2NG，同时写托盘电芯数据块(DBW200+托盘号*200+格位*2)
        /// </summary>
        private void GripOff(int i, int reqValue)
        {
            string name = $"下爪{i + 1}";
            if (gripOffStep[i] != 0) return;
            try
            {
                string code = CacheData.ClawCells.Count > i ? CacheData.ClawCells[i].BatteryCode : "";
                string cellState = CacheData.ClawCells.Count > i ? CacheData.ClawCells[i].Result : "0";
                if (string.IsNullOrEmpty(code))
                {
                    WritePlc2(GRIP_OFF_RESP_BASE + i * 2, 2);
                    PCtoPLC.SetSignalStatus(SIGW_GRIPOFFRESP_BASE + i, 2);
                    ShowError($"{name}响应NG:夹爪第{i + 1}格无电芯");
                    gripOffStep[i] = 1;
                    return;
                }
                // NG拉带: 排出,不写托盘
                if (reqValue >= GRIPOFF_NG_MIN && reqValue <= GRIPOFF_NG_MAX)
                {
                    SetCell(CacheData.ClawCells, i, "", "0");
                    WritePlc2(GRIP_OFF_RESP_BASE + i * 2, 1);
                    PCtoPLC.SetSignalStatus(SIGW_GRIPOFFRESP_BASE + i, 1);
                    ShowMsg($"{name}排NG拉带[{code}]");
                    gripOffStep[i] = 1;
                    return;
                }
                int trayIdx = (reqValue - 1001) / 200;   // 0..11
                int pos = (reqValue - 1001) % 200;       // 0起格位
                if (reqValue < 1001 || trayIdx > 11)
                {
                    WritePlc2(GRIP_OFF_RESP_BASE + i * 2, 2);
                    PCtoPLC.SetSignalStatus(SIGW_GRIPOFFRESP_BASE + i, 2);
                    ShowError($"{name}响应NG:目标值{reqValue}非法");
                    gripOffStep[i] = 1;
                    return;
                }
                int target; // 0-based 目标格位
                // 优先用 PLC 指定的 pos 位置（pos 对应 trayCells[trayIdx] 中 ChannelNo=pos+1）
                var posCell = trayIdx < 12 ? trayCells[trayIdx].FirstOrDefault(x => x.ChannelNo == pos + 1) : null;
                if (posCell != null && string.IsNullOrEmpty(posCell.BatteryCode))
                    target = pos; // pos 位置正好为空
                else
                    target = FirstEmptyCell(trayIdx); // 否则找第一个空槽
                if (target < 0)
                {
                    WritePlc2(GRIP_OFF_RESP_BASE + i * 2, 2);
                    PCtoPLC.SetSignalStatus(SIGW_GRIPOFFRESP_BASE + i, 2);
                    ShowError($"{name}响应NG:托盘{trayIdx + 1}已满");
                    gripOffStep[i] = 1;
                    return;
                }
                var cell = SetTrayCell(trayIdx, target + 1, code, cellState);
                // 下爪成功 → 同步写 DB
                if (cell != null) DA?.UpdateGradestackingTest(cell);
                SetCell(CacheData.ClawCells, i, "", "0");
                // 写托盘电芯数据块, 通知PLC该托盘该格位的电芯状态
                WritePlc2(TRAY_BLOCK_BASE + trayIdx * TRAY_BLOCK_SIZE + target * 2, Convert.ToInt32(cellState));
                WritePlc2(GRIP_OFF_RESP_BASE + i * 2, 1);
                PCtoPLC.SetSignalStatus(SIGW_GRIPOFFRESP_BASE + i, 1);
                ShowMsg($"{name}响应OK[{code}]->托盘{trayIdx + 1}第{target + 1}格");
            }
            catch (Exception ex)
            {
                ShowError($"{name}处理失败:{ex.Message}，下次触发重试");
                return;
            }
            gripOffStep[i] = 1;
        }

        /// <summary>设置集合中某格电芯(UI线程) - CellDataModel版</summary>
        private void SetCell(ObservableCollection<CellDataModel> cells, int index, string code, string state)
        {
            System.Windows.Application.Current?.Dispatcher.Invoke(new Action(() =>
            {
                if (cells.Count > index)
                {
                    cells[index].BatteryCode = code;
                    cells[index].Result = state;
                }
            }));
            WriteCache();
        }

        /// <summary>设置集合中某格电芯(UI线程) - wcs_gradestacking_test版(托盘电芯数据)</summary>
        private void SetCell(ObservableCollection<wcs_gradestacking_test> cells, int index, string code, string state)
        {
            System.Windows.Application.Current?.Dispatcher.Invoke(new Action(() =>
            {
                if (cells.Count > index)
                {
                    cells[index].BatteryCode = code;
                    cells[index].Result = state;
                    cells[index].TestTime = DateTime.Now;
                }
            }));
            WriteCache();
        }

        /// <summary>整组转移: source内容搬到dest并清空source(移位用)</summary>
        private void TransferCells(ObservableCollection<CellDataModel> source, ObservableCollection<CellDataModel> dest)
        {
            System.Windows.Application.Current?.Dispatcher.Invoke(new Action(() =>
            {
                int count = Math.Min(source.Count, dest.Count);
                for (int k = 0; k < count; k++)
                {
                    dest[k].BatteryCode = source[k].BatteryCode;
                    dest[k].Result = source[k].Result;
                    source[k].BatteryCode = "";
                    source[k].Result = "0";
                }
            }));
            WriteCache();
        }

        /// <summary>托盘第一个空格位索引(0-based), 满返回-1（已改到上面扁平版）</summary>
        #endregion

        #region 读码器工具方法
        private bool ConnectScanners(Scanner[] scanners, TCPClientConfig[] configs, string groupName)
        {
            for (int i = 0; i < scanners.Length && i < configs.Length; i++)
            {
                var cfg = configs[i];
                if (cfg == null) continue;
                if (!cfg.Enanble)
                {
                    scanners[i] = new Scanner(cfg); // 未启用也实例化(只不连接)，保证数组元素不为null
                    continue;
                }
                if (string.IsNullOrEmpty(cfg.IP))
                {
                    ShowError($"{groupName}读码器{i + 1}未设置IP");
                    continue;
                }
                if (!ConnectScan(ref scanners[i], cfg))
                {
                    ShowError($"{groupName}读码器{i + 1}连接失败");
                    return false;
                }
            }
            return true;
        }

        private bool ConnectScan(ref Scanner scanner, TCPClientConfig tcpConfig)
        {
            scanner = new Scanner(tcpConfig);
            if (!scanner.Connection(out string msg))
            {
                ShowMsg($"{tcpConfig}{msg} ");
                return false;
            }
            ShowMsg($"{tcpConfig}{msg} ");
            return true;
        }

        /// <summary>触发一组读码器(已连接的Init复位+Run开始异步读取，读完后ReadEnd=true)</summary>
        private void StartScanners(Scanner[] scanners, string name)
        {
            int cnt = 0;
            foreach (var sc in scanners)
            {
                if (sc == null) continue;
                if (!sc.Connection(out string msg)) { ShowMsg(msg); continue; } // 未启用/掉线的跳过
                sc.Init();
                sc.Run();
                cnt++;
            }
            ShowMsg($"{name}读码器开始扫码({cnt}把)");
        }

        /// <summary>
        /// 收齐3把电芯枪结果并解析为6个电芯条码(每把枪读2个,reverses[i]=true时该枪两个条码交换顺序)
        /// 失败的位置占位"ScanNG"(掉线/未读到/条码非法)，成功与失败都返回用于界面显示
        /// </summary>
        private string[] CollectCellCodes(Scanner[] scanners, bool[] reverses)
        {
            var codes = new List<string>();
            for (int i = 0; i < scanners.Length; i++)
            {
                var raw = scanners[i]?.Barcode ?? "";
                var pair = IsValidCode(raw) ? ParseTwoCodes(raw) : new[] { "ScanNG", "ScanNG" };
                if (!IsValidCode(pair[0])) pair[0] = "ScanNG"; // 单边非法也占位
                if (!IsValidCode(pair[1])) pair[1] = "ScanNG";
                bool reverse = reverses != null && i < reverses.Length && reverses[i];
                codes.Add(reverse ? pair[1] : pair[0]);
                codes.Add(reverse ? pair[0] : pair[1]);
            }
            return codes.ToArray();
        }

        /// <summary>
        /// 解析一把枪读到的两个电芯条码
        /// TODO: 按实际读码器协议调整拆分规则(分隔符/定长/帧格式)
        /// </summary>
        private static string[] ParseTwoCodes(string raw)
        {
            if (string.IsNullOrWhiteSpace(raw)) return new[] { "", "" };
            var parts = raw.Split(new[] { ',', ';', '|', ' ' }, StringSplitOptions.RemoveEmptyEntries);
            if (parts.Length >= 2) return new[] { parts[0], parts[1] };
            return new[] { raw, "" };
        }

        private static bool IsValidCode(string code)
        {
            if (string.IsNullOrWhiteSpace(code)) return false;
            var upper = code.ToUpper();
            return !upper.Contains("NOREAD") && !upper.Contains("NG") && !upper.Contains("ERROR");
        }
        #endregion

        #region MES/档位(占位，接MES后实现)
        /// <summary>
        /// TODO: MES校验电芯条码合法性(离线模式默认通过)
        /// </summary>
        private bool MesCheckCells(string[] codes, out string ngMsg)
        {
            ngMsg = "";
            if (ConfigData.OfflineMode) return true;
            // TODO: 调用MES接口校验
            return true;
        }

        /// <summary>
        /// TODO: 按电芯条码查询分档档位(101-112 → 1-12档)，离线模式返回101
        /// </summary>
        private short QueryGradingLevel(string cellCode)
        {
            short level = 0;

            // TODO: 调用MES接口查询档位
            if (ConfigData.OfflineMode)
            {
                var random = new Random();
                level = (short)random.Next(101, 113);
            }
            else
            {

            }
            return level;
        }
        #endregion

        #region PLC读写/界面更新工具
        private void WritePlc1(int byteOffset, int value)
        {
            var r = commPLC1?.Write(new WriteFormat { Address = $"DB151.{byteOffset}", Value = value });
            if (r != null && !r.IsSuccess) ShowError($"分档前PLC写入DB151.{byteOffset}失败:{r.Message}");
        }

        private void WritePlc2(int byteOffset, int value)
        {
            var r = commPLC2?.Write(new WriteFormat { Address = $"DB151.{byteOffset}", Value = value });
            if (r != null && !r.IsSuccess) ShowError($"分档后PLC写入DB151.{byteOffset}失败:{r.Message}");
        }

        /// <summary>更新6个电芯条码到界面集合(切UI线程)，条码有效Result=1/无效(含ScanNG)Result=3</summary>
        private void UpdateCells(ObservableCollection<CellDataModel> cells, string[] codes)
        {
            System.Windows.Application.Current?.Dispatcher.Invoke(new Action(() =>
            {
                for (int i = 0; i < codes.Length && i < cells.Count; i++)
                {
                    cells[i].BatteryCode = codes[i];
                    cells[i].Result = IsValidCode(codes[i]) ? "1" : "3";
                }
            }));
            WriteCache();
        }

        /// <summary>设置托盘条码（更新 TrayBatteryCodes + trayCells[i] 所有记录的 TrayCode）</summary>
        private void SetTrayCode(int i, string code, int state)
        {
            System.Windows.Application.Current?.Dispatcher.Invoke(new Action(() =>
            {
                CacheData.TrayBatteryCodes[i] = code;
                if (i < 12)
                    foreach (var cell in trayCells[i])
                        cell.TrayCode = code;
            }));
            WriteCache();
        }

        /// <summary>清空指定托盘的电芯数据(出盘后调用)</summary>
        private void ResetTrayCells(int i)
        {
            System.Windows.Application.Current?.Dispatcher.Invoke(new Action(() =>
            {
                if (i < 12)
                    foreach (var cell in trayCells[i])
                    {
                        cell.BatteryCode = "";
                        cell.Result = "0";
                        cell.TestTime = DateTime.Now;
                    }
            }));
            WriteCache();
        }

        /// <summary>写入托盘中某个电芯(wcs_gradestacking_test版，channelNo=1-based)，返回被修改的cell（可能为null）</summary>
        private wcs_gradestacking_test SetTrayCell(int trayIndex, int channelNo, string code, string state)
        {
            wcs_gradestacking_test target = null;
            System.Windows.Application.Current?.Dispatcher.Invoke(new Action(() =>
            {
                target = trayIndex < 12 ? trayCells[trayIndex].FirstOrDefault(x => x.ChannelNo == channelNo) : null;
                if (target != null)
                {
                    target.BatteryCode = code;
                    target.Result = state;
                    target.TestTime = DateTime.Now;
                }
            }));
            WriteCache();
            return target;
        }

        /// <summary>托盘第一个空格位索引(0-based), 满返回-1</summary>
        private int FirstEmptyCell(int trayIdx)
        {
            if (trayIdx >= 12) return -1;
            var sortedCells = trayCells[trayIdx].OrderBy(x => x.ChannelNo).ToList();
            foreach (var cell in sortedCells)
                if (string.IsNullOrEmpty(cell.BatteryCode)) return cell.ChannelNo - 1; // ChannelNo 1-based → 0-based index
            return -1;
        }
        #endregion

        #region 初始化
        /// <summary>
        /// 初始化信号点集合与缓存显示集合
        /// </summary>
        private void Initialzation()
        {
            // PLC→PC信号点
            var plcToPc = new ObservableCollection<SignalItem>
            {
                new SignalItem { Id = SIG_PRE_ALARM,   Title = "分档前报警",     Symbol = SymbolRegular.Warning12,        Status = 0, SignalType = 2 },
                new SignalItem { Id = SIG_PRE_AUTO,    Title = "分档前自动",     Symbol = SymbolRegular.Connected16,      Status = 0, SignalType = 2 },
                new SignalItem { Id = SIG_PRE_CELLREQ, Title = "分档前电芯扫码", Symbol = SymbolRegular.BarcodeScanner24, Status = 0, SignalType = 2 },
                new SignalItem { Id = SIG_POST_ALARM,   Title = "分档后报警",      Symbol = SymbolRegular.Warning12,        Status = 0, SignalType = 2 },
                new SignalItem { Id = SIG_POST_AUTO,    Title = "分档后自动",      Symbol = SymbolRegular.Connected16,      Status = 0, SignalType = 2 },
                new SignalItem { Id = SIG_POST_CELL1REQ, Title = "电芯1扫码请求",  Symbol = SymbolRegular.BarcodeScanner24, Status = 0, SignalType = 2 },
                new SignalItem { Id = SIG_POST_CELL2REQ, Title = "电芯2扫码请求",  Symbol = SymbolRegular.BarcodeScanner24, Status = 0, SignalType = 2 },
                new SignalItem { Id = SIG_POST_MOVE1REQ, Title = "电芯1移位请求",  Symbol = SymbolRegular.ArrowRight24,     Status = 0, SignalType = 2 },
                new SignalItem { Id = SIG_POST_MOVE2REQ, Title = "电芯2移位请求",  Symbol = SymbolRegular.ArrowRight24,     Status = 0, SignalType = 2 },
            };
            for (int i = 0; i < 12; i++)
                plcToPc.Add(new SignalItem { Id = SIG_TRAYSCANREQ_BASE + i, Title = $"托盘{i + 1}扫码请求", Symbol = SymbolRegular.BarcodeScanner24, Status = 0, SignalType = 2 });
            for (int i = 0; i < 12; i++)
                plcToPc.Add(new SignalItem { Id = SIG_TRAYOUTREQ_BASE + i, Title = $"托盘{i + 1}出盘请求", Symbol = SymbolRegular.CheckmarkCircle16, Status = 0, SignalType = 2 });
            for (int i = 0; i < 6; i++)
                plcToPc.Add(new SignalItem { Id = SIG_GRIPONREQ_BASE + i, Title = $"上爪请求{i + 1}", Symbol = SymbolRegular.ArrowUp24, Status = 0, SignalType = 2 });
            for (int i = 0; i < 6; i++)
                plcToPc.Add(new SignalItem { Id = SIG_GRIPOFFREQ_BASE + i, Title = $"下爪请求{i + 1}", Symbol = SymbolRegular.ArrowDown24, Status = 0, SignalType = 2 });
            PLCtoPC = plcToPc;

            // PC→PLC信号点
            var pcToPlc = new ObservableCollection<SignalItem>
            {
                new SignalItem { Id = SIGW_PRE_SOFTSTART,  Title = "分档前软件启动", Symbol = SymbolRegular.PlayCircle24,    Status = 0, SignalType = 1 },
                new SignalItem { Id = SIGW_PRE_CELLRESP,   Title = "分档前扫码响应", Symbol = SymbolRegular.BarcodeScanner24, Status = 0, SignalType = 1 },
                new SignalItem { Id = SIGW_POST_SOFTSTART, Title = "分档后软件启动", Symbol = SymbolRegular.PlayCircle24,     Status = 0, SignalType = 1 },
                new SignalItem { Id = SIGW_POST_CELL1RESP, Title = "电芯1扫码响应",  Symbol = SymbolRegular.BarcodeScanner24, Status = 0, SignalType = 1 },
                new SignalItem { Id = SIGW_POST_CELL2RESP, Title = "电芯2扫码响应",  Symbol = SymbolRegular.BarcodeScanner24, Status = 0, SignalType = 1 },
                new SignalItem { Id = SIGW_POST_MOVE1RESP, Title = "电芯1移位响应",  Symbol = SymbolRegular.ArrowRight24,     Status = 0, SignalType = 1 },
                new SignalItem { Id = SIGW_POST_MOVE2RESP, Title = "电芯2移位响应",  Symbol = SymbolRegular.ArrowRight24,     Status = 0, SignalType = 1 },
            };
            for (int i = 0; i < 12; i++)
                pcToPlc.Add(new SignalItem { Id = SIGW_TRAYSCANRESP_BASE + i, Title = $"托盘{i + 1}扫码响应", Symbol = SymbolRegular.BarcodeScanner24, Status = 0, SignalType = 1 });
            for (int i = 0; i < 12; i++)
                pcToPlc.Add(new SignalItem { Id = SIGW_TRAYOUTRESP_BASE + i, Title = $"托盘{i + 1}出盘响应", Symbol = SymbolRegular.CheckmarkCircle16, Status = 0, SignalType = 1 });
            for (int i = 0; i < 6; i++)
                pcToPlc.Add(new SignalItem { Id = SIGW_GRIPONRESP_BASE + i, Title = $"上爪响应{i + 1}", Symbol = SymbolRegular.ArrowUp24, Status = 0, SignalType = 1 });
            for (int i = 0; i < 6; i++)
                pcToPlc.Add(new SignalItem { Id = SIGW_GRIPOFFRESP_BASE + i, Title = $"下爪响应{i + 1}", Symbol = SymbolRegular.ArrowDown24, Status = 0, SignalType = 1 });
            PCtoPLC = pcToPlc;

            SystemToPC = new ObservableCollection<SignalItem>
            {
                new SignalItem { Id = 1, Title = "离线模式", Symbol = SymbolRegular.CheckmarkCircle24, Status = 0, SignalType = 2 },
                new SignalItem { Id = 2, Title = "PLC",      Symbol = SymbolRegular.CheckmarkCircle24, Status = 0, SignalType = 2 },
            };

            if (InDesignMode || CacheData == null) return;

            preCellScanStep = 0;
            for (int i = 0; i < 2; i++) { postCellScanStep[i] = 0; postCellMoveStep[i] = 0; }
            for (int i = 0; i < 12; i++) { trayScanStep[i] = 0; trayOutStep[i] = 0; }
            for (int i = 0; i < 6; i++) { gripOnStep[i] = 0; gripOffStep[i] = 0; }
       

            // 缓存显示集合种子(反序列化后可能为空)
            SeedCells(CacheData.PreCells, 6);
            SeedCells(CacheData.PostCells1, 6);
            SeedCells(CacheData.PostCells2, 6);
            SeedCells(CacheData.GrabCells1, 6);
            SeedCells(CacheData.GrabCells2, 6);
            SeedCells(CacheData.ClawCells, 6);

            // 托盘电芯矩阵：12 个独立 ObservableCollection，先查 DB 没有则播种空记录
            int trayCellCount = ConfigData?.TrayCellCount ?? 12;
            UIThread(() =>
            {
                // 先初始化 12 个托盘的内层集合
                for (int tt = 0; tt < 12; tt++)
                    trayCells[tt] = new ObservableCollection<wcs_gradestacking_test>();
            });
            try
            {
                // 清理 3 个月前的历史（和 SortingMachine 一致）
                DA?.ClearGradingStackH();

                // 先补齐：确保 12 个托盘都有完整的 trayCellCount 条记录
                for (int tt = 0; tt < 12; tt++)
                {
                    DA?.InitGradestackingTest(tt, trayCellCount); // 幂等：DB 没有才插
                    var rows = DA?.GetGradestackingTest(tt, trayCellCount) ?? new List<wcs_gradestacking_test>();
                    UIThread(() =>
                    {
                        foreach (var row in rows.OrderBy(x => x.ChannelNo))
                            trayCells[tt].Add(row);
                    });
                }
            }
            catch (Exception ex)
            {
                ShowError($"加载托盘数据失败，使用空托盘: {ex.Message}");
                // 降级：硬播种 12 个托盘 × trayCellCount
                UIThread(() =>
                {
                    for (int tt = 0; tt < 12; tt++)
                    {
                        trayCells[tt].Clear();
                        for (int ch = 1; ch <= trayCellCount; ch++)
                            trayCells[tt].Add(new wcs_gradestacking_test
                            {
                                TrayType = tt,
                                ChannelNo = ch,
                                BatteryCode = "",
                                Result = "0",
                                TrayCode = "",
                                TestTime = DateTime.Now
                            });
                    }
                });
            }

            WriteCache();
            LogName = ConfigData.TitleName;
        }

        private static void SeedCells(ObservableCollection<CellDataModel> cells, int count)
        {
            if (cells.Count >= count) return;
            cells.Clear();
            for (int i = 1; i <= count; i++)
                cells.Add(new CellDataModel { ChannelNo = i, BatteryCode = "", Result = "0" });
        }

        /// <summary>为托盘电芯矩阵播种(类型 wcs_gradestacking_test)</summary>
        private static void SeedTrayCells(ObservableCollection<wcs_gradestacking_test> cells, int count)
        {
            if (cells.Count >= count) return;
            cells.Clear();
            for (int i = 1; i <= count; i++)
                cells.Add(new wcs_gradestacking_test { ChannelNo = i, BatteryCode = "", Result = "0", TestTime = DateTime.Now });
        }
        #endregion


        /// <summary>
        /// 模拟PLC侧请求/握手(并行流水线)：
        /// 阶段A: 12个托盘依次扫码，全部拿到条码后进入主循环
        /// 主循环(每tick并行推进)：
        ///   电芯组g(0/1): 扫码 → 移位 → 扫码位空即可立即重新扫码(不等上下爪)
        ///   上下爪g: 抓位有料 → 上爪×6(组0:701+i 组1:707+i) → 下爪×6
        ///            下爪按电芯Result档位选托盘: 档位101→托盘1...112→托盘12, 格位=该托盘顺序递增(1001,1002.../1201,1202...)
        ///   出盘: 托盘装满(容量=配置TrayCellCount,要跑144需配144) → 请求出盘 → 计数清零
        /// 握手规则: PC响应到了就同时清掉DB150请求与DB151响应，等两侧清零再发下一请求
        /// </summary>
        private void PlcSimulator()
        {
            if (commPLC2 == null) return;

            // 整机信号：无报警、置自动、心跳跟随上位机
            commPLC2.Write(new WriteFormat { Address = $"DB150.{POST_ALARM}", Value = 0 });
            commPLC2.Write(new WriteFormat { Address = $"DB150.{POST_AUTO}", Value = 1 });
            commPLC2.Write(new WriteFormat { Address = $"DB150.{POST_HEART_BEAT}", Value = heartBeat });

            SimTrayScanAll();                     // 阶段A: 12个托盘先全部扫码
            if (plcSimTrayScanIdx < 12) return;   // 条码没齐不跑电芯流水线
            for (int g = 0; g < 2; g++)
            {
                SimGroupFlow(g); // 电芯组扫码+移位(移位后扫码位空即可重扫)
                SimGripFlow(g);  // 上爪×6 + 下爪×6(按档位选托盘)
            }
            SimTrayOut();        // 托盘装满出盘
        }

        #region 模拟器子状态机/工具
        // 读某 PC 响应值（从 PCtoPLC 信号集合同步值取，避免额外 PLC Read）
        private int SimPcResp(int sigId) => PCtoPLC.FirstOrDefault(x => x.Id == sigId)?.Status ?? 0;
        // 读某 PLC 请求值（从 PLCtoPC 信号集合同步值取）
        private int SimPlcReq(int sigId) => PLCtoPC.FirstOrDefault(x => x.Id == sigId)?.Status ?? 0;
        // 模拟 PLC 写 DB150 请求
        private void SimWriteReq(int byteOffset, int value) => commPLC2?.Write(new WriteFormat { Address = $"DB150.{byteOffset}", Value = value });
        // 模拟 PLC 同时清 DB150 请求 + DB151 响应，并同步信号集合显示值
        private void SimClearBoth(int byteOffset, int sigPlc, int sigPc)
        {
            commPLC2?.Write(new WriteFormat { Address = $"DB150.{byteOffset}", Value = 0 });
            commPLC2?.Write(new WriteFormat { Address = $"DB151.{byteOffset}", Value = 0 });
            PLCtoPC.SetSignalStatus(sigPlc, 0);
            PCtoPLC.SetSignalStatus(sigPc, 0);
        }

        /// <summary>[模拟]阶段A: 12个托盘依次扫码，全部有条码后 plcSimTrayScanIdx=12</summary>
        private void SimTrayScanAll()
        {
            if (plcSimTrayScanIdx >= 12) return;
            int t = plcSimTrayScanIdx;
            int addr = POST_TRAY_SCAN_REQ_BASE + t * 2;
            int sigPc = SIGW_TRAYSCANRESP_BASE + t;
            switch (plcSimTrayScanSub)
            {
                case 0:
                    SimWriteReq(addr, 1);
                    ShowMsg($"[模拟PLC]托盘{t + 1}扫码请求(DBW{addr})");
                    plcSimTrayScanSub = 1;
                    break;
                case 1:
                    if (SimPcResp(sigPc) != 0)
                    {
                        ShowMsg($"[模拟PLC]托盘{t + 1}扫码响应={SimPcResp(sigPc)}");
                        SimClearBoth(addr, SIG_TRAYSCANREQ_BASE + t, sigPc);
                        plcSimTrayScanSub = 2;
                    }
                    break;
                case 2:
                    if (SimPcResp(sigPc) != 0) break;
                    // 两侧已清零: 校验该托盘条码,无条码则重扫该托盘
                    if (string.IsNullOrWhiteSpace(CacheData.TrayBatteryCodes[t]))
                    {
                        ShowError($"[模拟PLC]托盘{t + 1}无条码，重新请求扫码");
                        plcSimTrayScanSub = 0;
                        break;
                    }
                    plcSimTrayScanIdx++;
                    plcSimTrayScanSub = 0;
                    if (plcSimTrayScanIdx >= 12) ShowMsg("[模拟PLC]12个托盘条码全部就绪 → 开始电芯流水线");
                    break;
            }
        }

        /// <summary>[模拟]电芯组g流水线: 扫码 → 移位 → 扫码位空立即允许重新扫码(不等上下爪)</summary>
        private void SimGroupFlow(int g)
        {
            int scanAddr = g == 0 ? POST_CELL1_SCAN_REQ : POST_CELL2_SCAN_REQ;
            int moveAddr = g == 0 ? POST_CELL1_MOVE_REQ : POST_CELL2_MOVE_REQ;
            int sigScanPlc = g == 0 ? SIG_POST_CELL1REQ : SIG_POST_CELL2REQ;
            int sigScanPc = g == 0 ? SIGW_POST_CELL1RESP : SIGW_POST_CELL2RESP;
            int sigMovePlc = g == 0 ? SIG_POST_MOVE1REQ : SIG_POST_MOVE2REQ;
            int sigMovePc = g == 0 ? SIGW_POST_MOVE1RESP : SIGW_POST_MOVE2RESP;
            string name = g == 0 ? "组1" : "组2";
            switch (simGrpStep[g])
            {
                case 0:
                    SimWriteReq(scanAddr, 1);
                    ShowMsg($"[模拟PLC]{name}扫码请求");
                    simGrpStep[g] = 1;
                    break;
                case 1:
                    if (SimPcResp(sigScanPc) != 0)
                    {
                        ShowMsg($"[模拟PLC]{name}扫码响应={SimPcResp(sigScanPc)}");
                        SimClearBoth(scanAddr, sigScanPlc, sigScanPc);
                        simGrpStep[g] = 2;
                    }
                    break;
                case 2:
                    if (SimPlcReq(sigScanPlc) == 0 && SimPcResp(sigScanPc) == 0) simGrpStep[g] = 3;
                    break;
                case 3:
                    if (simGripReady[g]) break; // 抓取位有料,等上爪取走再移位
                    SimWriteReq(moveAddr, 1);
                    ShowMsg($"[模拟PLC]{name}移位请求");
                    simGrpStep[g] = 4;
                    break;
                case 4:
                    if (SimPcResp(sigMovePc) != 0)
                    {
                        ShowMsg($"[模拟PLC]{name}移位响应={SimPcResp(sigMovePc)}");
                        SimClearBoth(moveAddr, sigMovePlc, sigMovePc);
                        simGrpStep[g] = 5;
                    }
                    break;
                case 5:
                    if (SimPlcReq(sigMovePlc) == 0 && SimPcResp(sigMovePc) == 0)
                    {
                        simGripReady[g] = true; // 抓取位有料 → 通知上爪
                        simGrpStep[g] = 0;      // 扫码位已空 → 立即允许重新扫码
                    }
                    break;
            }
        }

        /// <summary>[模拟]抓位g上下爪: 上爪×6 → 下爪×6(按Result档位选托盘)</summary>
        private void SimGripFlow(int g)
        {
            int claw = simGripClaw[g];
            int onAddr = GRIP_ON_REQ_BASE + claw * 2;
            int offAddr = GRIP_OFF_REQ_BASE + claw * 2;
            int sigOnPc = SIGW_GRIPONRESP_BASE + claw;
            int sigOffPc = SIGW_GRIPOFFRESP_BASE + claw;
            switch (simGripStage[g])
            {
                case 0:
                    if (!simGripReady[g]) break;
                    simGripClaw[g] = 0;
                    simGripSub[g] = 0;
                    simGripStage[g] = 1;
                    break;
                case 1: // 上爪: 组0抓位1=701+claw 组1抓位2=707+claw
                    if (simGripSub[g] == 0)
                    {
                        int val = (g == 0 ? 701 : 707) + claw;
                        SimWriteReq(onAddr, val);
                        ShowMsg($"[模拟PLC]上爪{claw + 1}(DBW{onAddr})=抓位{g + 1}第{claw + 1}格(值{val})");
                        simGripSub[g] = 1;
                    }
                    else if (simGripSub[g] == 1)
                    {
                        if (SimPcResp(sigOnPc) != 0)
                        {
                            ShowMsg($"[模拟PLC]上爪{claw + 1}响应={SimPcResp(sigOnPc)}");
                            SimClearBoth(onAddr, SIG_GRIPONREQ_BASE + claw, sigOnPc);
                            simGripSub[g] = 2;
                        }
                    }
                    else if (SimPlcReq(SIG_GRIPONREQ_BASE + claw) == 0 && SimPcResp(sigOnPc) == 0)
                    {
                        simGripSub[g] = 0;
                        simGripClaw[g]++;
                        if (simGripClaw[g] >= 6) { simGripClaw[g] = 0; simGripStage[g] = 2; }
                    }
                    break;
                case 2: // 下爪: 按档位选托盘
                    if (simGripSub[g] == 0)
                    {
                        SimWriteReq(offAddr, CalcGripOffReq(claw));
                        simGripSub[g] = 1;
                    }
                    else if (simGripSub[g] == 1)
                    {
                        if (SimPcResp(sigOffPc) != 0)
                        {
                            ShowMsg($"[模拟PLC]下爪{claw + 1}响应={SimPcResp(sigOffPc)}");
                            SimClearBoth(offAddr, SIG_GRIPOFFREQ_BASE + claw, sigOffPc);
                            simGripSub[g] = 2;
                        }
                    }
                    else if (SimPlcReq(SIG_GRIPOFFREQ_BASE + claw) == 0 && SimPcResp(sigOffPc) == 0)
                    {
                        simGripSub[g] = 0;
                        simGripClaw[g]++;
                        if (simGripClaw[g] >= 6)
                        {
                            simGripClaw[g] = 0;
                            simGripReady[g] = false; // 抓位已空 → 允许该组下次移位
                            simGripStage[g] = 0;
                        }
                    }
                    break;
            }
        }

        /// <summary>[模拟]按下爪电芯档位(Result)计算请求值: 档位101→托盘1(1001起)...112→托盘12; 格位=该托盘顺序递增; 无法解析→NG拉带750+claw</summary>
        private int CalcGripOffReq(int claw)
        {
            string result = claw < CacheData.ClawCells.Count ? CacheData.ClawCells[claw].Result : "";
            if (int.TryParse(result, out int grade) && grade >= 101 && grade <= 112)
            {
                int trayIdx = grade - 101;
                int cellIdx = simTrayCellCnt[trayIdx];
                simTrayCellCnt[trayIdx]++;
                int reqVal = 1001 + trayIdx * 200 + cellIdx;
                ShowMsg($"[模拟PLC]下爪{claw + 1}=托盘{trayIdx + 1}第{cellIdx + 1}格(值{reqVal},档位{grade})");
                return reqVal;
            }
            ShowMsg($"[模拟PLC]下爪{claw + 1}=NG拉带(值{750 + claw},Result='{result}')");
            return 750 + claw;
        }

        /// <summary>[模拟]托盘出盘: 装满(容量=配置TrayCellCount)才请求出盘</summary>
        private void SimTrayOut()
        {
            if (simOutTray < 0)
            {
                for (int t = 0; t < 12; t++)
                {
                    int capacity = t < 12 ? trayCells[t].Count : 0;
                    if (capacity > 0 && simTrayCellCnt[t] >= capacity) { simOutTray = t; simOutSub = 0; break; }
                }
                if (simOutTray < 0) return;
            }
            int tray = simOutTray;
            int addr = POST_TRAY_OUT_REQ_BASE + tray * 2;
            int sigPc = SIGW_TRAYOUTRESP_BASE + tray;
            switch (simOutSub)
            {
                case 0:
                    SimWriteReq(addr, 1);
                    ShowMsg($"[模拟PLC]托盘{tray + 1}已装满{simTrayCellCnt[tray]}颗 → 出盘请求(DBW{addr})");
                    simOutSub = 1;
                    break;
                case 1:
                    if (SimPcResp(sigPc) != 0)
                    {
                        ShowMsg($"[模拟PLC]托盘{tray + 1}出盘响应={SimPcResp(sigPc)}");
                        SimClearBoth(addr, SIG_TRAYOUTREQ_BASE + tray, sigPc);
                        simOutSub = 2;
                    }
                    break;
                case 2:
                    if (SimPcResp(sigPc) == 0)
                    {
                        simTrayCellCnt[tray] = 0;
                        simOutTray = -1;
                        simOutSub = 0;
                        ShowMsg($"[模拟PLC]托盘{tray + 1}出盘完成,计数清零");
                    }
                    break;
            }
        }
        #endregion

    }
}
