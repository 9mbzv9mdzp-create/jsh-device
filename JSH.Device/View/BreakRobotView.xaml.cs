using Controls;
using JSH.Device.Controls;
using LiveCharts.Wpf;
using LiveCharts;
using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Linq;
using System.Runtime.CompilerServices;
using System.Text;
using System.Threading;
using System.Threading.Tasks;
using System.Windows;
using System.Windows.Controls;
using System.Windows.Data;
using System.Windows.Documents;
using System.Windows.Input;
using System.Windows.Media;
using System.Windows.Media.Imaging;
using System.Windows.Navigation;
using System.Windows.Shapes;
using JSH.Device.Configs.RobotConfig;
using JSH.Device.Configs;
using System.IO;
using JSH.Device.Configs.OCVConfig;
using Utility;
using System.Collections.ObjectModel;
using Wpf.Ui.Controls;
using ApiHandle;
using Communication.Base;
using JSH.Device.Tools.ScannerBase;
using DataBase.Entity;
using static JSH.Device.View.HandleOVCView;
using Communication;
using Utility.Extensions;
using Communication.Configs;
using Communication.PLC;
using Helper;
using JSH.Device.Tools.Helper.Models;
using Communication.SerialPortm;
using DocumentFormat.OpenXml.Wordprocessing;
using DocumentFormat.OpenXml.Drawing;
using System.Xml.Linq;
using static System.Runtime.CompilerServices.RuntimeHelpers;
using DocumentFormat.OpenXml.InkML;
using System.IO.Ports;
using System.Windows.Threading;
using Newtonsoft.Json;
using ApiHandle.MiChangeResourceAndProcessLotService;


namespace JSH.Device.View
{
    /// <summary>
    /// BreakRobotView.xaml 的交互逻辑
    /// </summary>
    public partial class BreakRobotView : DeviceControl
    {
        public override string ConfigPath => Directory.GetCurrentDirectory() + @"\JSH_BreakRobot.json";
        #region 字段

        private BreakRobotConfig config;

        /// <summary>
        /// PLC
        /// </summary>
        CommunicationBase commPLC;
        /// <summary>
        /// PLC报警
        /// </summary>
        private List<wcs_alarm_dic> Alarms;
        /// <summary>
        /// PLC自动
        /// </summary>
        private bool pLCAuto;
        /// <summary>
        /// PLC手动
        /// </summary>
        private bool isManual;
        /// <summary>
        /// 托盘扫码流程步
        /// </summary>
        private int[] TrayScanStep = new int[3];
        /// <summary>
        /// 拆组盘完成流程步
        /// </summary>
        private int[] EndTrayStep = new int[3];
        /// <summary>
        /// 托盘1电芯条码
        /// </summary>
        private List<wcs_break_test> TrayOneBatteryCodes;
        /// <summary>
        /// 托盘2电芯条码
        /// </summary>
        private List<wcs_break_test> TrayTwoBatteryCodes;
        /// <summary>
        /// 复测盘电芯条码
        /// </summary>
        private List<wcs_break_test> TrayRetestBatteryCodes;
        /// <summary>
        /// E99拉带电芯条码
        /// </summary>
        private string[] E99BatteryCodes = new string[1];
        /// <summary>
        /// NG拉带电芯条码
        /// </summary>
        private string[] NGBatteryCodes = new string[1];
        /// <summary>
        /// OK缓存位电芯条码
        /// </summary>
        private string[] OKCacheBatteryCodes = new string[2];
        /// <summary>
        /// 复测缓存位电芯条码
        /// </summary>
        private string[] ReCacheBatteryCodes = new string[2];
        /// <summary>
        /// OK拉带电芯条码
        /// </summary>
        private string[] OKBelt1BatteryCodes = new string[2];
        /// <summary>
        /// 机器人夹爪电芯条码
        /// </summary>
        private string[] ClawBatteryCodes = new string[2];
        /// <summary>
        /// 托盘扫码枪1
        /// </summary>
        RFIDModebusReader commTrayScan;
        /// <summary>
        /// 托盘扫码枪2
        /// </summary>
        RFIDModebusReader commTrayScanTwo;
        /// <summary>
        /// 复测托盘扫码枪
        /// </summary>
        RFIDModebusReader commRetestTrayScan;
        /// <summary>
        /// UPS
        /// </summary>
        SerialPortComm commUPS;
        private DateTime LastAutoTime;
        private bool IsResetBind;
        #endregion
        #region 属性
        public BreakRobotConfig Config
        {
            get => config;
            set => SetProperty(ref config, value);
        }
        public bool IsManual { get => isManual; set => SetProperty(ref isManual, value); }
        public int PLCStatus { get; set; } = 0;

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
        /// 请求复测盘扫码
        /// </summary>
        public bool PLCReqRetestTrayScan { get; set; }
        /// <summary>
        /// 托盘1拆盘完成
        /// </summary>
        public bool PLCReqTrayOK { get; set; }
        /// <summary>
        /// 拆盘1异常排出
        /// </summary>
        public bool PLCReqTrayError { get; set; }
        /// <summary>
        /// 托盘2拆盘完成
        /// </summary>
        public bool PLCReqTrayTwoOK { get; set; }
        public bool PLCReqTrayTwoError { get; set; }
        /// <summary>
        /// 复测盘组盘完成
        /// </summary>
        public bool PLCReqRetestTrayOK { get; set; }
        public bool PLCReqTrayRetestError { get; set; }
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

        #endregion 
        public BreakRobotView()
        {
            InitializeComponent();
            if (InDesignMode)
            {
                Config = new BreakRobotConfig();
            }
            Loaded += (s, e) =>
            {
                Config = JsonHelper.ReadJson<BreakRobotConfig>(ConfigPath, true);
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
            if (!GlobalPara.Config.MenuList.Split(',').Contains("2")) return;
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
            if (!ConnectSerial(ref commUPS, Config.UPSConfig)) return false;
            if (!ConnectDevice<SiemensPLC>(ref commPLC, Config.PLCConfig)) return false;
            if (!ConnectRFIDScan(ref commTrayScan, Config.TraycodeReaderConfig)) return false;
            if (!ConnectRFIDScan(ref commTrayScanTwo, Config.TraycodeTwoReaderConfig)) return false;
            if (!ConnectRFIDScan(ref commRetestTrayScan, Config.TraycodeRetestReaderConfig)) return false;
            SystemToPC.SetSignalStatus(2, 1);
            SystemToPC.SetSignalStatus(1, Config.OfflineMode ? 0 : 1);
            commPLC.Write(new WriteFormat() { Address = "DB501.0", Value = 1 });
            ShowMsg("自检成功！");
            return true;
        }
        protected override bool Stop()
        {
            commUPS?.Disconnect();
            commPLC?.Write(new WriteFormat() { Address = "DB501.0", Value = 0 });
            commPLC?.Disconnect();
            commTrayScan?.Disconnection();
            commTrayScanTwo?.Disconnection();
            commRetestTrayScan?.Disconnection();

            SystemToPC.SetAllStatus(0);
            PLCtoPC.SetAllStatus(0);
            PCtoPLC.SetAllStatus(0);
            cahceMsg.Clear();
            ShowError("停止运行！");
            return true;
        }

        protected override void Run()
        {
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
            else
            { LastAutoTime = DateTime.Now; }
            if (IsResetBind)
            {
                if ((Config.ResetStartTime - DateTime.Now).TotalMinutes > Config.ResetTime)
                {
                    ShowMsg($"复测组盘超过设置时间[{Config.ResetTime}分钟]，异常排出");
                    commPLC.Write(new WriteFormat { Address = "DB501.40", Value = 2 });
                    IsResetBind = false;
                }
            }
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
        /// <param name="BreakTests"></param>
        void UIDataDisplay(Tray tray, List<wcs_break_test> BreakTests)
        {
            tray.SetCell(BreakTests);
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
            TrayBreakRetest.SetCell(TrayRetestBatteryCodes);
            UIDataDisplay(ClawTrayBreak, ClawBatteryCodes, Config.ClawBatteryCodeStatus);
            UIDataDisplay(E99TrayBreak, E99BatteryCodes, Config.E99BatteryCodeStatus);
            UIDataDisplay(NGTrayBreak, NGBatteryCodes, Config.NGBatteryCodeStatus);
            UIDataDisplay(OKCacheTrayBreak, OKCacheBatteryCodes, Config.OKCacheBatteryCodeStatus);
            UIDataDisplay(ReCacheTrayBreak, ReCacheBatteryCodes, Config.ReCacheBatteryCodeStatus);
            UIDataDisplay(OKBelt1TrayBreak, OKBelt1BatteryCodes, Config.OKBelt1BatteryCodeStatus);
        }


        /// <summary>
        /// 上爪更改大托盘条码
        /// </summary>
        /// <param name="clawsNo">位置</param>
        /// <param name="channel">通道数</param> 
        /// <param name="position">位置</param>
        /// <param name="tray">托盘</param>
        /// <param name="test">托盘电芯条码</param>
        private void SetUPClawWithTrayCode(int clawsNo, int channel, int position, Tray tray, ref List<wcs_break_test> test)
        {
            var code = test.Where(x => x.ChannelNo == channel).First().BatteryCode;
            GlobalPara.BaseDA.AddBreakH(test.Where(x => x.ChannelNo == channel).First());
            ClawBatteryCodes[clawsNo - 1] = Config.ClawBatteryCode[clawsNo - 1] = code;
            Config.ClawBatteryCodeStatus[clawsNo - 1] = int.Parse(test.Where(x => x.ChannelNo == channel).First().Result);
            test = GlobalPara.BaseDA.ClearOneBreakTest(position, channel, Config.ChannelCount);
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
        private void SetDownClawWithTrayCode(int clawsNo, int channel, int position, Tray tray, ref List<wcs_break_test> test)
        {
            GlobalPara.BaseDA.AddBreakTest(new wcs_break_test
            {
                ID = channel,
                BatteryCode = ClawBatteryCodes[clawsNo - 1],
                ChannelNo = channel,
                TestTime = DateTime.Now,
                TrayCode = tray.GetTrayCode(),
                TrayType = position,
                Result = Config.ClawBatteryCodeStatus[clawsNo - 1].ToString()
            });
            test = GlobalPara.BaseDA.GetBreakTest(test[0].TrayType, test.Count);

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

            data[index] = configdata[index] = "";
            configstatus[index] = 0;

            UIDataDisplay(tray, data, configstatus);
            UIDataDisplay(ClawTrayBreak, ClawBatteryCodes, Config.ClawBatteryCodeStatus);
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
        private void SetDownClawSmallTrayCode(int clawsNo, Tray tray, ref string[] data, ref string[] configdata, ref int[] configstatus)
        {
            int index = clawsNo - 1;
            var code = ClawBatteryCodes[index];
            data[index] = configdata[index] = code;
            configstatus[index] = Config.ClawBatteryCodeStatus[index];

            ClawBatteryCodes[index] = Config.ClawBatteryCode[index] = "";
            Config.ClawBatteryCodeStatus[index] = 0;

            UIDataDisplay(ClawTrayBreak, ClawBatteryCodes, Config.ClawBatteryCodeStatus);
            UIDataDisplay(tray, data, configstatus);
            WriteConfig(Config);
        }
        /// <summary>
        /// 下爪设置小托盘(单个电芯的Tray）电池码
        /// </summary>
        /// <param name="clawsNo">位置</param>
        /// <param name="channel">通道</param>
        /// <param name="tray">托盘</param>
        /// <param name="data">需要更新的条码</param>
        /// <param name="configdata">需要更新的配置文件条码</param>
        /// <param name="configstatus">需要更新的配置文件状态</param>
        private void SetDownClawOneSmallTrayCode(int clawsNo, Tray tray, ref string[] data, ref string[] configdata, ref int[] configstatus)
        {
            int index = clawsNo - 1;
            var code = ClawBatteryCodes[index];
            data[0] = configdata[0] = code;
            configstatus[0] = Config.ClawBatteryCodeStatus[index];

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
                new SignalItem {Id = 1, Title = "上位机启动", Symbol = SymbolRegular.SoundWaveCircle24, Status = 0,SignalType =1 },
                new SignalItem {Id = 2,Title = "托盘扫码完成", Symbol = SymbolRegular.BarcodeScanner24, Status = 0,SignalType =1 },
                new SignalItem {Id = 3,Title = "电芯扫码完成", Symbol = SymbolRegular.BarcodeScanner24, Status = 0,SignalType =1 },
                new SignalItem {Id = 4,Title = "允许上爪", Symbol = SymbolRegular.BarcodeScanner24, Status = 0,SignalType =1 },
                new SignalItem {Id = 5,Title = "允许下爪", Symbol = SymbolRegular.BarcodeScanner24, Status = 0,SignalType =1 },
            };
            PLCtoPC = new ObservableCollection<SignalItem>()
            {
                new SignalItem {Id = 1,  Title = "自动", Symbol = SymbolRegular.Connected16, Status = 0 ,SignalType =2},
                new SignalItem {Id = 2,  Title = "报警", Symbol = SymbolRegular.Warning12, Status = 0,SignalType =2 },
                new SignalItem {Id = 3,  Title="上爪1",Symbol=SymbolRegular.ArrowUp16,Status = 0,SignalType=2},
                new SignalItem {Id = 4,  Title="下爪1",Symbol=SymbolRegular.ArrowDown16,Status = 0,SignalType=2},
                new SignalItem {Id = 5,  Title="上爪2",Symbol=SymbolRegular.ArrowUp16,Status = 0,SignalType=2},
                new SignalItem {Id = 6,  Title="下爪2",Symbol=SymbolRegular.ArrowDown16,Status = 0,SignalType=2},

                new SignalItem {Id = 16, Title="托盘1请求扫码",Symbol=SymbolRegular.BarcodeScanner24,Status = 0,SignalType=2},
                new SignalItem {Id = 17, Title="托盘1拆盘完成",Symbol=SymbolRegular.CheckmarkCircle16,Status = 0,SignalType=2},
                new SignalItem {Id = 18, Title="托盘2请求扫码",Symbol=SymbolRegular.BarcodeScanner24,Status = 0,SignalType=2},
                new SignalItem {Id = 19, Title="托盘2拆盘完成",Symbol=SymbolRegular.CheckmarkCircle16,Status = 0,SignalType=2},
                new SignalItem {Id = 20, Title="复测盘请求扫码",Symbol=SymbolRegular.BarcodeScanner24,Status = 0,SignalType=2},
                new SignalItem {Id = 21, Title="复测盘组盘完成",Symbol=SymbolRegular.CheckmarkCircle16,Status = 0,SignalType=2},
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
            TrayBreakRetest.BtRescan.Click += TrayReScan;

            TrayBreak1.TbTrayCode.KeyDown += TrayOneKeyDown;
            TrayBreak2.TbTrayCode.KeyDown += TrayTwoKeyDown;
            TrayBreakRetest.TbTrayCode.KeyDown += TrayRetestKeyDown;

            ClawTrayBreak.BtClear.Click += ClearBattCode;

            if (InDesignMode) return;
            Config = JsonHelper.ReadJson<BreakRobotConfig>(ConfigPath, true);
            Config.DeviceId = Config.PlcBindId;
            WriteConfig(Config);
            Alarms = GlobalPara.BaseDA.GetAlarms(Config.DeviceId);
            TrayOneBatteryCodes = GlobalPara.BaseDA.GetBreakTest(1, Config.ChannelCount);
            TrayTwoBatteryCodes = GlobalPara.BaseDA.GetBreakTest(2, Config.ChannelCount);
            TrayRetestBatteryCodes = GlobalPara.BaseDA.GetBreakTest(3, Config.ChannelCount);
            GlobalPara.BaseDA.AlarmEndFromStart();
            GlobalPara.BaseDA.ClearBreakH();
            LogName = "拆盘机器人日志";

            TrayBreak1.SetTrayCode(Config.TrayBatteryCodeOne);
            TrayBreak2.SetTrayCode(Config.TrayBatteryCodeTwo);
            TrayBreakRetest.SetTrayCode(Config.TrayBatteryCodeRetest);



            ClawBatteryCodes[0] = Config.ClawBatteryCode[0];
            ClawBatteryCodes[1] = Config.ClawBatteryCode[1];

            E99BatteryCodes[0] = Config.E99BatteryCode[0];

            NGBatteryCodes[0] = Config.NGBatteryCode[0];

            OKCacheBatteryCodes[0] = Config.OKCacheBatteryCode[0];
            OKCacheBatteryCodes[1] = Config.OKCacheBatteryCode[1];

            ReCacheBatteryCodes[0] = Config.ReCacheBatteryCode[0];
            ReCacheBatteryCodes[1] = Config.ReCacheBatteryCode[1];

            OKBelt1BatteryCodes[0] = Config.OKBelt1BatteryCode[0];
            OKBelt1BatteryCodes[1] = Config.OKBelt1BatteryCode[1];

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
                ShowMsg("拆盘1触发重新扫码");
                TrayScanStep[0] = 0;
            }
            else
            if (TrayScanStep[1] == 5)
            {
                ShowMsg("拆盘2触发重新扫码");
                TrayScanStep[1] = 0;
            }
            else
            if (TrayScanStep[2] == 5)
            {
                ShowMsg("复测盘触发重新扫码");
                TrayScanStep[2] = 0;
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
        public void TrayRetestKeyDown(object sender, KeyEventArgs e)
        {
            if (e.Key == Key.Enter)
            {
                if (TrayScanStep[2] != 5)
                    return;
                if (TrayBreakRetest.GetTrayCode().Length < 15)
                {
                    ShowError($"{TrayBreakRetest.TrayTitle}输入的条码不合法，请重新输入");
                    return;
                }
                Config.TrayBatteryCodeRetest = TrayBreakRetest.GetTrayCode();
                ShowMsg($"手动补码：{Config.TrayBatteryCodeRetest}");
                WriteConfig(Config);
                TrayScanStep[2] = 2;
                TrayBreakRetest.SetReadOnly(true);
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
            var readPlcToPcResult = commPLC.Read(new ReadFormat() { Address = "DB500.0", Length = 21, TypeCode = AddressType.Int16 });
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
            PLCReqTrayScan = plcValues[15] == 1;
            PLCReqTrayOK = plcValues[16] == 1;
            PLCReqTrayError = plcValues[16] == 2;

            PLCReqTrayTwoScan = plcValues[17] == 1;
            PLCReqTrayTwoOK = plcValues[18] == 1;
            PLCReqTrayTwoError = plcValues[18] == 2;

            PLCReqRetestTrayScan = plcValues[19] == 1;
            PLCReqRetestTrayOK = plcValues[20] == 1;
            PLCReqTrayRetestError = plcValues[20] == 2;

            for (int i = 1; i <= plcValues.Length; i++)
            {
                if (i > 6 && i < 15) continue;
                PLCtoPC.SetSignalStatus(i, plcValues[i - 1] > 2 ? plcValues[i - 1] > 0 ? 1 : 0 : plcValues[i - 1]);
            }
            var readPcToPlcResult = commPLC.Read(new ReadFormat() { Address = "DB501.0", Length = 7, TypeCode = AddressType.Int16 });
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
            #region 拆盘扫码请求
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
            #region 复测盘请求扫码
            if (PLCReqRetestTrayScan)
            {
                if (TrayScanStep[2] == 0)
                {
                    if (Config.OfflineMode && commRetestTrayScan == null)
                    {
                        var code = "TestCode3";
                        TrayBreakRetest.SetTrayCode(code);
                        Config.TrayBatteryCodeRetest = code;
                        WriteConfig(Config);
                        TrayScanStep[2] = 2;
                    }
                    else
                    {
                        if (commRetestTrayScan.Connection(out string msg))
                        {
                            commRetestTrayScan.Init();
                            TrayScanStep[2] = 1;
                            ShowMsg("复测盘扫码枪开始扫码");
                            commRetestTrayScan.Run();
                        }
                    }
                }
                if (TrayScanStep[2] == 1)
                {
                    if (commRetestTrayScan.ReadEnd)
                    {
                        var code = commRetestTrayScan.Barcode;
                        if (!string.IsNullOrWhiteSpace(code) && !code.Contains("NOREAD") && !code.ToUpper().Contains("NG"))
                        {
                            ShowMsg($"复测盘获取条码成功[{code}]");
                            TrayBreakRetest.SetTrayCode(code);
                            Config.TrayBatteryCodeRetest = code;
                            WriteConfig(Config);
                            TrayScanStep[2] = 2;
                        }
                        else
                        {
                            ShowError($"复测盘获取条码失败[{code}]");
                            TrayScanStep[2] = 5;
                        }
                    }
                }
                if (TrayScanStep[2] == 2)
                {
                    if (Config.OfflineMode)
                    {
                        TrayScanStep[2] = 3;
                    }
                    else
                    {
                        //托盘校验
                        var result = CheckTray(TrayBreakRetest.GetTrayCode());
                        if (result.code == 200)
                        {
                            TrayRetestBatteryCodes = GlobalPara.BaseDA.AddBraekTrayCode(3, TrayBreakRetest.GetTrayCode(), Config.ChannelCount);
                            ShowMsg($"复测盘校验成功,msg:{result.msg}");
                            TrayScanStep[2] = 3;
                        }
                        else
                        {
                            ShowError($"复测盘{TrayBreakRetest.GetTrayCode()}校验失败,msg:{result.msg}，修改异常盘");
                            var result1 = GlobalPara.FMSApi.UpdataTrayInfo(TrayBreakRetest.GetTrayCode(), 1);
                            TrayScanStep[2] = 10;
                        }
                    }
                }

                if (TrayScanStep[2] == 3)
                {
                    if (commPLC.Write(new WriteFormat { Address = "DB504.192", Length = 1, Values = StringsToBytes(new string[] { TrayBreakRetest.GetTrayCode() }), TypeCode = AddressType.Byte }).IsSuccess)
                    {
                        TrayScanStep[2] = 4;
                        ShowMsg($"复测盘发送托盘条码至PLC成功");
                    }
                    else
                        ShowError($"复测盘发送托盘条码至PLC失败");
                }
                if (TrayScanStep[2] == 4)
                {
                    if (commPLC.Write(new WriteFormat { Address = "DB501.38", Value = 1 }).IsSuccess)
                        ShowMsg($"复测盘扫码结束，发送PLC指令成功");
                    else
                        ShowError($"复测盘扫码结束，发送PLC指令失败");
                }
                if (TrayScanStep[2] == 5)
                {
                    TrayBreakRetest.SetReadOnly(false);
                    if (commPLC.Write(new WriteFormat { Address = "DB501.38", Value = 2 }).IsSuccess)
                        ShowMsg($"复测盘扫码NG，发送PLC指令成功");
                    else
                        ShowError($"复测盘扫码NG，发送PLC指令失败");
                }
                if (TrayScanStep[2] == 10)
                {
                    if (commPLC.Write(new WriteFormat { Address = "DB501.38", Value = 3 }).IsSuccess)
                        ShowMsg($"复测盘扫码结束，异常排出");
                    else
                        ShowError($"复测盘扫码结束，异常排出");
                }
            }
            #endregion
            #region 拆盘完成请求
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
            #region 复测盘组盘完成
            if (PLCReqRetestTrayOK || PLCReqTrayRetestError)
            {
                if (PLCReqTrayRetestError)
                {
                    EndTrayStep[2] = 98;
                }
                if (EndTrayStep[2] == 0)
                {
                    if (string.IsNullOrWhiteSpace(TrayBreakRetest.GetTrayCode()))
                        ShowError($"复测盘组盘完成,当前托盘条码为空！");
                    if (Config.OfflineMode)
                    {
                        EndTrayStep[2] = 100;
                    }
                    else
                    {

                        var result = GlobalPara.FMSApi.GetTrayInfo(TrayBreakRetest.GetTrayCode());
                        if (result.code == 200)
                        {
                            var cells = JsonConvert.DeserializeObject<List<SysTrayBattTable>>(result.data?.ToString());
                            if (cells.Count == 36)
                            {
                                EndTrayStep[2] = 100;
                                ShowMsg($"复测盘[{TrayBreakRetest.GetTrayCode()}]MES为满盘，msg:{result.msg}");
                            }
                            else
                            {

                                EndTrayStep[2] = 99;
                                var result1 = GlobalPara.FMSApi.UpdataTrayInfo(TrayBreakRetest.GetTrayCode(), 1);
                                ShowError($"复测盘[{TrayBreakRetest.GetTrayCode()}]MES不为满盘，msg:{result.msg}");
                            }
                        }
                        else
                        {
                            EndTrayStep[2] = 99;
                            var result1 = GlobalPara.FMSApi.UpdataTrayInfo(TrayBreakRetest.GetTrayCode(), 1);
                            ShowError($"复测盘[{TrayBreakRetest.GetTrayCode()}]获取MES异常，msg:{result.msg}");
                        }
                    }
                }
                if (EndTrayStep[2] == 98)
                {
                    if (commPLC.Write(new WriteFormat { Address = "DB501.40", Value = 2 }).IsSuccess)
                        ShowMsg($"复测盘组盘失败，PLC异常排出指令回复成功");
                    else
                        ShowError($"复测盘组盘失败，PLC异常排出指令回复失败");
                }
                if (EndTrayStep[2] == 99)
                {
                    if (commPLC.Write(new WriteFormat { Address = "DB501.40", Value = 2 }).IsSuccess)
                        ShowMsg($"复测盘[{TrayBreakRetest.GetTrayCode()}]，异常排出发送PLC指令成功");
                    else
                        ShowError($"复测盘[{TrayBreakRetest.GetTrayCode()}]，异常排出发送PLC指令失败");
                }
                if (EndTrayStep[2] == 100)
                {
                    if (commPLC.Write(new WriteFormat { Address = "DB501.40", Value = 1 }).IsSuccess)
                    {
                        Config.TrayBatteryCodeRetest = "";
                        TrayBreakRetest.SetTrayCode(Config.TrayBatteryCodeRetest);
                        foreach (var item in TrayRetestBatteryCodes)
                            GlobalPara.BaseDA.AddBreakH(item);
                        TrayRetestBatteryCodes = GlobalPara.BaseDA.ClearBreakTest(3, Config.ChannelCount);
                        UIDataDisplay(TrayBreakRetest, TrayRetestBatteryCodes);
                        WriteConfig(Config);
                        ShowMsg($"复测盘组盘完成，允许出盘发送PLC指令成功");
                    }
                    else
                        ShowError($"复测盘组盘完成，允许出盘发送PLC指令失败");
                }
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

        }
        #region FMS
        /// <summary>
        /// 多电芯解绑
        /// </summary>
        /// <param name="tests"></param>
        /// <param name="tray"></param>
        /// <returns></returns>
        public ApiResult UnBindTaryToFMS(List<wcs_break_test> tests, string TrayCode)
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
            return GlobalPara.FMSApi.UnBindMultiCellWithTray(new fmsMultiCellWithTray
            {
                tray_code = TrayCode,
                cellAndChannelList = data,
                CreateName = MainWindow.Instance.UserName,
                ModifyName = MainWindow.Instance.UserName
            });
        }
        /// <summary>
        /// 单电芯解绑
        /// </summary>
        /// <param name="test"></param>
        /// <param name="tray"></param>
        /// <returns></returns>
        public ApiResult UnBindOneTaryToFMS(wcs_break_test test, string TrayCode)
        {
            List<CellAndChannel> data = new List<CellAndChannel>();
            data.Add(new CellAndChannel
            {
                batt_code = test.BatteryCode,
                channel = test.ChannelNo
            });
            return GlobalPara.FMSApi.UnBindMultiCellWithTray(new fmsMultiCellWithTray
            {
                tray_code = TrayCode,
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
        public ApiResult BindOneCellToTray(wcs_break_test test, Tray tray)
        {
            List<CellAndChannel> data = new List<CellAndChannel>();
            data.Add(new CellAndChannel
            {
                batt_code = test.BatteryCode,
                channel = test.ChannelNo
            });
            return GlobalPara.FMSApi.BindAllCellWithTray(new fmsMultiCellWithTray
            {
                tray_code = tray.GetTrayCode(),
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
        public ApiResult CheckTray(string traycode)
        {
            return GlobalPara.FMSApi.CheckTray(new fmsCheckTray { TrayCode = traycode, CreateName = MainWindow.Instance.UserName });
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
            bool mesresult = true;
            if (!string.IsNullOrWhiteSpace(ClawBatteryCodes[clawsNo - 1]))
            {
                ShowError($"[{name}]夹爪存在电芯条码[{ClawBatteryCodes[clawsNo - 1]}]，禁止上爪！");
                return;
            }
            if (position == 1)//拆1
            {
                if (channel > 0 && channel <= Config.ChannelCount)
                {

                    if (!Config.OfflineMode && !string.IsNullOrWhiteSpace(TrayOneBatteryCodes[channel - 1].BatteryCode))
                    {
                        var fmsresult = UnBindOneTaryToFMS(new wcs_break_test { BatteryCode = TrayOneBatteryCodes[channel - 1].BatteryCode, ChannelNo = channel }, TrayBreak1.GetTrayCode());
                        if (fmsresult.code == 200)
                        {
                            mesresult = true;
                            ShowMsg($"{name}拆盘1解绑成功,通道{channel},条码{TrayOneBatteryCodes[channel - 1].BatteryCode}");
                        }
                        else
                        {
                            mesresult = false;
                            ShowError($"{name}拆盘1解绑失败,msg:{fmsresult.msg},通道{channel},条码{TrayOneBatteryCodes[channel - 1].BatteryCode}");
                        }
                    }
                    if (mesresult)
                    {
                        if (string.IsNullOrWhiteSpace(ClawBatteryCodes[clawsNo - 1]))
                        {
                            SetUPClawWithTrayCode(clawsNo, channel, 1, TrayBreak1, ref TrayOneBatteryCodes);
                            ShowMsg($"{name}拆盘1上爪成功，通道{channel},条码{ClawBatteryCodes[clawsNo - 1]}");
                        }
                        else
                        {
                            ShowMsg($"{name}拆盘1重复上爪，通道{channel}");
                        }
                    }
                }
                else
                    ShowError($"{name}拆盘1上爪失败，通道{channel}不存在");
            }
            else if (position == 2)//拆2
            {
                if (channel > 0 && channel <= Config.ChannelCount)
                {
                    if (!Config.OfflineMode && !string.IsNullOrWhiteSpace(TrayTwoBatteryCodes[channel - 1].BatteryCode))
                    {
                        var fmsresult = UnBindOneTaryToFMS(new wcs_break_test { BatteryCode = TrayTwoBatteryCodes[channel - 1].BatteryCode, ChannelNo = channel }, TrayBreak2.GetTrayCode());
                        if (fmsresult.code == 200)
                        {
                            mesresult = true;
                            ShowMsg($"{name}拆盘2解绑成功,通道{channel},条码{TrayTwoBatteryCodes[channel - 1].BatteryCode}");
                        }
                        else
                        {
                            mesresult = false;
                            ShowError($"{name}拆盘2解绑失败,msg:{fmsresult.msg},通道{channel},条码{TrayTwoBatteryCodes[channel - 1].BatteryCode}");
                        }
                    }
                    if (mesresult)
                    {
                        if (string.IsNullOrWhiteSpace(ClawBatteryCodes[clawsNo - 1]))
                        {
                            SetUPClawWithTrayCode(clawsNo, channel, 2, TrayBreak2, ref TrayTwoBatteryCodes);
                            ShowMsg($"{name}拆盘2上爪成功，通道{channel},条码{ClawBatteryCodes[clawsNo - 1]}");
                        }
                        else
                        {
                            ShowMsg($"{name}拆盘2重复上爪，通道{channel}");
                        }
                    }
                }
                else
                    ShowError($"{name}拆盘2上爪失败，通道{channel}不存在");
            }
            else if (position == 5)
            {
                if (channel > 0 && channel <= 2)
                {
                    SetUPClawSmallTrayCode(channel, ReCacheTrayBreak, ref ReCacheBatteryCodes, ref Config.ReCacheBatteryCode, ref Config.ReCacheBatteryCodeStatus);
                    ShowMsg($"{name}复测缓存位上爪成功，通道{channel},条码{ClawBatteryCodes[clawsNo - 1]}");
                }
                else if (channel > 10 && channel <= 12)
                {
                    SetUPClawSmallTrayCode(channel % 10, OKCacheTrayBreak, ref OKCacheBatteryCodes, ref Config.OKCacheBatteryCode, ref Config.OKCacheBatteryCodeStatus);
                    ShowMsg($"{name}OK缓存位上爪成功，通道{channel % 10},条码{ClawBatteryCodes[clawsNo - 1]}");
                }
                else
                    ShowError($"{name}上爪失败，通道{channel}不存在");
            }
            else
            {
                ShowError($"{name}上爪失败，位置{position}不存在");
            }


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
            bool mesresult = true;
            int ppm = 0;
            if (position == 1)
            {

            }
            else if (position == 2)
            {

            }
            else if (position == 3)
            {
                if (channel > 0 && channel <= Config.ChannelCount)
                {
                    if (!Config.OfflineMode)
                    {
                        var fmsresult = BindOneCellToTray(new wcs_break_test { BatteryCode = ClawBatteryCodes[clawsNo - 1], ChannelNo = channel }, TrayBreakRetest);
                        if (fmsresult.code == 200)
                        {
                            if (TrayRetestBatteryCodes.Select(x => !string.IsNullOrWhiteSpace(x.BatteryCode) & x.Result != "0").Count() == 1)
                            {
                                Config.ResetStartTime = DateTime.Now;
                                IsResetBind = true;
                            }
                            mesresult = true;
                            ShowMsg($"{name}复测盘绑盘成功,通道{channel},条码{ClawBatteryCodes[clawsNo - 1]}");
                        }
                        else
                        {
                            mesresult = false;
                            ShowError($"{name}复测盘绑盘失败,msg:{fmsresult.msg},通道{channel},条码{ClawBatteryCodes[clawsNo - 1]}");
                        }
                    }
                    if (mesresult)
                    {
                        if (!string.IsNullOrWhiteSpace(ClawBatteryCodes[clawsNo - 1]))
                        {
                            ppm++;
                            result = Config.ClawBatteryCodeStatus[clawsNo - 1];
                            ShowMsg($"{name}复测盘请求下爪，通道{channel},条码{ClawBatteryCodes[clawsNo - 1]}");
                            SetDownClawWithTrayCode(clawsNo, channel, position, TrayBreakRetest, ref TrayRetestBatteryCodes);
                        }
                        else
                        {
                            ShowMsg($"{name}复测盘重复下爪，通道{channel}");
                        }
                    }
                }
                else
                    ShowError($"{name}复测盘下爪失败，通道{channel}不存在");
            }
            else if (position == 4)
            {

            }
            else if (position == 5)
            {
                if (channel > 0 && channel <= 2)
                {

                    if (!string.IsNullOrWhiteSpace(ClawBatteryCodes[clawsNo - 1]))
                    {
                        ppm++;
                        result = Config.ClawBatteryCodeStatus[clawsNo - 1];
                        ShowMsg($"{name}复测缓存位下爪成功,通道{channel},条码{ClawBatteryCodes[clawsNo - 1]}");
                        SetDownClawSmallTrayCode(channel, ReCacheTrayBreak, ref ReCacheBatteryCodes, ref Config.ReCacheBatteryCode, ref Config.ReCacheBatteryCodeStatus);
                    }
                    else
                    {
                        ShowMsg($"{name}复测缓存位重复下爪,通道{channel}");
                    }
                }
                else if (channel > 10 && channel <= 12)
                {
                    if (!string.IsNullOrWhiteSpace(ClawBatteryCodes[clawsNo - 1]))
                    {
                        ppm++;
                        result = Config.ClawBatteryCodeStatus[clawsNo - 1];
                        ShowMsg($"{name}OK缓存位下爪成功,通道{channel % 10},条码{ClawBatteryCodes[clawsNo - 1]}");
                        SetDownClawSmallTrayCode(channel % 10, OKCacheTrayBreak, ref OKCacheBatteryCodes, ref Config.OKCacheBatteryCode, ref Config.OKCacheBatteryCodeStatus);
                    }
                    else
                    {
                        ShowMsg($"{name}OK缓存位重复下爪,通道{channel % 10}");
                    }
                }
                else
                    ShowError($"{name}下爪失败，通道{channel}不存在");
            }
            else if (position == 6)
            {
                if (channel > 0 && channel <= 2)
                {
                    if (!string.IsNullOrWhiteSpace(ClawBatteryCodes[clawsNo - 1]))
                    {
                        ppm++;
                        result = Config.ClawBatteryCodeStatus[clawsNo - 1];
                        ShowMsg($"{name}NG拉带下爪成功,通道{channel},条码{ClawBatteryCodes[clawsNo - 1]}");
                        SetDownClawOneSmallTrayCode(clawsNo, NGTrayBreak, ref NGBatteryCodes, ref Config.NGBatteryCode, ref Config.NGBatteryCodeStatus);
                    }
                    else
                    {
                        ShowMsg($"{name}NG拉带重复下爪,通道{channel}");
                    }
                }
                else if (channel > 10 && channel <= 12)
                {
                    if (!string.IsNullOrWhiteSpace(ClawBatteryCodes[clawsNo - 1]))
                    {
                        ppm++;
                        result = Config.ClawBatteryCodeStatus[clawsNo - 1];
                        ShowMsg($"{name}E99拉带下爪成功,通道{channel % 10},条码{ClawBatteryCodes[clawsNo - 1]}");
                        SetDownClawOneSmallTrayCode(clawsNo, E99TrayBreak, ref E99BatteryCodes, ref Config.E99BatteryCode, ref Config.E99BatteryCodeStatus);
                    }
                    else
                    {
                        ShowMsg($"{name}E99拉带重复下爪,通道{channel % 10}");
                    }
                }
                else
                    ShowError($"{name}下爪失败，通道{channel}不存在");
            }
            else if (position == 7)
            {
                if (channel > 0 && channel <= 2)
                {
                    if (!string.IsNullOrWhiteSpace(ClawBatteryCodes[clawsNo - 1]))
                    {
                        ppm++;
                        result = Config.ClawBatteryCodeStatus[clawsNo - 1];
                        ShowMsg($"{name}OK拉带下爪成功,通道{channel},条码{ClawBatteryCodes[clawsNo - 1]}");
                        SetDownClawSmallTrayCode(clawsNo, OKBelt1TrayBreak, ref OKBelt1BatteryCodes, ref Config.OKBelt1BatteryCode, ref Config.OKBelt1BatteryCodeStatus);
                    }
                    else
                    {
                        ShowMsg($"{name}OK拉带重复下爪,通道{channel}");
                    }
                }
                else
                    ShowError($"{name}OK拉带下爪失败，通道{channel}不存在");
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
        /// <summary>
        /// 拆盘完成
        /// </summary>
        /// <param name="trayNo">几号盘</param>
        /// <param name="endTrayStatus">流程步</param>
        /// <param name="datas">电芯条码</param>
        private void TrayEnd(int trayNo, ref int endTrayStatus, ref List<wcs_break_test> datas)
        {
            string name = trayNo == 1 ? "拆盘1" : "拆盘2";
            string trayEndBlock = trayNo == 1 ? "DB501.32" : "DB501.36";
            Tray tray = trayNo == 1 ? TrayBreak1 : TrayBreak2;
            string trayCode = trayNo == 1 ? Config.TrayBatteryCodeOne : Config.TrayBatteryCodeTwo;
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
                if (Config.OfflineMode)
                {
                    endTrayStatus = 100;
                    ShowMsg($"{name}[{trayCode}]拆盘完成,本地模式");
                }
                else
                {
                    var result = GlobalPara.FMSApi.GetTrayInfo(trayCode);
                    if (result.code == 200)
                    {
                        var cells = JsonConvert.DeserializeObject<List<SysTrayBattTable>>(result.data?.ToString());
                        if (cells.Count > 0)
                        {
                            endTrayStatus = 99;
                            ShowMsg($"{name}[{trayCode}]MES不为空盘，msg:{result.msg}");
                            var result1 = GlobalPara.FMSApi.UpdataTrayInfo(trayCode, 1);
                        }
                        else
                        {
                            endTrayStatus = 100;
                        }
                    }
                    else
                    {
                        var result1 = GlobalPara.FMSApi.UpdataTrayInfo(trayCode, 1);
                        endTrayStatus = 99;
                        ShowError($"{name}[{trayCode}]获取MES异常，msg:{result.msg}");
                    }
                }
            }
            if (endTrayStatus == 98)
            {
                if (commPLC.Write(new WriteFormat { Address = trayEndBlock, Value = 2 }).IsSuccess)
                    ShowMsg($"{name}[{trayCode}]拆盘失败，PLC异常排出指令回复成功");
                else
                    ShowError($"{name}[{trayCode}]拆盘失败，PLC异常排出指令回复失败");
            }
            if (endTrayStatus == 99)
            {
                if (commPLC.Write(new WriteFormat { Address = trayEndBlock, Value = 2 }).IsSuccess)
                    ShowMsg($"{name}[{trayCode}]异常排出，发送PLC指令成功");
                else
                    ShowError($"{name}[{trayCode}异常排出，发送PLC指令失败");
            }
            if (endTrayStatus == 100)
            {
                if (commPLC.Write(new WriteFormat { Address = trayEndBlock, Value = 1 }).IsSuccess)
                {
                    var str = trayNo == 1 ? Config.TrayBatteryCodeOne = "" : Config.TrayBatteryCodeTwo = "";
                    tray.SetTrayCode(str);
                    WriteConfig(Config);
                    ShowMsg($"{name}[{trayCode}]允许出盘，发送PLC指令成功");
                }
                else
                    ShowError($"{name}[{trayCode}]允许出盘，发送PLC指令失败");
            }


        }
        /// <summary>
        /// 拆盘扫码
        /// </summary>
        /// <param name="trayNo">几号盘</param>
        /// <param name="scanStatus">扫码流程步</param>
        /// <param name="commScan">扫码枪</param>
        /// <param name="datas">电芯条码</param>
        private void TrayScan(int trayNo, ref int scanStatus, ref RFIDModebusReader commScan, ref List<wcs_break_test> datas)
        {
            string name = trayNo == 1 ? "拆盘1" : "拆盘2";
            string traycodeBlock = trayNo == 1 ? "DB504.128" : "DB504.160";
            string batttypeBlock = trayNo == 1 ? "DB501.64" : "DB501.192";
            string battcodeBlock = trayNo == 1 ? "DB504.256" : "DB504.2304";
            string scanEndBlock = trayNo == 1 ? "DB501.30" : "DB501.34";
            string trayCode = string.Empty;
            Tray tray = trayNo == 1 ? TrayBreak1 : TrayBreak2;
            if (scanStatus == 0)
            {
                if (Config.OfflineMode && commScan == null)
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
                        var str = trayNo == 1 ? Config.TrayBatteryCodeOne = code : Config.TrayBatteryCodeTwo = code;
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
                    for (int i = 0; i < Config.ChannelCount; i++)
                    {
                        var testbatt = new wcs_break_test
                        {
                            ID = i + 1,
                            BatteryCode = "testcode" + DateTime.Now.ToString("yyyyMMddHHmm") + (i + 1),
                            ChannelNo = i + 1,
                            TestTime = DateTime.Now,
                            TrayCode = tray.GetTrayCode(),
                            TrayType = trayNo
                        };
                        if (testbatt.ChannelNo <= 12)
                        {
                            if (i % 2 == 0)
                                testbatt.Result = "1";
                            else
                                testbatt.Result = "2";
                        }
                        else if (testbatt.ChannelNo > 12 && testbatt.ChannelNo <= 24)
                        {
                            if (i % 2 == 0)
                                testbatt.Result = "5";
                            else
                                testbatt.Result = "6";
                        }
                        else if (testbatt.ChannelNo > 24 && testbatt.ChannelNo <= 36)
                        {
                            if (i % 2 == 0)
                                testbatt.Result = "1";
                            else
                                testbatt.Result = "2";
                        }
                        datas[i] = testbatt;
                    }
                    foreach (var item in datas)
                    {
                        GlobalPara.BaseDA.AddBreakTest(item);
                    }
                    UIDataDisplay(tray, datas);
                    scanStatus = 3;
                }
                else
                {
                    var result = GlobalPara.FMSApi.GetCellTestResultByTrayld_MES(new fmsCellTestResult { Tray_code = tray.GetTrayCode(), Operation = Config.Operation });
                    if (result.code == 200)
                    {
                        var cells = JsonConvert.DeserializeObject<List<SysTrayBattTable>>(result.data?.ToString());
                        for (int i = 0; i < cells.Count; i++)
                        {
                            var testcell = new wcs_break_test
                            {
                                ID = i + 1,
                                BatteryCode = cells[i].SFC,
                                ChannelNo = cells[i].Channel,
                                TrayCode = tray.GetTrayCode(),
                                TrayType = trayNo,
                                Result = cells[i].Results == "0" ? "1" : "6",
                                TestTime = DateTime.Now
                            };
                            datas[testcell.ChannelNo - 1] = testcell;
                        }
                        foreach (var item in datas)
                        {
                            GlobalPara.BaseDA.AddBreakTest(item);
                        }
                        UIDataDisplay(tray, datas);
                        if (datas.Where(x => x.Result == "1").Count() == 0)
                        {
                            ShowMsg($"托盘[{tray.GetTrayCode()}]中无OK电芯，修改异常盘");
                            var result1 = GlobalPara.FMSApi.UpdataTrayInfo(tray.GetTrayCode(), 1);
                            scanStatus = 10;
                        }
                        else
                        {
                            scanStatus = 3;
                        }
                    }
                    else
                    {
                        ShowError($"{tray.GetTrayCode()}获取托盘信息失败，msg:{result.msg}，修改异常盘");
                        var result1 = GlobalPara.FMSApi.UpdataTrayInfo(tray.GetTrayCode(), 1);
                        scanStatus = 10;
                    }
                }
            }
            if (scanStatus == 3)
            {
                if (commPLC.Write(new WriteFormat { Address = traycodeBlock, Length = 1, Values = StringsToBytes(new string[] { tray.GetTrayCode() }), TypeCode = AddressType.Byte }).IsSuccess)
                    ShowMsg($"{name}发送托盘条码至PLC成功");
                else
                    ShowError($"{name}发送托盘条码至PLC失败");

                if (commPLC.Write(new WriteFormat { Address = batttypeBlock, Length = 36, Value = 1, Values = datas.Select(x => (short)int.Parse(x.Result)).ToArray(), TypeCode = AddressType.Int16 }).IsSuccess)
                    ShowMsg($"{name}发送电芯类型至PLC成功");
                else
                    ShowError($"{name}发送电芯类型至PLC失败");

                if (commPLC.Write(new WriteFormat { Address = battcodeBlock, Length = 36, Values = StringsToBytes(datas), TypeCode = AddressType.Byte }).IsSuccess)
                    ShowMsg($"{name}发送电芯条码至PLC成功");
                else
                    ShowError($"{name}发送电芯条码至PLC失败");
                scanStatus = 4;
            }
            if (scanStatus == 4)
            {
                if (commPLC.Write(new WriteFormat { Address = scanEndBlock, Value = 1 }).IsSuccess)
                    ShowMsg($"{name}扫码结束，发送PLC指令成功");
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
                    ShowError($"{name}扫码结束，异常排出");
            }
        }

        private void ClearBattCode(object sender, RoutedEventArgs e)
        {
            var num = ClawTrayBreak.GetCellNum();
            if (num == 0)
            {
                ClawBatteryCodes[0] = ClawBatteryCodes[1] = "";
                Config.ClawBatteryCodeStatus[0] = Config.ClawBatteryCodeStatus[1] = 0;
                UIDataDisplay(ClawTrayBreak, ClawBatteryCodes, Config.ClawBatteryCodeStatus);
                WriteConfig(Config);
                ShowMsg($"成功清除夹爪全部电芯条码");
            }
            else
            {
                if (ClawBatteryCodes[num - 1] == "")
                {
                    GlobalPara.ShowSnackbar("提示", "该电芯条码已清除", true);
                    return;
                }
                ClawBatteryCodes[num - 1] = Config.ClawBatteryCode[num - 1] = "";
                Config.ClawBatteryCodeStatus[num - 1] = 0;
                UIDataDisplay(ClawTrayBreak, ClawBatteryCodes, Config.ClawBatteryCodeStatus);
                JsonHelper.WriteJson(Config, ConfigPath);
                ShowMsg($"清除了夹爪中第{num}个电芯条码");
            }
        }
        #endregion
        #region 位数转换

        /// <summary>
        /// 将整型值解析为布尔数组，表示每个位的值。
        /// </summary>
        /// <param name="value">PLC返回的整型值。</param>
        /// <param name="bitCount">要解析的位数（默认为32位）。</param>
        /// <returns>布尔数组，表示每个位的值。</returns>
        public static bool[] GetBits(int value, int bitCount = 32)
        {
            if (bitCount < 1 || bitCount > 32)
                throw new ArgumentOutOfRangeException(nameof(bitCount), "位数必须在1到32之间。");

            var bits = new bool[bitCount];
            for (int i = 0; i < bitCount; i++)
            {
                bits[i] = (value & (1 << i)) != 0;
            }
            return bits;
        }
        /// <summary>
        /// 从双字节整型值中提取指定位的信息。
        /// </summary>
        /// <param name="value">PLC返回的整型值。</param>
        /// <param name="bitIndex">要获取的位的索引（0表示最低位）。</param>
        /// <returns>返回指定位的布尔值（true表示该位为1，false表示该位为0）。</returns>
        public bool GetBitValue(int value, int bitIndex)
        {
            if (bitIndex < 0 || bitIndex >= 32)
                throw new ArgumentOutOfRangeException(nameof(bitIndex), "位索引必须在0到31之间。");

            return (value & (1 << bitIndex)) != 0;
        }
        /// <summary>
        /// 从单字节（short）值中提取指定位的信息。
        /// </summary>
        /// <param name="value">short 类型的整型值。</param>
        /// <param name="bitIndex">要获取的位的索引（0表示最低位）。</param>
        /// <returns>返回指定位的布尔值（true 表示该位为 1，false 表示该位为 0）。</returns>
        public static bool GetBitValue(short value, int bitIndex)
        {
            if (bitIndex < 0 || bitIndex >= 16)
                throw new ArgumentOutOfRangeException(nameof(bitIndex), "位索引必须在 0 到 15 之间。");
            return (value & (1 << bitIndex)) != 0;
        }
        public static byte[] StringsToBytes(List<wcs_break_test> data)
        {
            var strings = data.Select(x => x.BatteryCode.ToString()).ToArray();
            int stringLength = 32;
            byte[] bytes = new byte[strings.Length * stringLength];
            for (int i = 0; i < strings.Length; i++)
            {
                // 确保字符串长度不超过32字节
                string str = strings[i].PadRight(stringLength, ' ');
                // 将字符串转换为UTF-8编码的字节数组
                byte[] strBytes = Encoding.UTF8.GetBytes(str);
                // 复制到总字节数组中
                Array.Copy(strBytes, 0, bytes, i * stringLength, stringLength);
            }
            return bytes;
        }
        public static byte[] StringsToBytes(string[] data)
        {
            int stringLength = 32;
            byte[] bytes = new byte[data.Length * stringLength];
            for (int i = 0; i < data.Length; i++)
            {
                // 确保字符串长度不超过32字节
                string str = data[i].PadRight(stringLength, ' ');
                // 将字符串转换为UTF-8编码的字节数组
                byte[] strBytes = Encoding.UTF8.GetBytes(str);
                // 复制到总字节数组中
                Array.Copy(strBytes, 0, bytes, i * stringLength, stringLength);
            }
            return bytes;

        }
        #endregion
        #endregion 
        #region UI 事件
        private void BtnData_Click(object sender, RoutedEventArgs e)
        {
            GlobalPara.NavigateViewPara("11", new View.InternalView.DeviceData()
            {
                Dt = GlobalPara.BaseDA.GetDTBreakH("", "", "", ""),
                Dt3 = GlobalPara.BaseDA.GetDTAlarmH(Config.DeviceId, "", "", ""),
                DeviceId = Config.DeviceId,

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
        private void BtnLog_Click(object sender, RoutedEventArgs e)
        {
            GlobalPara.NavigateViewPara("14", new View.InternalView.LogsConfigData()
            {
                FilePath = "d:/data/device",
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
        /// <summary>
        /// 托盘校验
        /// </summary>
        /// <param name="traycode">托盘条码</param>
        /// <returns></returns>
        bool MESCheckTray(string traycode)
        {
            string mescode = "";
            var result = mes.miCheckProcessLot(traycode, out mescode, out string msg);
            if (mescode == "0")
            {
                ShowMsg($"MES托盘校验{Enum.GetName(typeof(ResultOption), result)}");
                return true;
            }
            else
            {
                ShowError($"MES托盘校验{Enum.GetName(typeof(ResultOption), result)},msg:{msg}");
                return false;
            }
        }
        /// <summary>
        /// 单电芯解绑
        /// </summary>
        /// <param name="traycode"></param>
        /// <param name="cellcode"></param>
        /// <returns></returns>
        bool MesRemoveCellFromTray(string traycode, string cellcode)
        {
            int mescode = -1;
            var result = mes.RemoveCellFromTray(traycode, "removeCellFromTrayId", cellcode, out mescode, out string msg);
            if (mescode == 0)
            {
                ShowMsg($"MES电芯[{cellcode}]解绑[{traycode}]{Enum.GetName(typeof(ResultOption), result)}");
                return true;
            }
            else
            {
                ShowError($"MES电芯[{cellcode}]解绑[{traycode}]{Enum.GetName(typeof(ResultOption), result)},msg:{msg}");
                return true;
            }
        }
        void MESGetCurrentProcessLotResult(string traycode, ref List<wcs_break_test> datas)
        {
            int mescode = -1;
            string[] soperation = new string[datas.Count];
            string[] sfcs = new string[datas.Count];
            string[] results = new string[datas.Count];
            var result = mes.getCurrentProcessLotResult(traycode, "ctiGetCurrentProcessLotResult", "", out soperation, out sfcs, out results, out mescode, out string msg);
            if (mescode == 0)
            {
                for (int i = 0; i < datas.Count; i++)
                {
                    datas[i].BatteryCode = sfcs[i];
                    datas[i].Result = results[i];
                }
            }
            else
            {
                ShowError($"MES获取托盘[{traycode}]结果{Enum.GetName(typeof(ResultOption), result)},msg:{msg}");
            }
        }
        #endregion
    }
}
