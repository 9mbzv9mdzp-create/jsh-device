using Communication;
using Communication.Base;
using Communication.Configs;
using Communication.PLC;
using Communication.SerialPortm;
using DataBase.Entity;
using Helper;
using JSH.Device.Caches;
using JSH.Device.Configs.RobotConfig;
using JSH.Device.Controls;
using JSH.Device.Tools.Helper.Models;
using JSH.Device.Tools.ScannerBase;
using Newtonsoft.Json;
using SqlSugar;
using System;
using System.Collections.Generic;
using System.Collections.ObjectModel;
using System.IO;
using System.IO.Ports;
using System.Linq;
using System.Threading.Tasks;
using System.Windows;
using System.Windows.Input;
using Utility;
using Utility.Extensions;
using Wpf.Ui.Controls;
namespace JSH.Device.View
{
    /// <summary>
    /// StackRobotView.xaml 的交互逻辑
    /// </summary>
    public partial class StackRobotView : DeviceControl
    {
        public override string ConfigPath => Directory.GetCurrentDirectory() + @"\JSH_StackRobot.json";
        public override CacheBase DeviceCache => prCache;
        private PalletRobotCache prCache = new PalletRobotCache();
        #region 字段 

        private StackRobotConfig config;
        /// <summary>
        /// UPS
        /// </summary>
        SerialPortComm commUPS;
        /// <summary>
        /// PLC
        /// </summary>
        CommunicationBase commPLC;
        /// <summary>
        /// 电芯扫码枪1
        /// </summary>
        Scanner commBatteryScan;
        /// <summary>
        /// 电芯扫码枪2
        /// </summary>
        Scanner commBatteryScanTwo;
        /// <summary>
        /// 托盘扫码枪1
        /// </summary>
        RFIDModebusReader commTrayScan;
        /// <summary>
        /// 托盘扫码枪2
        /// </summary>
        RFIDModebusReader commTrayScanTwo;
        /// <summary>
        /// PLC自动
        /// </summary>
        private bool pLCAuto;
        /// <summary>
        /// PLC手动
        /// </summary>
        private bool isManual;
        /// <summary>
        /// PLC报警
        /// </summary>
        private List<wcs_alarm_dic> Alarms;
        /// <summary>
        /// PLC是否报警
        /// </summary>
        private bool plcInAlarm;
        /// <summary>
        /// 电芯扫码流程步
        /// </summary>
        private int[] BattScanStep = new int[2];
        /// <summary>
        /// 托盘扫码流程步
        /// </summary>
        private int[] TrayScanStep = new int[2];
        /// <summary>
        /// 拆组盘完成流程步
        /// </summary>
        private int[] EndTrayStep = new int[2];
        /// <summary>
        /// 组盘1电芯条码
        /// </summary>
        private List<wcs_stacking_test> TrayOneBatteryCodes;
        /// <summary>
        /// 组盘2电芯条码
        /// </summary>
        private List<wcs_stacking_test> TrayTwoBatteryCodes;
        /// <summary>
        /// NG拉带电芯条码
        /// </summary>
        private string[] NGBatteryCodes = new string[2];
        /// <summary>
        /// 机器人夹爪电芯条码
        /// </summary>
        private string[] ClawBatteryCodes = new string[2];
        /// <summary>
        /// 抓取位电芯条码
        /// </summary>
        private string[] GrabBatteryCodes = new string[2];
        /// <summary>
        /// 扫码位电芯条码
        /// </summary>
        private string[] ScanBatteryCodes = new string[2];
        private DateTime LastAutoTime;
        #endregion
        #region 属性
        public StackRobotConfig Config
        {
            get => config;
            set => SetProperty(ref config, value);
        }
        public bool IsManual { get => isManual; set => SetProperty(ref isManual, value); }
        public int PLCStatus { get; set; } = 0;
        #endregion

        #region PLC信号
        /// <summary>
        /// PLC自动
        /// </summary>
        public bool PLCAuto
        {
            get => pLCAuto;
            set
            {
                SetProperty(ref pLCAuto, value);
                if (value)
                {
                    PLCStatus = 1;
                    LastAutoTime = DateTime.Now;
                }
                else
                {
                    PLCStatus = 4;
                }
            }
        }
        /// <summary>
        /// PLC报警
        /// </summary>
        public bool PLCAlarm { get; set; }
        /// <summary>
        /// 初始化
        /// </summary>
        public bool PLCInitialization { get; set; }
        /// <summary>
        /// 请求托盘1扫码
        /// </summary>
        public bool PLCReqTrayScan { get; set; }
        /// <summary>
        /// 请求托盘2扫码
        /// </summary>
        public bool PLCReqTrayTwoScan { get; set; }
        /// <summary>
        /// 托盘1组盘完成
        /// </summary>
        public bool PLCReqTrayOK { get; set; }
        public bool PLCReqTrayError { get; set; }
        /// <summary>
        /// 托盘2组盘完成
        /// </summary>
        public bool PLCReqTrayTwoOK { get; set; }
        public bool PLCReqTrayTwoError { get; set; }
        /// <summary>
        /// 请求电芯1扫码
        /// </summary>
        public bool PLCReqBattScan { get; set; }
        /// <summary>
        /// 请求电芯2扫码
        /// </summary>
        public bool PLCReqBattTwoScan { get; set; }
        /// <summary>
        /// 请求电芯移位
        /// </summary>
        public bool PLCReqBattMove { get; set; }
        /// <summary>
        /// 上爪请求1
        /// </summary>
        public int PLCReqUpClaw { get; set; }
        /// <summary>
        /// 上爪请求2
        /// </summary>
        public int PLCReqUpClawTwo { get; set; }
        /// <summary>
        /// 下爪请求
        /// </summary>
        public int PLCReqDownClaw { get; set; }
        /// <summary>
        /// 下爪请求2
        /// </summary>
        public int PLCReqDownClawTwo { get; set; }
        #endregion
        public StackRobotView() : base()
        {
            InitializeComponent();
            if (InDesignMode)
            {
                Config = new StackRobotConfig();
            }
            Loaded += (s, e) =>
            {
                Config = JsonHelper.ReadJson<StackRobotConfig>(ConfigPath, true);
                CurrentShift = Config.CurrentShift;
                DeviceId = Config.DeviceId;
            };

            PreviewMouseDown += (s, e) =>
            {
                if (GlobalPara.TimeoutAutoNav())
                {
                    e.Handled = true;
                }
            };
            Initialzation();
        }
        #region 重写  
        protected override void UploadWCS()
        {
            if (!GlobalPara.Config.MenuList.Split(',').Contains("3")) return;
            if (Config == null || Config.PLCConfig == null) return;
            UploadDeviceInfo(new Tools.Helper.Models.DeviceInfo()
            {
                Id = Config.PlcBindId,
                Config = $"{Config.PLCConfig.IP}:{Config.PLCConfig.Port}",
                State = new Tools.Helper.Models.DeviceState()
                {
                    LogServiceAddress = GlobalPara.Config.WebSocketLog,
                    PPM = PPM,
                    PlcStatus = PLCStatus,
                    IsRunning = IsRunning,
                    RunDuration = RunDuration,
                    UploadTime = DateTime.Now,
                    AlarmInfos = AlarmStr.Select(a => a.AlarmTime + ":" + a.AlarmInfo).ToArray(),
                }
            });
        }
        protected override bool SelfCheck()
        { 
            prCache = JsonHelper.ReadJson<PalletRobotCache>(CachePath);
            UIDataShow();


            if (!ConnectSerial(ref commUPS, Config.UPSCOMConfig)) return false;
            if (!ConnectDevice<SiemensPLC>(ref commPLC, Config.PLCConfig)) return false;
            if (!ConnectRFIDScan(ref commTrayScan, Config.TraycodeReaderConfig)) return false;
            if (!ConnectRFIDScan(ref commTrayScanTwo, Config.TrayTwocodeReaderConfig)) return false;
            if (!ConnectScan(ref commBatteryScan, Config.BatterycodeReaderConfig)) return false;
            if (!ConnectScan(ref commBatteryScanTwo, Config.BatterycodeTwoReaderConfig)) return false;
            SystemToPC.SetSignalStatus(2, 1);
            SystemToPC.SetSignalStatus(1, Config.OfflineMode ? 0 : 1);
            commPLC.Write(new WriteFormat() { Address = "DB501.0", Value = 1 });
            ShowMsg("自检成功！");
            return true;
        }

        protected override bool Stop()
        {
            return true;
            commUPS?.Disconnect();
            commPLC?.Write(new WriteFormat() { Address = "DB501.0", Value = 0 });
            commPLC?.Disconnect();
            commBatteryScan?.Disconnection();
            commBatteryScanTwo?.Disconnection();
            commTrayScan?.Disconnection();
            commTrayScanTwo?.Disconnection();


            SystemToPC.SetAllStatus(0);
            PLCtoPC.SetAllStatus(0);
            PCtoPLC.SetAllStatus(0);
            IsManual = false;
            cahceMsg.Clear();
            ShowError("停止运行！");
            return true;
        }

        protected override void Run()
        {
             
            Task.Delay(100);
            if (!ReadPLC())
            {
                return;
            }
            ReadAlarm(Alarms, commPLC);
            if (!PLCAuto)
            {
                ShowMsg("PLC不在自动状态！");
                return;
            }
            if (PLCAuto && PLCReqUpClaw == 0 && PLCReqUpClawTwo == 0 && PLCReqDownClaw == 0 && PLCReqDownClawTwo == 0)
            {
                if ((DateTime.Now - LastAutoTime).TotalMinutes > 5)
                {
                    PLCStatus = 2;
                }
            }
            else { LastAutoTime = DateTime.Now; }
            if (PLCAlarm)
            {
                ShowError("PLC报警中");
                return;
            }
            Main();
        }
        #endregion


        #region 私有方法


        #region 界面
        /// <summary>
        /// 界面组盘条码处理
        /// </summary>
        /// <param name="tray"></param>
        /// <param name="StackingTests"></param>
        void UIDataDisplay(Tray tray, List<wcs_stacking_test> StackingTests)
        {
            tray.SetCell(StackingTests);
        }
        /// <summary>
        /// 界面各位置条码处理
        /// </summary>
        /// <param name="tray"></param>
        /// <param name="Codes"></param>
        void UIDataDisplay(Tray tray, string[] Codes, int[] status)
        {
            for (int i = 0; i < Codes.Length; i++)
            {
                Codes[i] = Codes[i] == null ? "" : Codes[i];
                tray.SetCell(i + 1, Codes[i], status[i]);
            }
        }
        /// <summary>
        /// 界面所有条码显示
        /// </summary>
        void UIDataShow()
        {
            TrayBreak1.SetCell(TrayOneBatteryCodes);
            TrayBreak2.SetCell(TrayTwoBatteryCodes);
            UIDataDisplay(NGTrayBreak, NGBatteryCodes, Config.NGBatteryCodeStatus);
            UIDataDisplay(ClawTrayBreak, ClawBatteryCodes, Config.ClawBatteryCodeStatus);
            UIDataDisplay(GrabTrayBreak, GrabBatteryCodes, Config.GrabBatteryCodeStatus);
            UIDataDisplay(ScanTrayBreak, ScanBatteryCodes, Config.ScanBatteryCodeStatus);
        }

        /// <summary>
        /// 上爪更改大托盘条码
        /// </summary>
        /// <param name="clawsNo">位置</param>
        /// <param name="channel">通道数</param> 
        /// <param name="position">位置</param>
        /// <param name="tray">托盘</param>
        /// <param name="test">托盘电芯条码</param>
        private void SetUPClawWithTrayCode(int clawsNo, int channel, int position, Tray tray, ref List<wcs_stacking_test> test)
        {
            var code = test.Where(x => x.ChannelNo == channel).First().BatteryCode;
            ClawBatteryCodes[clawsNo - 1] = Config.ClawBatteryCode[clawsNo - 1] = code;
            Config.ClawBatteryCodeStatus[clawsNo - 1] = int.Parse(test.Where(x => x.ChannelNo == channel).First().Result);
            test = GlobalPara.BaseDA.ClearOneStackTest(position, channel, Config.ChannelCount);
            UIDataDisplay(tray, test);
            UIDataDisplay(ClawTrayBreak, ClawBatteryCodes, Config.ClawBatteryCodeStatus);
            WriteConfig(Config);
        }
        /// <summary>
        /// 下爪更改大托盘条码
        /// </summary>
        /// <param name="clawsNo">位置</param>
        /// <param name="channel">通道数</param> 
        /// <param name="position">位置</param>
        /// <param name="tray">托盘</param>
        /// <param name="test">托盘电芯条码</param>
        private void SetDownClawWithTrayCode(int clawsNo, int channel, int position, Tray tray, ref List<wcs_stacking_test> test)
        {
            GlobalPara.BaseDA.UpdateStackTest(new wcs_stacking_test
            {
                ID = channel,
                BatteryCode = ClawBatteryCodes[clawsNo - 1],
                ChannelNo = channel,
                TestTime = DateTime.Now,
                TrayCode = tray.GetTrayCode(),
                TrayType = position,
                Result = Config.ClawBatteryCodeStatus[clawsNo - 1].ToString()
            });
            test = GlobalPara.BaseDA.GetStackingTest(position, test.Count);

            ClawBatteryCodes[clawsNo - 1] = Config.ClawBatteryCode[clawsNo - 1] = "";
            Config.ClawBatteryCodeStatus[clawsNo - 1] = 0;

            UIDataDisplay(ClawTrayBreak, ClawBatteryCodes, Config.ClawBatteryCodeStatus);
            UIDataDisplay(tray, test);
            WriteConfig(Config);
        }
        /// <summary>
        /// 上爪设置小托盘（Tray）电池码
        /// </summary>
        /// <param name="clawsNo">位置</param>
        /// <param name="tray">托盘</param>
        /// <param name="data">需要清除的条码</param>
        /// <param name="configdata">需要清除的配置文件条码</param>
        /// <param name="configstatus">需要清除的配置文件状态</param>
        private void SetUPClawSmallTrayCode(int clawsNo, Tray tray, ref string[] data, ref string[] configdata, ref int[] configstatus)
        {
            int index = clawsNo - 1;
            var code = data[index];
            ClawBatteryCodes[index] = Config.ClawBatteryCode[index] = code;
            Config.ClawBatteryCodeStatus[index] = configstatus[index];
            UIDataDisplay(ClawTrayBreak, ClawBatteryCodes, Config.ClawBatteryCodeStatus);

            data[index] = configdata[index] = "";
            configstatus[index] = 0;
            ShowMsg($"爪[{clawsNo}]上爪条码[{ClawBatteryCodes[index]}]");
            UIDataDisplay(tray, data, configstatus);
            WriteConfig(Config);
        }
        /// <summary>
        /// 下爪设置小托盘（Tray）电池码
        /// </summary>
        /// <param name="clawsNo">位置</param>
        /// <param name="channel">通道</param>
        /// <param name="tray">托盘</param>
        /// <param name="data">需要更新的条码</param>
        /// <param name="configdata">需要更新的配置文件条码</param>
        /// <param name="configstatus">需要更新的配置文件状态</param>
        private void SetDownClawSmallTrayCode(int clawsNo, int channel, Tray tray, ref string[] data, ref string[] configdata, ref int[] configstatus)
        {
            int index = clawsNo - 1;
            var code = ClawBatteryCodes[index];
            data[channel - 1] = configdata[channel - 1] = code;
            configstatus[channel - 1] = Config.ClawBatteryCodeStatus[index];

            ClawBatteryCodes[index] = Config.ClawBatteryCode[index] = "";
            Config.ClawBatteryCodeStatus[index] = 0;

            UIDataDisplay(ClawTrayBreak, ClawBatteryCodes, Config.ClawBatteryCodeStatus);
            UIDataDisplay(tray, data, configstatus);
            WriteConfig(Config);
        }
        #endregion
        private void Initialzation()
        {
            PCtoPLC = new ObservableCollection<SignalItem>()
            {
                new SignalItem {Id = 1,Title = "上位机启动", Symbol = SymbolRegular.SoundWaveCircle24, Status = 0,SignalType =1 },
                new SignalItem {Id = 2,Title = "托盘扫码完成", Symbol = SymbolRegular.BarcodeScanner24, Status = 0,SignalType =1 },
                new SignalItem {Id = 3,Title = "电芯扫码完成", Symbol = SymbolRegular.BarcodeScanner24, Status = 0,SignalType =1 },
                new SignalItem {Id = 4,Title = "允许电芯移位", Symbol = SymbolRegular.BarcodeScanner24, Status = 0,SignalType =1 },
                new SignalItem {Id = 5,Title = "允许上爪", Symbol = SymbolRegular.BarcodeScanner24, Status = 0,SignalType =1 },
                new SignalItem {Id = 6,Title = "允许下爪", Symbol = SymbolRegular.BarcodeScanner24, Status = 0,SignalType =1 },
            };
            PLCtoPC = new ObservableCollection<SignalItem>()
            {
                new SignalItem {Id = 1,  Title = "自动", Symbol = SymbolRegular.Connected16, Status = 0 ,SignalType =2},
                new SignalItem {Id = 2,  Title = "报警", Symbol = SymbolRegular.Warning12, Status = 0,SignalType =2 },
                new SignalItem {Id = 3,  Title="上爪1",Symbol=SymbolRegular.ArrowUp16,Status = 0,SignalType=2},
                new SignalItem {Id = 4,  Title="下爪1",Symbol=SymbolRegular.ArrowDown16,Status = 0,SignalType=2},
                new SignalItem {Id = 5,  Title="上爪2",Symbol=SymbolRegular.ArrowUp16,Status = 0,SignalType=2},
                new SignalItem {Id = 6,  Title="下爪2",Symbol=SymbolRegular.ArrowDown16,Status = 0,SignalType=2},

                new SignalItem {Id = 11,  Title="电芯1请求扫码",Symbol=SymbolRegular.BarcodeScanner24,Status = 0,SignalType=2},
                new SignalItem {Id = 12,  Title="电芯2请求扫码",Symbol=SymbolRegular.BarcodeScanner24,Status = 0,SignalType=2},

                new SignalItem {Id = 15,  Title="电芯请求移位",Symbol=SymbolRegular.ArrowStepOver16,Status = 0,SignalType=2},
                new SignalItem {Id = 16, Title="托盘1请求扫码",Symbol=SymbolRegular.BarcodeScanner24,Status = 0,SignalType=2},
                new SignalItem {Id = 17, Title="托盘1组盘完成",Symbol=SymbolRegular.CheckmarkCircle16,Status = 0,SignalType=2},
                new SignalItem {Id = 18, Title="托盘2请求扫码",Symbol=SymbolRegular.BarcodeScanner24,Status = 0,SignalType=2},
                new SignalItem {Id = 19, Title="托盘2组盘完成",Symbol=SymbolRegular.CheckmarkCircle16,Status = 0,SignalType=2},
            };
            SystemToPC = new ObservableCollection<SignalItem>()
            {
                 new SignalItem { Id =1,Title = "FMES", Symbol = SymbolRegular.CheckmarkCircle24, Status = 0 ,SignalType =2},
                 new SignalItem { Id =2, Title = "PLC", Symbol = SymbolRegular.CheckmarkCircle24, Status = 0 ,SignalType =2},
            };

            BtnConfig.Click += BtnConfig_Click;
            BtnStop.Click += BtnStop_Click;
            BtnPlay.Click += BtnStart_Click;
            BtnData.Click += BtnData_Click;
            BtnLog.Click += BtnLog_Click;

            TrayBreak1.BtRescan.Click += TrayReScan;
            TrayBreak2.BtRescan.Click += TrayReScan;
            TrayBreak1.TbTrayCode.KeyDown += TrayOneKeyDown;
            TrayBreak2.TbTrayCode.KeyDown += TrayTwoKeyDown;

            NGTrayBreak.BtClear.Click += ClearBattCode;

            if (InDesignMode) return;
            Config = JsonHelper.ReadJson<StackRobotConfig>(ConfigPath, true);
            Config.DeviceId = Config.PlcBindId;
            Alarms = GlobalPara.BaseDA.GetAlarms(Config.DeviceId);
            TrayOneBatteryCodes = GlobalPara.BaseDA.GetStackingTest(1, Config.ChannelCount);
            TrayTwoBatteryCodes = GlobalPara.BaseDA.GetStackingTest(2, Config.ChannelCount);
            GlobalPara.BaseDA.AlarmEndFromStart();
            GlobalPara.BaseDA.ClearStackH();
            LogName = "组盘机器人日志";

            TrayBreak1.CellCount = Config.ChannelCount;
            TrayBreak2.CellCount = Config.ChannelCount;

            TrayBreak1.SetTrayCode(Config.TrayBatteryCodeOne);
            TrayBreak2.SetTrayCode(Config.TrayBatteryCodeTwo);

            NGBatteryCodes[0] = Config.NGBatteryCode[0];
            NGBatteryCodes[1] = Config.NGBatteryCode[1];

            ClawBatteryCodes[0] = Config.ClawBatteryCode[0];
            ClawBatteryCodes[1] = Config.ClawBatteryCode[1];

            GrabBatteryCodes[0] = Config.GrabBatteryCode[0];
            GrabBatteryCodes[1] = Config.GrabBatteryCode[1];

            ScanBatteryCodes[0] = Config.ScanBatteryCode[0];
            ScanBatteryCodes[1] = Config.ScanBatteryCode[1];
            UIDataShow();
        }

        #region UPS

        bool ConnectSerial(ref SerialPortComm comm, SerialConfig config)
        {
            comm = new SerialPortComm(config);
            var result = comm.Connect();
            if (!result.IsSuccess)
            {
                ShowError(result.Message);
                return false;
            }
            comm.Write("Y");
            ShowMsg(result.Message);
            comm.SerialPort.DataReceived += DataReceivedHandler;
            return true;
        }
        void DataReceivedHandler(object sender, SerialDataReceivedEventArgs e)
        {
            SerialPort sp = (SerialPort)sender;
            string indata = sp.ReadExisting();
            if (indata == "!")
            {
                ShowError("UPS供电断开!");
                Stop();
                IsRunning = false;
            }
        }

        #endregion

        #region 扫码枪

        #region 扫码枪连接 
        bool ConnectRFIDScan(ref RFIDModebusReader reader, ModelbusConfig config)
        {
            reader = new RFIDModebusReader(config);
            if (!reader.Connection(out string msg))
            {
                ShowMsg($"{config}{msg} ");
                return false;
            }
            ShowMsg($"{config}{msg} ");
            return true;
        }
        bool ConnectScan(ref Scanner scanner, TCPClientConfig config)
        {
            scanner = new Scanner(config);
            if (!scanner.Connection(out string msg))
            {
                ShowMsg($"{config}{msg} ");
                return false;
            }
            ShowMsg($"{config}{msg} ");
            return true;
        }
        #endregion

        #region 重新扫码
        public void TrayReScan(object sender, RoutedEventArgs e)
        {
            if (TrayScanStep[0] == 5)
            {
                ShowMsg("组盘1触发重新扫码");
                TrayScanStep[0] = 0;
            }
            else
            if (TrayScanStep[1] == 5)
            {
                ShowMsg("组盘2触发重新扫码");
                TrayScanStep[1] = 0;
            }
            else
                ShowMsg("非扫码失败状态，无法重新扫码");

        }

        public void TrayOneKeyDown(object sender, KeyEventArgs e)
        {
            if (e.Key == Key.Enter)
            {
                if (TrayScanStep[0] != 5)
                    return;
                ;
                if (TrayBreak1.GetTrayCode().Length < 15)
                {
                    ShowError($"{TrayBreak1.TrayTitle}输入的条码不合法，请重新输入");
                    return;
                }
                Config.TrayBatteryCodeOne = TrayBreak1.GetTrayCode();
                ShowMsg($"手动补码：{Config.TrayBatteryCodeOne}");
                WriteConfig(Config);
                TrayScanStep[0] = 2;
                TrayBreak1.SetReadOnly(true);
            }
        }
        public void TrayTwoKeyDown(object sender, KeyEventArgs e)
        {
            if (e.Key == Key.Enter)
            {
                if (TrayScanStep[1] != 5)
                    return;
                if (TrayBreak2.GetTrayCode().Length < 15)
                {
                    ShowError($"{TrayBreak2.TrayTitle}输入的条码不合法，请重新输入");
                    return;
                }
                Config.TrayBatteryCodeTwo = TrayBreak2.GetTrayCode();
                ShowMsg($"手动补码：{Config.TrayBatteryCodeTwo}");
                WriteConfig(Config);
                TrayScanStep[1] = 2;
                TrayBreak2.SetReadOnly(true);
            }
        }
        #endregion
        #endregion

        #region 数据读取

        /// <summary>
        /// 读取PLC数据
        /// </summary>
        /// <returns></returns>
        private bool ReadPLC()
        {
            var readPlcToPcResult = commPLC.Read(new ReadFormat() { Address = "DB500.0", Length = 19, TypeCode = AddressType.Int16 });
            if (!readPlcToPcResult.IsSuccess)
            {
                ShowError($"读取PLC->PC失败，{readPlcToPcResult.Message}");
                return false;
            }
            var plcValues = readPlcToPcResult.Results.OfType<short>().ToArray();
            PLCAuto = plcValues[0] == 1;
            PLCAlarm = plcValues[1] == 1;
            PLCReqUpClaw = plcValues[2];
            PLCReqDownClaw = plcValues[3];
            PLCReqUpClawTwo = plcValues[4];
            PLCReqDownClawTwo = plcValues[5];
            PLCReqBattScan = plcValues[10] == 1;
            PLCReqBattTwoScan = plcValues[11] == 1;
            PLCReqBattMove = plcValues[14] == 1;
            PLCReqTrayScan = plcValues[15] == 1;
            PLCReqTrayOK = plcValues[16] == 1;
            PLCReqTrayError = plcValues[16] == 2;
            PLCReqTrayTwoScan = plcValues[17] == 1;
            PLCReqTrayTwoOK = plcValues[18] == 1;
            PLCReqTrayTwoError = plcValues[18] == 2;

            for (int i = 1; i <= plcValues.Length; i++)
            {
                if (i > 6 && i < 10 || i > 12 && i < 15) continue;
                PLCtoPC.SetSignalStatus(i, plcValues[i - 1] > 2 ? plcValues[i - 1] > 0 ? 1 : 0 : plcValues[i - 1]);
            }

            var readPcToPlcResult = commPLC.Read(new ReadFormat() { Address = "DB501.0", Length = 13, TypeCode = AddressType.Int16 });
            if (!readPcToPlcResult.IsSuccess)
            {
                ShowError($"读取PC-> PLC失败，{readPlcToPcResult.Message}");
                return false;
            }
            var pcValues = readPcToPlcResult.Results.OfType<short>().ToArray();
            for (int i = 1; i <= pcValues.Length; i++)
            {
                if (i == 2) continue;
                int id = i > 2 ? i - 1 : i;
                PCtoPLC.SetSignalStatus(id, pcValues[i - 1]);
            }

            return true;
        }

        void Main()
        {
            #region 电芯请求扫码
            if (PLCReqBattScan)
            {
                BattScan(1, ref BattScanStep[0], ref commBatteryScan);
            }
            else { BattScanStep[0] = 0; }
            if (PLCReqBattTwoScan)
            {
                BattScan(2, ref BattScanStep[1], ref commBatteryScanTwo);
            }
            else { BattScanStep[1] = 0; }
            #endregion
            #region 电芯请求移位
            if (PLCReqBattMove)
            {
                if (Config.ScanBatteryCodeStatus[0] != 0 && Config.ScanBatteryCodeStatus[0] != 0)
                {
                    Config.GrabBatteryCode[0] = GrabBatteryCodes[0] = ScanBatteryCodes[0];
                    Config.GrabBatteryCode[1] = GrabBatteryCodes[1] = ScanBatteryCodes[1];

                    Config.GrabBatteryCodeStatus[0] = Config.ScanBatteryCodeStatus[0];
                    Config.GrabBatteryCodeStatus[1] = Config.ScanBatteryCodeStatus[1];

                    UIDataDisplay(GrabTrayBreak, GrabBatteryCodes, Config.GrabBatteryCodeStatus);
                    WriteConfig(Config);

                    ScanBatteryCodes[0] = ScanBatteryCodes[1] = Config.ScanBatteryCode[0] = Config.ScanBatteryCode[1] = "";
                    Config.ScanBatteryCodeStatus[0] = Config.ScanBatteryCodeStatus[1] = 0;
                    UIDataDisplay(ScanTrayBreak, ScanBatteryCodes, Config.ScanBatteryCodeStatus);
                    WriteConfig(Config);
                    ShowMsg($"电芯数据从拉带移至抓取位,条码[通道1_{GrabBatteryCodes[0]} 通道2_{GrabBatteryCodes[1]}]");
                }
                var result = commPLC.Write(new WriteFormat { Address = "DB501.28", Value = 1 });
                if (result.IsSuccess)
                    ShowMsg($"允许电芯移位，发送PLC指令成功{DateTime.Now.ToString("ss")}");
                else
                    ShowError($"允许电芯移位，发送PLC指令失败");
            }
            #endregion
            #region 移位机械手

            #region 移位上机械手
            if (PLCReqUpClaw > 0)
            {
                MoveUpRobot(1, PLCReqUpClaw);
            }
            if (PLCReqUpClawTwo > 0)
            {
                MoveUpRobot(2, PLCReqUpClawTwo);
            }
            #endregion

            #region 移位下机械手
            if (PLCReqDownClaw > 0)
            {
                MoveDownRobot(1, PLCReqDownClaw);
            }
            if (PLCReqDownClawTwo > 0)
            {
                MoveDownRobot(2, PLCReqDownClawTwo);
            }
            #endregion

            #endregion
            #region 托盘请求扫码
            if (PLCReqTrayScan)
            {
                TrayScan(1, ref TrayScanStep[0], ref commTrayScan, ref TrayOneBatteryCodes);
            }
            else { TrayScanStep[0] = 0; }

            if (PLCReqTrayTwoScan)
            {
                TrayScan(2, ref TrayScanStep[1], ref commTrayScanTwo, ref TrayTwoBatteryCodes);
            }
            else { TrayScanStep[1] = 0; }
            #endregion 
            #region 组盘完成
            if (PLCReqTrayOK || PLCReqTrayError)
            {
                TrayEnd(1, ref EndTrayStep[0], ref TrayOneBatteryCodes);
            }
            else { EndTrayStep[0] = 0; }

            if (PLCReqTrayTwoOK || PLCReqTrayTwoError)
            {
                TrayEnd(2, ref EndTrayStep[1], ref TrayTwoBatteryCodes);
            }
            else { EndTrayStep[1] = 0; }
            #endregion 
        }
        #region FMS
        /// <summary>
        ///多电芯组盘
        /// </summary>
        /// <param name="tests"></param>
        /// <param name="tray"></param>
        /// <returns></returns>
        public ApiResult BindTaryToFMS(List<wcs_stacking_test> tests, Tray tray)
        {
            List<CellAndChannel> data = new List<CellAndChannel>();
            foreach (var item in tests)
            {
                data.Add(new CellAndChannel
                {
                    batt_code = item.BatteryCode,
                    channel = item.ChannelNo
                });
            }
            return GlobalPara.FMSApi.BindAllCellWithTray(new fmsMultiCellWithTray
            {
                tray_code = tray.GetTrayCode(),
                cellAndChannelList = data,
                CreateName = MainWindow.Instance.UserName,
                ModifyName = MainWindow.Instance.UserName
            });
        }
        /// <summary>
        /// 单电芯组盘
        /// </summary>
        /// <param name="test"></param>
        /// <param name="tray"></param>
        /// <returns></returns>
        public ApiResult BindOneCellToTray(wcs_stacking_test test, string tray)
        {
            List<CellAndChannel> data = new List<CellAndChannel>();
            data.Add(new CellAndChannel
            {
                batt_code = test.BatteryCode,
                channel = test.ChannelNo - 1
            });
            return GlobalPara.FMSApi.BindAllCellWithTray(new fmsMultiCellWithTray
            {
                tray_code = tray,
                cellAndChannelList = data,
                CreateName = MainWindow.Instance.UserName,
                ModifyName = MainWindow.Instance.UserName
            });
        }
        /// <summary>
        /// 托盘校验
        /// </summary>
        /// <param name="traycode"></param>
        /// <returns></returns>
        public ApiResult CheckTray(string traycode, string createname)
        {
            return GlobalPara.FMSApi.CheckTray(new fmsCheckTray { TrayCode = traycode, CreateName = createname });
        }
        /// <summary>
        /// 电芯校验
        /// </summary>
        /// <param name="fmsCheck"></param>
        /// <returns></returns>
        public ApiResult CheckCell(fmsCheckBattery fmsCheck)
        {
            return GlobalPara.FMSApi.CheckBattery(fmsCheck);
        }
        #endregion
        #region 上下爪
        /// <summary>
        /// 上爪
        /// </summary>
        /// <param name="clawsNo"></param>
        /// <param name="getRobotdata"></param>
        public void MoveUpRobot(int clawsNo, int getRobotdata)
        {
            string name = clawsNo == 1 ? "机械手1" : "机械手2";
            int position = getRobotdata / 100;
            int channel = getRobotdata % 100;
            string signal = clawsNo == 1 ? "DB501.4" : "DB501.8";
            if (position == 1)
            {
            }
            else if (position == 8)
            {
                if (channel > 0 && channel <= 2)
                {
                    ShowMsg($"电芯数据从抓取位移至机械手" + DateTime.Now.ToString("hhmmss:fff"));
                    if (!string.IsNullOrWhiteSpace(GrabBatteryCodes[clawsNo - 1]))
                    {
                        SetUPClawSmallTrayCode(clawsNo, GrabTrayBreak, ref GrabBatteryCodes, ref Config.GrabBatteryCode, ref Config.GrabBatteryCodeStatus);
                        ShowMsg($"{name}抓取位上爪成功，通道{channel},条码{ClawBatteryCodes[clawsNo - 1]}");
                    }
                    else
                    {
                        if (string.IsNullOrWhiteSpace(ClawBatteryCodes[clawsNo - 1]))
                        {
                            ShowError($"{name}上爪失败，通道{channel}条码为空！");
                            return;
                        }
                        else
                        {
                            ShowError($"{name}抓取位重复上爪，通道{channel}");
                        }
                    }
                }
                else
                    ShowError($"{name}抓取位上爪失败，通道{channel}不存在");
            }
            else
                ShowError($"{name}上爪失败，位置{position}不存在");


            var mesResult = 1;
            var resultplc = commPLC.Write(new WriteFormat { Address = signal, Value = mesResult });
            for (int i = 0; i < 3; i++)
            {
                if (commPLC.Read(new ReadFormat() { Address = signal }).Result.CastTo(0) != (mesResult))
                {
                    commPLC.Write(new WriteFormat { Address = signal, Value = mesResult });
                }
            }


            if (resultplc.IsSuccess)
                ShowMsg($"{name}上爪结束，发送PLC成功");
            else
                ShowError($"{name}上爪结束，发送PLC失败");
        }
        /// <summary>
        /// 下爪
        /// </summary>
        /// <param name="clawsNo"></param>
        /// <param name="getRobotdata"></param>
        public void MoveDownRobot(int clawsNo, int getRobotdata)
        {
            string name = clawsNo == 1 ? "机械手1" : "机械手2";
            int position = getRobotdata / 100;
            int channel = getRobotdata % 100;
            string signal = clawsNo == 1 ? "DB501.6" : "DB501.10";
            int result = 0;
            int ppm = 0;
            bool mesresult = true;
            if (string.IsNullOrWhiteSpace(ClawBatteryCodes[clawsNo - 1]))
            {
                ShowMsg($"[{name}]组盘[{position}]爪[{clawsNo}]条码信息为空，禁止下爪！");
                return;
            }
            if (position == 1)
            {
                if (channel > 0 && channel <= Config.ChannelCount)
                {
                    if (!Config.OfflineMode && !string.IsNullOrWhiteSpace(ClawBatteryCodes[clawsNo - 1]))
                    {
                        var fmsresult = BindOneCellToTray(new wcs_stacking_test { BatteryCode = ClawBatteryCodes[clawsNo - 1], ChannelNo = channel }, Config.TrayBatteryCodeOne);
                        if (fmsresult.code == 200)
                        {
                            mesresult = true;
                            ShowMsg($"{name}组盘1绑盘成功,通道{channel},条码{ClawBatteryCodes[clawsNo - 1]}");
                        }
                        else
                        {
                            mesresult = false;
                            ShowError($"{name}组盘1绑盘失败,msg:{fmsresult.msg},通道{channel},条码{ClawBatteryCodes[clawsNo - 1]}");
                        }
                    }
                    if (mesresult)
                    {
                        ShowMsg($"{name}组盘1请求下爪,通道{channel},条码{ClawBatteryCodes[clawsNo - 1]}");
                        if (!string.IsNullOrWhiteSpace(ClawBatteryCodes[clawsNo - 1]))
                        {
                            ppm++;
                            result = Config.ClawBatteryCodeStatus[clawsNo - 1];
                            SetDownClawWithTrayCode(clawsNo, channel, position, TrayBreak1, ref TrayOneBatteryCodes);
                        }
                    }
                }
                else
                    ShowError($"{name}组盘1请求下爪，通道{channel}不存在");
            }
            else if (position == 2)
            {
                if (channel > 0 && channel <= Config.ChannelCount)
                {
                    if (!Config.OfflineMode && !string.IsNullOrWhiteSpace(ClawBatteryCodes[clawsNo - 1]))
                    {
                        var fmsresult = BindOneCellToTray(new wcs_stacking_test { BatteryCode = ClawBatteryCodes[clawsNo - 1], ChannelNo = channel }, Config.TrayBatteryCodeTwo);
                        if (fmsresult.code == 200)
                        {
                            mesresult = true;
                            ShowMsg($"{name}组盘2绑盘成功,通道{channel},条码{ClawBatteryCodes[clawsNo - 1]}");
                        }
                        else
                        {
                            mesresult = false;
                            ShowMsg($"{name}组盘2绑盘失败,msg:{fmsresult.msg},通道{channel},条码{ClawBatteryCodes[clawsNo - 1]}");
                        }
                    }
                    if (mesresult)
                    {
                        ShowMsg($"{name}组盘2请求下爪,通道{channel},条码{ClawBatteryCodes[clawsNo - 1]}");
                        if (!string.IsNullOrWhiteSpace(ClawBatteryCodes[clawsNo - 1]))
                        {
                            ppm++;
                            result = Config.ClawBatteryCodeStatus[clawsNo - 1];
                            SetDownClawWithTrayCode(clawsNo, channel, position, TrayBreak2, ref TrayTwoBatteryCodes);
                        }
                    }
                }
                else
                    ShowError($"{name}组盘2请求下爪，通道{channel}不存在");
            }
            else if (position == 3)
            {
            }
            else if (position == 4)
            {

            }
            else if (position == 5)
            {

            }
            else if (position == 6)
            {
                if (channel > 0 && channel <= 4)
                {
                    ppm++;
                    SetDownClawSmallTrayCode(clawsNo, channel, NGTrayBreak, ref NGBatteryCodes, ref Config.NGBatteryCode, ref Config.NGBatteryCodeStatus);
                    result = Config.NGBatteryCodeStatus[clawsNo - 1];
                    ShowMsg($"{name}NG拉带请求下爪,通道{channel},条码{NGBatteryCodes[channel - 1]}");
                }
                else
                    ShowError($"{name}NG拉带请求下爪，通道{channel}不存在");
            }
            else if (position == 7)
            {

            }
            else if (position == 8)
            {

            }
            else
                ShowError($"{name}下爪失败，位置{position}不存在");

            var mesResult = mesresult ? 1 : 2;
            var resultplc = commPLC.Write(new WriteFormat { Address = signal, Value = mesResult });
            for (int i = 0; i < 3; i++)
            {
                if (commPLC.Read(new ReadFormat() { Address = signal }).Result.CastTo(0) != (mesResult))
                {
                    commPLC.Write(new WriteFormat { Address = signal, Value = mesResult });
                }
            }


            if (resultplc.IsSuccess)
                ShowMsg($"{name}下爪结束，发送PLC成功");
            else
                ShowError($"{name}下爪结束，发送PLC失败");
            if (ppm > 0)
                GlobalPara.BaseDA.InserProductionLog(new wcs_device_production_log
                {
                    Count = 1,
                    DeviceID = Config.DeviceId,
                    OperationTime = DateTime.Now,
                    OperationType = "DownClaw",
                    Result = result
                });
        }

        #endregion

        #region 扫码、出盘
        /// <summary>
        /// 电芯扫码
        /// </summary>
        /// <param name="battNo">几号电芯</param>
        /// <param name="scanStatus">电芯扫码状态</param>
        /// <param name="commScan">扫码枪</param>
        private void BattScan(int battNo, ref int scanStatus, ref Scanner commScan)
        {
            string name = battNo == 1 ? "电芯1" : "电芯2";
            string scanEndBlock = battNo == 1 ? "DB501.20" : "DB501.22";
            string battcodeBlock = battNo == 1 ? "DB504.0" : "DB504.32";

            if (scanStatus == 0)
            {
                if (commScan.Connection(out string msg))
                {
                    commScan.Init();
                    scanStatus = 1;
                    ShowMsg($"{name}扫码枪开始扫码");
                    commScan.Run();
                }
                else
                    ShowMsg(msg);
            }
            if (scanStatus == 1)
            {
                if (commScan.ReadEnd)
                {
                    var code = commScan.Barcode;
                    if (!string.IsNullOrWhiteSpace(code) && !code.Contains("NOREAD") && !code.ToUpper().Contains("NG"))
                    {
                        ShowMsg($"{name}获取条码成功[{code}]");
                        if (TrayOneBatteryCodes.Where(x => x.BatteryCode == code).Count() > 0)
                        {
                            ShowError($"托盘中已存在该条码[{code}]");
                            scanStatus = 5;
                        }
                        else
                        {
                            Config.ScanBatteryCode[battNo - 1] = code;
                            ScanBatteryCodes[battNo - 1] = Config.ScanBatteryCode[battNo - 1];
                            UploadScannData(new Tools.Helper.Models.wcsScannerH()
                            {
                                ScannerCode = code,
                                RecordTime = DateTime.Now,
                                ScannerId = Config.DeviceId,
                            });
                            WriteConfig(Config);
                            scanStatus = 2;
                        }
                    }
                    else
                    {
                        Config.ScanBatteryCodeStatus[battNo - 1] = 3;
                        ScanBatteryCodes[battNo - 1] = Config.ScanBatteryCode[battNo - 1] = "NG";
                        ShowError($"{name}获取条码失败[{code}] {Config.ScanBatteryCode[battNo - 1]} ");
                        UIDataDisplay(ScanTrayBreak, ScanBatteryCodes, Config.ScanBatteryCodeStatus);
                        WriteConfig(Config);
                        scanStatus = 5;
                    }
                }
            }
            if (scanStatus == 2)
            {
                if (Config.OfflineMode)
                {
                    scanStatus = 3;
                    commPLC.Write(new WriteFormat() { Address = scanEndBlock, Value = 1, TypeCode = AddressType.Int16 });
                    Config.ScanBatteryCodeStatus[battNo - 1] = 1;
                    UIDataDisplay(ScanTrayBreak, ScanBatteryCodes, Config.ScanBatteryCodeStatus);
                    WriteConfig(Config);

                    ShowMsg($"{name}校验成功，本地模式");

                }
                else
                {

                    var result = CheckCell(new fmsCheckBattery
                    {
                        BattCode = ScanBatteryCodes[battNo - 1],
                        Operation = Config.Operation
                    });

                    if (result.code == 200)
                    {
                        Config.ScanBatteryCodeStatus[battNo - 1] = 1;
                        UIDataDisplay(ScanTrayBreak, ScanBatteryCodes, Config.ScanBatteryCodeStatus);
                        WriteConfig(Config);
                        scanStatus = 3;
                        ShowMsg($"{name}MES校验成功，msg:{result.msg}");
                    }
                    else
                    {
                        Config.ScanBatteryCodeStatus[battNo - 1] = 4;
                        ScanBatteryCodes[battNo - 1] = Config.ScanBatteryCode[battNo - 1] = "MesNG";
                        UIDataDisplay(ScanTrayBreak, ScanBatteryCodes, Config.ScanBatteryCodeStatus);
                        WriteConfig(Config);
                        scanStatus = 6;
                        ShowError($"{name}MES校验失败，msg:{result.msg}");
                    }
                }
            }
            if (scanStatus == 3)
            {
                commPLC.Write(new WriteFormat() { Address = battcodeBlock, Length = 1, Values = StringToBytes(ScanBatteryCodes[battNo - 1]), TypeCode = AddressType.Byte });
                ShowMsg($"{name}条码写入PLC成功");

                var result = commPLC.Write(new WriteFormat { Address = scanEndBlock, Value = 1 });
                if (result.IsSuccess)
                    ShowMsg($"{name}扫码结束，发送PLC指令成功");
                else
                    ShowError($"{name}扫码结束，发送PLC指令失败");
            }
            if (scanStatus == 5)
            {
                var result = commPLC.Write(new WriteFormat { Address = scanEndBlock, Value = 3 });
                if (result.IsSuccess)
                    ShowMsg($"{name}扫码NG，发送PLC指令成功");
                else
                    ShowError($"{name}扫码NG，发送PLC指令失败");
            }
            if (scanStatus == 6)
            {
                var result = commPLC.Write(new WriteFormat { Address = scanEndBlock, Value = 4 });
                if (result.IsSuccess)
                    ShowMsg($"{name}MES校验NG，发送PLC指令成功");
                else
                    ShowError($"{name}MES校验NG，发送PLC指令失败");
            }
        }
        /// <summary>
        /// 托盘扫码
        /// </summary>
        /// <param name="trayNo">几号盘</param>
        /// <param name="scanStatus">托盘扫码状态</param>
        /// <param name="commScan">扫码枪</param>
        /// <param name="datas">托盘电芯条码</param>
        private void TrayScan(int trayNo, ref int scanStatus, ref RFIDModebusReader commScan, ref List<wcs_stacking_test> datas)
        {
            string name = trayNo == 1 ? "组盘1" : "组盘2";
            string scanEndBlock = trayNo == 1 ? "DB501.30" : "DB501.34";
            string trayCode = string.Empty;
            Tray tray = trayNo == 1 ? TrayBreak1 : TrayBreak2;
            if (scanStatus == 0)
            {
                if (Config.OfflineMode)
                {
                    trayCode = trayNo == 1 ? Config.TrayBatteryCodeOne = "TestCode1" : Config.TrayBatteryCodeTwo = "TestCode2";
                    tray.SetTrayCode(trayCode);
                    scanStatus = 2;
                }
                else
                {
                    if (commScan.Connection(out string msg))
                    {
                        commScan.Init();
                        scanStatus = 1;
                        ShowMsg($"{name}扫码枪开始扫码");
                        commScan.Run();
                    }
                    else
                        ShowMsg(msg);
                }
            }
            if (scanStatus == 1)
            {
                if (commScan.ReadEnd)
                {
                    var code = commScan.Barcode;
                    if (!string.IsNullOrWhiteSpace(code) && !code.Contains("NOREAD") && !code.ToUpper().Contains("NG"))
                    {
                        ShowMsg($"{name}获取条码成功[{code}]");
                        trayCode = trayNo == 1 ? Config.TrayBatteryCodeOne = code : Config.TrayBatteryCodeTwo = code;
                        tray.SetTrayCode(code);
                        WriteConfig(Config);
                        scanStatus = 2;
                    }
                    else
                    {
                        ShowError($"{name}获取条码失败[{code}]");
                        scanStatus = 5;
                    }
                }
            }
            if (scanStatus == 2)
            {
                if (Config.OfflineMode)
                {
                    ShowMsg($"{name}MES校验成功，本地模式");
                    datas = GlobalPara.BaseDA.ClearSTackTest(trayNo, trayCode, Config.ChannelCount);
                    UIDataDisplay(tray, datas);
                    scanStatus = 4;
                }
                else
                {
                    trayCode = trayNo == 1 ? Config.TrayBatteryCodeOne : Config.TrayBatteryCodeTwo;
                    var result = CheckTray(trayCode, MainWindow.Instance.UserName);
                    if (result.code == 200)
                    {
                        ShowMsg($"{name}MES校验成功，msg:{result.msg}");
                        datas = GlobalPara.BaseDA.ClearSTackTest(trayNo, trayCode, Config.ChannelCount);
                        UIDataDisplay(tray, datas);
                        scanStatus = 4;
                    }
                    else
                    {
                        ShowMsg($"{name}MES校验失败，msg:{result.msg},{trayCode}修改异常盘");
                        var result1 = GlobalPara.FMSApi.UpdataTrayInfo(trayCode, 1);
                        scanStatus = 10;
                    }
                }
            }
            if (scanStatus == 4)
            {
                if (commPLC.Write(new WriteFormat { Address = scanEndBlock, Value = 1 }).IsSuccess)
                {
                    ShowMsg($"{name}扫码结束，发送PLC指令成功");
                }
                else
                    ShowError($"{name}扫码结束，发送PLC指令失败");
            }
            if (scanStatus == 5)
            {
                tray.SetReadOnly(false);
                if (commPLC.Write(new WriteFormat { Address = scanEndBlock, Value = 2 }).IsSuccess)
                    ShowMsg($"{name}扫码NG，发送PLC指令成功");
                else
                    ShowError($"{name}扫码NG，发送PLC指令失败");
            }
            if (scanStatus == 10)
            {
                if (commPLC.Write(new WriteFormat { Address = scanEndBlock, Value = 3 }).IsSuccess)
                    ShowMsg($"{name}扫码结束，异常排出");
                else
                    ShowError($"{name}扫码结束，异常排出失败");
            }

        }
        /// <summary>
        /// 组盘结束
        /// </summary>
        /// <param name="trayNo">几号盘</param>
        /// <param name="endTrayStatus">托盘出盘状态</param>
        /// <param name="datas">托盘电芯条码</param>
        private void TrayEnd(int trayNo, ref int endTrayStatus, ref List<wcs_stacking_test> datas)
        {
            string name = trayNo == 1 ? "组盘1" : "组盘2";
            string trayEndBlock = trayNo == 1 ? "DB501.32" : "DB501.36";
            Tray tray = trayNo == 1 ? TrayBreak1 : TrayBreak2;
            string trayCode = trayNo == 1 ? Config.TrayBatteryCodeOne : Config.TrayBatteryCodeTwo;
            if (Config.OfflineMode) trayCode = trayNo == 1 ? "TestCode1" : "TestCode2";
            if (trayNo == 1 && PLCReqTrayError)
            {
                endTrayStatus = 98;
            }
            if (trayNo == 2 && PLCReqTrayTwoError)
            {
                endTrayStatus = 98;
            }
            if (endTrayStatus == 0)
            {
                if (string.IsNullOrWhiteSpace(trayCode))
                    ShowError($"{name}请求组盘结束,当前托盘条码为空！");
                if (Config.OfflineMode)
                {
                    endTrayStatus = 100;
                    ShowMsg($"{name}[{trayCode}]绑盘完成,本地模式");
                }
                else
                {
                    var result = GlobalPara.FMSApi.GetCellListByTrayId(trayCode);
                    if (result.code == 200)
                    {
                        var cells = JsonConvert.DeserializeObject<List<GetCellListByTrayIdData>>(result.data?.ToString()).Select(a => a.Channel + "_" + a.SFC).ToArray();
                        ShowMsg($"{name}[{trayCode}]:电芯条码：\r\n{string.Join("\r\n", cells)}");
                        if (cells.Length != Config.ChannelCount)
                        {
                            ShowError($"{name}[{trayCode}]绑盘失败，绑盘数量[{cells.Length}]不为设定数量[{Config.ChannelCount}]");
                            var updateResult = GlobalPara.FMSApi.UpdataTrayInfo(trayCode, 1);
                            ShowMsg($"{name}[{trayCode}]标记为异常盘{(updateResult.code == 200).GetBoolString()}{updateResult.msg}");
                            endTrayStatus = 99;
                        }
                        else
                        {
                            endTrayStatus = 100;
                            ShowMsg($"{name}[{trayCode}]MES绑盘完成,MES绑盘数量[{cells.Length}]设定数量[{Config.ChannelCount}]");
                        }
                    }
                    else
                    {
                        endTrayStatus = 99;
                        ShowError($"{name}[{trayCode}]获取绑盘数据错误，{result.msg}.{result.code}");
                    }
                }
            }
            if (endTrayStatus == 98)
            {
                if (commPLC.Write(new WriteFormat { Address = trayEndBlock, Value = 2 }).IsSuccess)
                    ShowMsg($"{name}[{trayCode}]组盘失败，PLC异常排出指令回复成功");
                else
                    ShowError($"{name}[{trayCode}]组盘失败，PLC异常排出指令回复失败");
            }
            if (endTrayStatus == 99)
            {
                if (commPLC.Write(new WriteFormat { Address = trayEndBlock, Value = 2 }).IsSuccess)
                    ShowMsg($"{name}[{trayCode}]组盘完成，MES绑盘失败，异常排出发送PLC指令成功");
                else
                    ShowError($"{name}[{trayCode}]组盘完成，MES绑盘失败，异常排出发送PLC指令失败");
            }
            if (endTrayStatus == 100)
            {
                if (commPLC.Write(new WriteFormat { Address = trayEndBlock, Value = 1 }).IsSuccess)
                {
                    var str = trayNo == 1 ? Config.TrayBatteryCodeOne = "" : Config.TrayBatteryCodeTwo = "";
                    tray.SetTrayCode(str);
                    foreach (var item in datas)
                        GlobalPara.BaseDA.AddSTackH(item);
                    datas = GlobalPara.BaseDA.ClearSTackTest(trayNo, Config.ChannelCount);
                    UIDataDisplay(tray, datas);
                    WriteConfig(Config);
                    ShowMsg($"{name}[{trayCode}]组盘完成，MES绑盘成功,发送PLC指令成功");
                }
                else
                    ShowError($"{name}[{trayCode}]组盘完成，MES绑盘成功，发送PLC指令失败");
            }

        }
        #endregion

        #region 清除NG拉带电芯条码
        private void ClearBattCode(object sender, RoutedEventArgs e)
        {
            var num = NGTrayBreak.GetCellNum();
            if (num == 0)
            {
                NGBatteryCodes[0] = NGBatteryCodes[1] = "";
                Config.NGBatteryCodeStatus[0] = Config.NGBatteryCodeStatus[1] = 0;
                UIDataDisplay(NGTrayBreak, NGBatteryCodes, Config.NGBatteryCodeStatus);
                WriteConfig(Config);
                ShowMsg($"成功清除NG拉带全部电芯条码");
            }
            else
            {
                if (NGBatteryCodes[num - 1] == "")
                {
                    GlobalPara.ShowSnackbar("提示", "该电芯条码已清除", true);
                    return;
                }
                NGBatteryCodes[num - 1] = Config.NGBatteryCode[num - 1] = "";
                Config.NGBatteryCodeStatus[num - 1] = 0;
                UIDataDisplay(NGTrayBreak, NGBatteryCodes, Config.NGBatteryCodeStatus);
                JsonHelper.WriteJson(Config, ConfigPath);
                ShowMsg($"清除了NG拉带中第{num}个电芯条码");
            }
        }
        #endregion
        #endregion

        #region 转换 
        public static byte[] StringsToBytes(List<wcs_stacking_test> data)
        {
            var strings = data.Select(x => x.BatteryCode.ToString()).ToArray();
            // 每个字符串占32字节
            int stringLength = 32;
            int totalBytes = strings.Length * stringLength;

            // 创建字节数组
            byte[] bytes = new byte[totalBytes];

            // 将字符串转换为字节数组
            for (int i = 0; i < strings.Length; i++)
            {
                // 确保字符串长度不超过32字节
                string str = strings[i].PadRight(stringLength, ' ');
                // 将字符串转换为UTF-8编码的字节数组
                byte[] strBytes = System.Text.Encoding.UTF8.GetBytes(str);
                // 复制到总字节数组中
                Array.Copy(strBytes, 0, bytes, i * stringLength, stringLength);
            }
            return bytes;
        }
        public static byte[] StringToBytes(string data)
        {
            // 每个字符串占32字节
            int stringLength = 32;
            int totalBytes = stringLength;

            // 创建字节数组
            byte[] bytes = new byte[totalBytes];

            // 确保字符串长度不超过32字节
            string str = data.PadRight(stringLength, ' ');
            // 将字符串转换为UTF-8编码的字节数组
            byte[] strBytes = System.Text.Encoding.UTF8.GetBytes(str);
            // 复制到总字节数组中
            //Array.Copy(strBytes, 0, bytes,  stringLength, stringLength);
            return strBytes;
        }
        public static byte[] StringsToBytes(string[] data)
        {
            // 每个字符串占32字节
            int stringLength = 32;
            int totalBytes = data.Length * stringLength;

            // 创建字节数组
            byte[] bytes = new byte[totalBytes];

            // 将字符串转换为字节数组
            for (int i = 0; i < data.Length; i++)
            {
                // 确保字符串长度不超过32字节
                string str = data[i].PadRight(stringLength, ' ');
                // 将字符串转换为UTF-8编码的字节数组
                byte[] strBytes = System.Text.Encoding.UTF8.GetBytes(str);
                // 复制到总字节数组中
                Array.Copy(strBytes, 0, bytes, i * stringLength, stringLength);
            }
            return bytes;

        }
        #endregion
        #endregion
        #region UI事件 
        private void BtnLog_Click(object sender, RoutedEventArgs e)
        {
            GlobalPara.NavigateViewPara("14", new View.InternalView.LogsConfigData()
            {
                FilePath = "d:/data/device",
            });
        }
        private void BtnConfig_Click(object sender, RoutedEventArgs e)
        {
            GlobalPara.NavigateViewPara("12", new View.InternalView.DeviceConfigData()
            {
                Config = Config,
                FilePath = ConfigPath,
            });
        }
        private void BtnData_Click(object sender, RoutedEventArgs e)
        {
            GlobalPara.NavigateViewPara("11", new View.InternalView.DeviceData
            {
                Dt = GlobalPara.BaseDA.GetDTstackingH("", "", "", ""),
                Dt3 = GlobalPara.BaseDA.GetDTAlarmH(Config.DeviceId, "", "", ""),
                DeviceId = Config.DeviceId
            });
        }

        #endregion


        #region 后台线程 自动切换交接班 上传MES产量


        protected override void BackWork()
        {
            if (config == null) return;
            AutoSwitchShifts(config);
            foreach (var status in GlobalPara.BaseDA.GetSysUploadStatus())
            {
                try
                {
                    if (string.IsNullOrWhiteSpace(status.StartTime) || string.IsNullOrWhiteSpace(status.EndTime)) continue;
                    if (UploadOutputData(DateTime.Parse(status.StartTime), DateTime.Parse(status.EndTime)))
                    {
                        GlobalPara.BaseDA.UpdataLoadOutputStatus(status.ID, 1);
                    }
                }
                catch
                {
                    continue;
                }
            }
        }

        #endregion
        #region MES
        bool UploadOutputData(DateTime startTime, DateTime endTime)
        {
            return false;
        }
        #endregion
    }
}
