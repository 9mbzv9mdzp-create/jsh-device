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
using System.IO;
using Utility;
using System.Collections.ObjectModel;
using Wpf.Ui.Controls;
using Communication.Base;
using Communication;
using Utility.Extensions;
using ApiHandle;
using DataBase.Entity;
using static JSH.Device.View.HandleOVCView;
using JSH.Device.Configs.OCVConfig;
using Communication.PLC;
using Communication.TCP;
using JSH.Device.Tools.ScannerBase;
using SqlSugar;
using System.Net.Sockets;
using Communication.Configs;
using Sygole.RfidReader;
using Helper;
using Model.VO;
using Newtonsoft.Json;
using System.Security.Claims;
using JSH.Device.Tools.Helper.Models;
namespace JSH.Device.View
{
    /// <summary>
    /// StackRobotView.xaml 的交互逻辑
    /// </summary>
    public partial class StackRobotView : DeviceControl
    {
        public override string ConfigPath => Directory.GetCurrentDirectory() + @"\JSH_StackRobot.json";
        #region 字段 
        public static CMES mes = new CMES();
        private StackRobotConfig config;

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
        RFIDTCPReader commTrayScan;
        /// <summary>
        /// 托盘扫码枪2
        /// </summary>
        RFIDTCPReader commTrayScanTwo; 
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
        private ObservableCollection<AlarmData> alarmStr = new ObservableCollection<AlarmData>();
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
        private string[] NGBatteryCodes = new string[4];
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
        #endregion
        #region 属性
        public StackRobotConfig Config
        {
            get => config;
            set => SetProperty(ref config, value);
        }
        public ObservableCollection<AlarmData> AlarmStr { get => alarmStr; set => SetProperty(ref alarmStr, value); }
        public bool IsManual { get => isManual; set => SetProperty(ref isManual, value); }
        public bool PlcInAlarm { get => plcInAlarm; set => SetProperty(ref plcInAlarm, value); }
         
        #endregion

        #region PLC信号
        /// <summary>
        /// PLC自动
        /// </summary>
        public bool PLCAuto { get => pLCAuto; set => SetProperty(ref pLCAuto, value); }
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
        /// <summary>
        /// 托盘2组盘完成
        /// </summary>
        public bool PLCReqTrayTwoOK { get; set; }
        /// <summary>
        /// 请求电芯扫码
        /// </summary>
        public bool PLCReqBattScan {  get; set; }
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
        public StackRobotView():base()  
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
            string[] str = { "急停中", "设备气压不足", "设备温度过高", "设备燃烧中", "设备即将爆炸" };
            if (Config == null||Config.PLCConfig==null) return;
            UploadDeviceInfo(new Tools.Helper.Models.DeviceInfo()
            {
                Id = Config.PlcBindId,
                Config = $"{Config.PLCConfig.IP}:{Config.PLCConfig.Port}",
                State = new Tools.Helper.Models.DeviceState()
                {
                    LogServiceAddress = "ws://192.168.78.186:233",// GlobalPara.Config.WebSocketLog,
                    PPM = PPM,
                    PlcAuto = PLCAuto,
                    IsRunning = IsRunning,
                    RunDuration = RunDuration,
                    UploadTime =DateTime.Now,//DateTime.Now.ToString("yyyy-MM-dd HH:mm:ss"),
                    AlarmInfo =str,// alarmStr.Select(a => a.AlarmTime + ":" + a.AlarmInfo).ToArray(),
                }
            }); 
        }
        protected override bool SelfCheck()
        { 
            //if (!ConnectDevice<SiemensPLC>(ref commPLC, Config.PLCConfig)) return false;
            //if (!ConnectRFIDScan(ref commTrayScan, Config.TraycodeReaderConfig)) return false;
            //if (!ConnectRFIDScan(ref commTrayScanTwo, Config.TrayTwocodeReaderConfig)) return false;
            //if (!ConnectScan(ref commBatteryScan, Config.BatterycodeReaderConfig)) return false;
            //if (!ConnectScan(ref commBatteryScanTwo, Config.BatterycodeTwoReaderConfig)) return false;
            SystemToPC.SetSignalStatus(2, 1);
            //commPLC.Write(new WriteFormat() { Address = " ", Value = 1 });
            ShowMsg("自检成功！");
            return true;
        }

        protected override bool Stop()
        {
            commPLC?.Write(new WriteFormat() { Address = " ", Value = 0 });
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
            //if (!ReadPLC())
            //{
            //    return;
            //}
            //ReadAlarm();
            //if (!PLCAuto)
            //{
            //    ShowMsg("PLC不在自动状态！");
            //    return;
            //}
            //if (PLCAlarm)
            //{
            //    ShowError("PLC报警中");
            //    return;
            //} 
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
        void UIDataDisplay(Tray tray,List<wcs_stacking_test> StackingTests)
        {
            tray.SetCell(StackingTests);
        }
        /// <summary>
        /// 界面各位置条码处理
        /// </summary>
        /// <param name="tray"></param>
        /// <param name="Codes"></param>
        void UIDataDisplay(Tray tray,string[] Codes)
        {
            for (int i = 0; i < Codes.Length; i++)
            {
                Codes[i] = Codes[i] == null ? "" : Codes[i];
                tray.SetCell(i + 1, Codes[i], Codes[i] == "" ? 0 : 1);
            }
        }
        /// <summary>
        /// 界面所有条码显示
        /// </summary>
        void UIDataShow()
        { 
            TrayBreak1.SetCell(TrayOneBatteryCodes);
            TrayBreak2.SetCell(TrayTwoBatteryCodes);
            UIDataDisplay(NGTrayBreak, NGBatteryCodes);
            UIDataDisplay(ClawTrayBreak, ClawBatteryCodes);
            UIDataDisplay(GrabTrayBreak, GrabBatteryCodes);
            UIDataDisplay(ScanTrayBreak, ScanBatteryCodes);
        }
         
        #endregion
        private void Initialzation()
        {
            PCtoPLC = new ObservableCollection<SignalItem>()
            {
                new SignalItem {Id = 1,Title = "上位机启动", Symbol = SymbolRegular.SoundWaveCircle24, Status = 1,SignalType =1 },
                new SignalItem {Id = 2,Title = "托盘扫码完成", Symbol = SymbolRegular.BarcodeScanner24, Status = 0,SignalType =1 },
                new SignalItem {Id = 3,Title = "电芯扫码完成", Symbol = SymbolRegular.BarcodeScanner24, Status = 0,SignalType =1 },
                new SignalItem {Id = 4,Title = "允许电芯移位", Symbol = SymbolRegular.BarcodeScanner24, Status = 0,SignalType =1 },
                new SignalItem {Id = 5,Title = "允许上爪", Symbol = SymbolRegular.BarcodeScanner24, Status = 0,SignalType =1 },
                new SignalItem {Id = 6,Title = "允许下爪", Symbol = SymbolRegular.BarcodeScanner24, Status = 0,SignalType =1 },
            };
            PLCtoPC = new ObservableCollection<SignalItem>()
            {
                new SignalItem {Id = 1,  Title = "自动", Symbol = SymbolRegular.Connected16, Status = 1 ,SignalType =2},
                new SignalItem {Id = 2,  Title = "报警", Symbol = SymbolRegular.Warning12, Status = 1,SignalType =2 },
                new SignalItem {Id = 3, Title = "初始化", Symbol = SymbolRegular.ArrowStepOver16, Status = 1,SignalType =2 },
                new SignalItem {Id = 4, Title = "初始化完成", Symbol = SymbolRegular.ArrowStepOver16, Status = 1,SignalType =2 },
                new SignalItem {Id = 5, Title="托盘请求扫码",Symbol=SymbolRegular.BarcodeScanner24,Status=1,SignalType=2},
                new SignalItem {Id = 6, Title="托盘组盘完成",Symbol=SymbolRegular.CheckmarkCircle16,Status=1,SignalType=2},
                new SignalItem {Id = 7,  Title="电芯请求扫码",Symbol=SymbolRegular.BarcodeScanner24,Status=1,SignalType=2},
                new SignalItem {Id = 8,  Title="电芯请求移位",Symbol=SymbolRegular.ArrowStepOver16,Status=1,SignalType=2},
                new SignalItem {Id = 9,  Title="上爪",Symbol=SymbolRegular.ArrowUp16,Status=1,SignalType=2},
                new SignalItem {Id = 10,  Title="下爪",Symbol=SymbolRegular.ArrowDown16,Status=1,SignalType=2}

            };
            SystemToPC = new ObservableCollection<SignalItem>()
            {
                 new SignalItem { Id =1,Title = "MES", Symbol = SymbolRegular.CheckmarkCircle24, Status = 1 ,SignalType =2},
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

            if (InDesignMode) return;
            Config = JsonHelper.ReadJson<StackRobotConfig>(ConfigPath, true);
            Config.DeviceId = Config.PlcBindId;
            Alarms = GlobalPara.BaseDA.GetAlarms(Config.DeviceId);
            TrayOneBatteryCodes = GlobalPara.BaseDA.GetStackingTest(1,Config.ChannelCount);
            TrayTwoBatteryCodes = GlobalPara.BaseDA.GetStackingTest(2, Config.ChannelCount);
            GlobalPara.BaseDA.AlarmEndFromStart();
            LogName = "组盘机器人日志";

            TrayBreak1.SetTrayCode(Config.TrayBatteryCodeOne);
            TrayBreak2.SetTrayCode(Config.TrayBatteryCodeTwo);

            NGBatteryCodes[0] = Config.NGBatteryCodeOne;
            NGBatteryCodes[1] = Config.NGBatteryCodeTwo;
            NGBatteryCodes[2] = Config.NGBatteryCodeThree;
            NGBatteryCodes[3] = Config.NGBatteryCodeFour;

            ClawBatteryCodes[0] = Config.ClawBatteryCodeOne;
            ClawBatteryCodes[1] = Config.ClawBatteryCodeTwo;

            GrabBatteryCodes[0] = Config.GrabBatteryCodeOne;
            GrabBatteryCodes[1] = Config.GrabBatteryCodeTwo;

            ScanBatteryCodes[0] = Config.ScanBatteryCodeOne;
            ScanBatteryCodes[1] = Config.ScanBatteryCodeTwo; 
            UIDataShow(); 
        }
        #region 设备连接
        private Result<T> ConnectTarget<T>(Communication.Configs.ConfigBase configBase) where T : CommunicationBase, new()
        {
            Result<T> result = new Result<T>();
            try
            {
                var value = Activator.CreateInstance(typeof(T), configBase) as T;
                if (!configBase.Enanble)
                {
                    result.Content = value;
                    result.Message = $"[{configBase.DeviceName}]未启用，连接失败！";
                    result.IsSuccess = true;
                    return result;
                }
                var cntResult = value.Connect();
                result.IsSuccess = value.IsConnected;
                result.Message = $"[{configBase.DeviceName}]连接{value.IsConnected.GetBoolString()},{cntResult.Message}";
                result.Content = value;
                return result;
            }
            catch (Exception ex)
            {
                result.IsSuccess = false;
                result.Message = $"与{configBase.DeviceName}通信出现未知错误,'{ex.Message}'";
                return result;
            }
        }
        bool ConnectDevice<T>(ref CommunicationBase comm, Communication.Configs.ConfigBase configBase) where T : CommunicationBase, new()
        {
            var connect = ConnectTarget<T>(configBase);
            if (!connect.IsSuccess)
            {
                ShowMsg($"{connect.Message} ");
                return false;
            }
            ShowMsg($"{connect.Message} ");
            comm = connect.Content;
            return true;
        }
        #endregion

        #region 扫码枪

        #region 扫码枪连接 
        bool ConnectRFIDScan(ref RFIDTCPReader reader,ModelbusConfig config)
        {
            reader=new RFIDTCPReader(config);
            if (!reader.Connection(out string msg))
            {
                ShowMsg($"{msg} ");
                return false;
            }
            ShowMsg($"{msg} "); 
            return true; 
        }
        bool ConnectScan(ref Scanner scanner,TCPClientConfig config)
        {
            scanner = new Scanner(config);
            if (!scanner.Connection(out string msg))
            {
                ShowMsg($"{msg} ");
                return false;
            }
            ShowMsg($"{msg} ");
            return true;
        }
        #endregion

        #region 重新扫码
        public void TrayReScan(object sender, RoutedEventArgs e)
        { 
            if (TrayScanStep[0] == 99)
            {
                ShowMsg("组盘1触发重新扫码");
                TrayScanStep[0] = 0;
            } else
            if (TrayScanStep[1] == 99)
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
                if (TrayScanStep[0] != 99)
                    return;
                Config.TrayBatteryCodeOne = TrayBreak1.GetTrayCode();
                ShowMsg($"手动补码：{Config.TrayBatteryCodeOne}");
                JsonHelper.WriteJson(Config, ConfigPath);
                TrayReScan(null, null);
            }
        }
        public void TrayTwoKeyDown(object sender, KeyEventArgs e)
        {
            if (e.Key == Key.Enter)
            {
                if (TrayScanStep[1] != 99)
                    return;
                Config.TrayBatteryCodeTwo = TrayBreak2.GetTrayCode();
                ShowMsg($"手动补码：{Config.TrayBatteryCodeTwo}");
                JsonHelper.WriteJson(Config,ConfigPath);
                TrayReScan(null, null);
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
            var readPlcToPcResult = commPLC.Read(new ReadFormat() { Address = "", Length = 13, TypeCode = AddressType.Int16 });
            if (!readPlcToPcResult.IsSuccess)
            {
                ShowError($"读取PLC->PC失败，{readPlcToPcResult.Message}");
                return false;
            }
            var plcValues = readPlcToPcResult.Results.OfType<short>().ToArray();
            PLCAuto = plcValues[0] == 1;
            PLCAlarm = plcValues[1] == 1;
            PLCInitialization = plcValues[2] == 1;
            PLCReqTrayScan = plcValues[3]==1;
            PLCReqTrayTwoScan = plcValues[4] == 1;
            PLCReqTrayOK = plcValues[5] == 1;
            PLCReqTrayTwoOK= plcValues[6] == 1   ;
            PLCReqBattScan = plcValues[7] == 1;
            PLCReqBattMove = plcValues[8] == 1;
            PLCReqUpClaw = plcValues[9];
            PLCReqUpClawTwo = plcValues[10]; 
            PLCReqDownClaw = plcValues[11];
            PLCReqDownClawTwo = plcValues[12];
            IsManual = !PLCAuto;

            for (int i = 1; i <= plcValues.Length; i++)
            {
                if (i == 10) continue;
                int id = i > 10 ? i - 1 : i;

                PLCtoPC.SetSignalStatus(id, plcValues[i - 1]);
            }

            var readPcToPlcResult = commPLC.Read(new ReadFormat() { Address = "V7000", Length = 7, TypeCode = AddressType.Int16 });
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
        /// <summary>
        /// 读取PLC报警
        /// </summary>
        /// <returns></returns>
        private void ReadAlarm()
        {
            var groupDB = Alarms.GroupBy(a => a.SignalStartDB)
                            .ToDictionary(g => g.Key, g => g.ToList());

            foreach (var db in groupDB)
            {
                var reader = commPLC.Read(new ReadFormat() { Address = db.Key, TypeCode = AddressType.Int32 });
                if (!reader.IsSuccess)
                {
                    ShowError(reader.Message);
                    continue;
                }

                var value = (int)reader.Result;

                foreach (var block in db.Value)
                {
                    var isAlarm = GetBitValue(value, block.DBLocation);
                    if (isAlarm)
                    {
                        if (AlarmStr.Where(a => a.ID == block.ID).Count() == 0)
                        {
                            App.Current?.Dispatcher.Invoke(() =>
                            {
                                AlarmStr.Add(new AlarmData()
                                {
                                    AlarmInfo = $"{DateTime.Now:yyyy-MM-dd HH:mm:ss}:{block.AlarmInfo}",
                                    ID = block.ID,
                                    AlarmTime = DateTime.Now,
                                });
                                //存入数据库
                                GlobalPara.BaseDA.AlarmStart(block);
                            });
                        }
                    }
                    else
                    {
                        if (AlarmStr.Where(a => a.ID == block.ID).Count() > 0)
                        {
                            App.Current?.Dispatcher.Invoke(() =>
                            {
                                AlarmStr.Remove(AlarmStr.Where(a => a.ID == block.ID).First());
                            });
                            //存入数据库
                            var data =  GlobalPara.BaseDA.AlarmEnd(block);
                            UploadAlarmInfo(data);

                        }

                    }
                }
                PlcInAlarm = AlarmStr.Count > 0;
            } 
        }

        void Main()
        {
            #region 电芯请求扫码
            if (PLCReqBattScan)
            {
                #region 电芯1
                if (BattScanStep[0] == 0)
                {
                    if (!string.IsNullOrWhiteSpace(ScanBatteryCodes[0]))
                    {
                        ShowMsg($"电芯1获取条码成功[{ScanBatteryCodes[0]}]");
                        BattScanStep[0] = 2;
                    }
                    else
                    {
                        if (commBatteryScan.Connection(out string msg))
                        {
                            commBatteryScan.Init();
                            BattScanStep[0] = 1;
                            ShowMsg("电芯1扫码枪开始扫码");
                            commBatteryScan.Run();
                        }
                        else
                            ShowMsg(msg);
                    }
                }
                if (BattScanStep[0] == 1)
                {
                    if (commBatteryScan.ReadEnd)
                    {
                        var code = commBatteryScan.Barcode;
                        if (!string.IsNullOrWhiteSpace(code) && !code.Contains("NOREAD") && !code.ToUpper().Contains("NG"))
                        {
                            ShowMsg($"电芯1获取条码成功[{code}]");
                            ScanBatteryCodes[0] = Config.ScanBatteryCodeOne = code;
                            UIDataDisplay(ScanTrayBreak, ScanBatteryCodes);
                            UploadScannData(new Tools.Helper.Models.wcsScannerH()
                            {
                                ScannerCode=code,
                                RecordTime=DateTime.Now,
                                ScannerId=Config.DeviceId,
                            });
                            BattScanStep[0] = 2;
                        }
                        else
                        {
                            ShowError($"电芯1获取条码失败[{code}]");
                            BattScanStep[0] = 100;
                        }
                    }
                }
                if (BattScanStep[0] == 2)
                {
                    if (!Config.OfflineMode)
                    {
                        //电芯校验
                        if (!true)
                        {

                        }
                        else
                            BattScanStep[0] = 100;
                    }else
                    {
                        var result = commPLC.Write(new WriteFormat { Address = "", Value = 1 });
                        if (result.IsSuccess)
                            ShowMsg($"电芯1获取条码成功，发送PLC指令成功");
                        else
                            ShowError($"电芯1获取条码成功，发送PLC指令失败");
                    }

                }
                if (BattScanStep[0] == 100)
                {
                    var result = commPLC.Write(new WriteFormat { Address = "", Value = 2 });
                    if (result.IsSuccess) 
                        ShowMsg($"电芯1获取条码成功，发送PLC指令成功"); 
                    else
                        ShowError($"电芯1获取条码失败，发送PLC指令失败");
                }

                #endregion

                #region 电芯2
                if (BattScanStep[1] == 0)
                {
                    if (!string.IsNullOrWhiteSpace(ScanBatteryCodes[1]))
                    {
                        ShowMsg($"电芯2获取条码成功[{ScanBatteryCodes[1]}]");
                        BattScanStep[1] = 2;
                    }
                    else
                    {
                        if (commBatteryScanTwo.Connection(out string msg))
                        {
                            commBatteryScanTwo.Init();
                            BattScanStep[1] = 1;
                            ShowMsg("电芯2扫码枪开始扫码");
                            commBatteryScanTwo.Run();
                        }
                        else
                            ShowMsg(msg);
                    }
                }
                if (BattScanStep[1] == 1)
                {
                    if (commBatteryScanTwo.ReadEnd)
                    {
                        var code = commBatteryScanTwo.Barcode;
                        if (!string.IsNullOrWhiteSpace(code) && !code.Contains("NOREAD") && !code.ToUpper().Contains("NG"))
                        {
                            ShowMsg($"电芯2获取条码成功[{code}]");
                            ScanBatteryCodes[1]=Config.ScanBatteryCodeTwo=code;
                            UIDataDisplay(ScanTrayBreak, ScanBatteryCodes);
                            UploadScannData(new Tools.Helper.Models.wcsScannerH()
                            {
                                ScannerCode = code,
                                RecordTime = DateTime.Now,
                                ScannerId = Config.DeviceId,
                            }); 
                            JsonHelper.WriteJson(Config, ConfigPath);
                            BattScanStep[1] = 2;
                        }
                        else
                        {
                            ShowError($"电芯2获取条码失败[{code}]");
                            BattScanStep[1] = 100;
                        }
                    }
                }
                if (BattScanStep[1] == 2)
                {
                    if (!Config.OfflineMode)
                    {
                        //电芯校验
                        if (!true)
                        {

                        }else
                            BattScanStep[1] = 100;
                    }
                    else
                    {
                        var result = commPLC.Write(new WriteFormat { Address = "", Value = 1 });
                        if (result.IsSuccess)
                            ShowMsg($"电芯2获取条码成功，发送PLC指令成功");
                        else
                            ShowError($"电芯2获取条码成功，发送PLC指令失败");
                    } 
                }
                if (BattScanStep[1] == 100)
                {
                    var result = commPLC.Write(new WriteFormat { Address = "", Value = 2 });
                    if (result.IsSuccess)
                        ShowMsg($"电芯2获取条码成功，发送PLC指令成功");
                    else
                        ShowError($"电芯2获取条码失败，发送PLC指令失败");
                }
                #endregion
            }
            else
            {
                BattScanStep[0] = 0;
                BattScanStep[1] = 0;
            }
            #endregion
            #region 电芯请求移位
            if (PLCReqBattMove)
            {
                var result = commPLC.Write(new WriteFormat { Address = "", Value = 1 });
                if (result.IsSuccess)
                {
                    GrabBatteryCodes[0] = Config.GrabBatteryCodeOne = Config.ScanBatteryCodeOne;
                    GrabBatteryCodes[1]= Config.GrabBatteryCodeTwo = Config.ScanBatteryCodeTwo;
                    ScanBatteryCodes[0] = Config.ScanBatteryCodeOne = "";
                    ScanBatteryCodes[1] = Config.ScanBatteryCodeTwo = "";
                    UIDataDisplay(GrabTrayBreak,GrabBatteryCodes);
                    UIDataDisplay(ScanTrayBreak, ScanBatteryCodes);
                    JsonHelper.WriteJson(Config, ConfigPath);
                    ShowMsg($"允许电芯移位，发送PLC指令成功");
                }
                else
                    ShowError($"允许电芯移位，发送PLC指令失败");
            }
            #endregion
            #region 移位机械手

            #region 移位上机械手
            if (PLCReqUpClaw > 0)
            {
                MoveUpRobot(1,PLCReqUpClaw);
            }
            if (PLCReqUpClawTwo>0)
            {
                MoveUpRobot(2, PLCReqUpClawTwo);
            } 

            #endregion
             
            #region 移位下机械手
            if (PLCReqDownClaw>0)
            {
                MoveDownRobot(1,PLCReqDownClaw);
            }
            if (PLCReqDownClawTwo>0)
            {
                MoveDownRobot(2,PLCReqDownClawTwo);
            } 
            #endregion

            #endregion
            #region 托盘1请求扫码
            if (PLCReqTrayScan)
            {
                if (TrayScanStep[0] == 0)
                {
                    if (!string.IsNullOrWhiteSpace(TrayBreak1.GetTrayCode()))
                    {
                        ShowMsg($"托盘1获取条码成功[{TrayBreak1.GetTrayCode()}]");
                        TrayScanStep[0] = 2; 
                    }
                    else
                    {
                        if (commTrayScan.Connection(out string msg))
                        {
                            commTrayScan.Init();
                            TrayScanStep[0] = 1;
                            ShowMsg("托盘1扫码枪开始扫码");
                            commTrayScan.Run();
                        }
                        else
                            ShowMsg(msg);
                    }
                }
                if (TrayScanStep[0] == 1)
                {
                    if (commTrayScan.ReadEnd)
                    {
                        var code = commTrayScan.Barcode;
                        if (!string.IsNullOrWhiteSpace(code) && !code.Contains("NOREAD") && !code.ToUpper().Contains("NG"))
                        {
                            ShowMsg($"托盘1获取条码成功[{code}]");
                            TrayBreak1.SetTrayCode(code);
                            Config.TrayBatteryCodeOne = code; 
                            JsonHelper.WriteJson(Config, ConfigPath);
                            TrayScanStep[0] = 2;
                        }
                        else
                        {
                            ShowError($"托盘1获取条码失败[{code}]");
                            TrayScanStep[0] = 99;
                        }
                    }
                }
                if (TrayScanStep[0] == 2)
                {
                    if (!Config.OfflineMode)
                    {
                        //托盘校验
                        //if (!true)
                        {
                            TrayOneBatteryCodes = GlobalPara.BaseDA.ClearSTackTest(1, TrayBreak1.GetTrayCode(),Config.ChannelCount);
                            UIDataDisplay(TrayBreak1, TrayOneBatteryCodes);
                            var result = commPLC.Write(new WriteFormat { Address = "", Value = 1 });
                            if (result.IsSuccess)
                                ShowMsg("托盘1校验成功，发送PLC指令成功");
                            else
                                ShowError($"托盘1获取条码成功，发送PLC指令失败");

                        }
                        //else 
                            TrayScanStep[0] = 100;  
                    }
                    else
                    {
                        var result = commPLC.Write(new WriteFormat { Address = "", Value = 1 });
                        if (result.IsSuccess)
                            ShowMsg($"托盘1获取条码成功，发送PLC指令成功");
                        else
                            ShowError($"托盘1获取条码成功，发送PLC指令失败");
                    }
                }
                if (TrayScanStep[0] == 99)
                {
                    ShowMsg($"托盘1获取条码失败,请人工处理或重新扫码");
                }
                if (TrayScanStep[0] == 100)
                {
                    var result = commPLC.Write(new WriteFormat { Address = "", Value = 2 });
                    if (result.IsSuccess)
                        ShowMsg($"托盘1获取条码失败，发送PLC指令成功");
                    else
                        ShowError($"托盘1获取条码失败，发送PLC指令失败");
                }
            }
            else
            {
                TrayScanStep[0] = 0;
            }
            #endregion
            #region 托盘2请求扫码
            if (PLCReqTrayTwoScan)
            {
                if (TrayScanStep[1] == 0)
                {
                    if (!string.IsNullOrWhiteSpace(TrayBreak2.GetTrayCode()))
                    {
                        ShowMsg($"托盘2获取条码成功[{TrayBreak2.GetTrayCode()}]");
                        TrayScanStep[1] = 2;
                    }
                    else
                    {
                        if (commTrayScanTwo.Connection(out string msg))
                        {
                            commTrayScanTwo.Init();
                            TrayScanStep[1] = 1;
                            ShowMsg("托盘2扫码枪开始扫码");
                            commTrayScanTwo.Run();
                        }
                    }
                }
                if (TrayScanStep[1] == 1)
                {
                    if (commTrayScanTwo.ReadEnd)
                    {
                        var code = commTrayScanTwo.Barcode;
                        if (!string.IsNullOrWhiteSpace(code) && !code.Contains("NOREAD") && !code.ToUpper().Contains("NG"))
                        {
                            ShowMsg($"托盘2获取条码成功[{code}]");
                            TrayBreak2.SetTrayCode(code);
                            Config.TrayBatteryCodeTwo = code;
                            JsonHelper.WriteJson(Config, ConfigPath); 
                            TrayScanStep[1] = 2;
                        }
                        else
                        {
                            ShowError($"托盘2获取条码失败[{code}]");
                            TrayScanStep[1] = 99;
                        }
                    }
                }
                if (TrayScanStep[1] == 2)
                {
                    if (!Config.OfflineMode)
                    {
                        //托盘校验
                        //if (!true)
                        {
                            TrayTwoBatteryCodes = GlobalPara.BaseDA.ClearSTackTest(2, TrayBreak2.GetTrayCode(), Config.ChannelCount);
                            UIDataDisplay(TrayBreak2, TrayTwoBatteryCodes);
                            var result = commPLC.Write(new WriteFormat { Address = "", Value = 1 });
                            if (result.IsSuccess)
                                ShowMsg("托盘2校验成功，发送PLC指令成功");
                            else
                                ShowError($"托盘2获取条码成功，发送PLC指令失败");

                        }
                        //else 
                            TrayScanStep[1] = 100; 
                    }
                    else
                    {
                        var result = commPLC.Write(new WriteFormat { Address = "", Value = 1 });
                        if (result.IsSuccess)
                            ShowMsg($"托盘2获取条码成功，发送PLC指令成功");
                        else
                            ShowError($"托盘2获取条码成功，发送PLC指令失败");
                    }
                }
                if (TrayScanStep[1] == 99)
                {
                    ShowMsg($"托盘2获取条码失败，请人工处理或重新扫码");
                }
                if (TrayScanStep[1] == 100)
                {
                    var result = commPLC.Write(new WriteFormat { Address = "", Value = 2 });
                    if (result.IsSuccess)
                        ShowMsg($"托盘2获取条码失败，发送PLC指令成功");
                    else
                        ShowError($"托盘2获取条码失败，发送PLC指令失败");
                }
            }
            else
            {
                TrayScanStep[1]= 0;
            }
            #endregion
            #region 托盘1组盘完成
            if (PLCReqTrayOK)
            {
                if (!Config.OfflineMode)
                {
                    var apiresult = BindTaryToFMS(TrayOneBatteryCodes, TrayBreak1);
                    if (apiresult.code == 200)
                    {
                        var result = commPLC.Write(new WriteFormat { Address = "", Value = 1 });
                        if (result.IsSuccess)
                        {
                            ShowMsg($"托盘1组盘完成，上传FMS成功");
                            Config.TrayBatteryCodeOne = "";
                            TrayBreak1.SetTrayCode(Config.TrayBatteryCodeOne);
                            TrayOneBatteryCodes = GlobalPara.BaseDA.ClearSTackTest(1, Config.ChannelCount);
                            UIDataDisplay(TrayBreak1, TrayOneBatteryCodes);
                            JsonHelper.WriteJson(Config, ConfigPath);
                            ShowMsg($"托盘1组盘完成，发送PLC指令成功");
                        }
                        else
                            ShowError($"托盘1组盘完成，发送PLC指令失败");
                    }
                    else
                        ShowError($"托盘1组盘完成，上传FMS失败[{apiresult.msg}]，请人工处理");


                }
                else
                {
                    var result = commPLC.Write(new WriteFormat { Address = "", Value = 1 });
                    if (result.IsSuccess)
                    {
                        Config.TrayBatteryCodeOne = "";
                        TrayBreak1.SetTrayCode(Config.TrayBatteryCodeOne);
                        TrayOneBatteryCodes = GlobalPara.BaseDA.ClearSTackTest(1, Config.ChannelCount);
                        UIDataDisplay(TrayBreak1, TrayOneBatteryCodes);
                        JsonHelper.WriteJson(Config,ConfigPath);
                        ShowMsg($"托盘1组盘完成，发送PLC指令成功");
                    }
                    else
                        ShowError($"托盘1组盘完成，发送PLC指令失败");
                }

            }
            #endregion
            #region 托盘2组盘完成
            if (PLCReqTrayTwoOK)
            {
                if (!Config.OfflineMode)
                { 
                    var apiresult = BindTaryToFMS(TrayTwoBatteryCodes, TrayBreak2);
                    if (apiresult.code == 200)
                    {
                        ShowMsg($"托盘2组盘完成，上传FMS成功");
                        var result = commPLC.Write(new WriteFormat { Address = "", Value = 1 });
                        if (result.IsSuccess)
                        {
                            Config.TrayBatteryCodeTwo = "";
                            TrayBreak2.SetTrayCode(Config.TrayBatteryCodeTwo);
                            TrayTwoBatteryCodes = GlobalPara.BaseDA.ClearSTackTest(2, Config.ChannelCount);
                            UIDataDisplay(TrayBreak2, TrayTwoBatteryCodes);
                            JsonHelper.WriteJson(Config, ConfigPath);
                            ShowMsg($"托盘2组盘完成，发送PLC指令成功");
                        }
                        else
                            ShowError($"托盘2组盘完成，发送PLC指令失败"); 
                    }
                    else 
                        ShowError($"托盘2组盘完成，上传FMS失败[{apiresult.msg}]，请人工处理"); 
                }
                else
                {
                    var result = commPLC.Write(new WriteFormat { Address = "", Value = 1 });
                    if (result.IsSuccess)
                    {
                        Config.TrayBatteryCodeTwo = "";
                        TrayBreak2.SetTrayCode(Config.TrayBatteryCodeTwo);
                        TrayTwoBatteryCodes = GlobalPara.BaseDA.ClearSTackTest(2, Config.ChannelCount);
                        UIDataDisplay(TrayBreak2, TrayTwoBatteryCodes);
                        JsonHelper.WriteJson(Config,ConfigPath);
                        ShowMsg($"托盘2组盘完成，发送PLC指令成功");
                    }
                    else
                        ShowError($"托盘2组盘完成，发送PLC指令失败");
                }
            }
            #endregion
        }
        #region 上传组盘
        public ApiResult BindTaryToFMS(List<wcs_stacking_test> tests,Tray tray)
        { 
            List<CellAndChannel> data = new List<CellAndChannel>();
            foreach (var item in tests)
            {
                data.Add(new CellAndChannel
                {
                    batt_code = item.BatteryCode,
                    batt_status = int.Parse(item.Result),
                    channel = item.ChannelNo
                });
            }
            return GlobalPara.FMSApi.BindAllCellWithTray(new fmsMultiCellWithTray
            {
                tray_code = tray.GetTrayCode(),
                device_code = Config.DeviceId.ToString(),
                operation = 12,
                Operationby = 1,
                cellAndChannelList = data
            });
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
            if (position == 1)//抓取位
            {
                if (channel > 0 && channel <= 2)
                {
                    int index = channel - 1;
                    var code = GrabBatteryCodes[index];
                    ClawBatteryCodes[index] = code;
                    var s = index == 0 ? Config.ClawBatteryCodeOne = code : Config.ClawBatteryCodeTwo = code;
                    GrabBatteryCodes[index] = Config.GrabBatteryCodeOne = "";
                    UIDataDisplay(ClawTrayBreak, ClawBatteryCodes);
                    UIDataDisplay(GrabTrayBreak, GrabBatteryCodes);
                    JsonHelper.WriteJson(Config, ConfigPath);
                    ShowMsg($"{name}抓取位上爪成功，通道{channel},条码{code}");
                }
                else
                    ShowError($"{name}抓取位上爪失败，通道{channel}不存在");
            }
            else if (position == 2)
            {

            }
            else if (position == 3)
            {

            }
            else
                ShowError($"{name}上爪失败，位置{position}不存在");
            var result = commPLC.Write(new WriteFormat { Address = "", Value = 1 });
            if (result.IsSuccess)
                ShowMsg($"{name}上爪成功，发送PLC成功");
            else
                ShowError($"{name}上爪成功，发送PLC失败");
            GlobalPara.BaseDA.InserProductionLog(new wcs_device_production_log
            {
                Count = 1,
                DeviceID = Config.DeviceId,
                OperationTime = DateTime.Now,
                OperationType = "UpClaw",
                Result = result.IsSuccess ? 1 : 2
            });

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
            if (position == 1)//组盘1
            {
                if (channel > 0 && channel <= Config.ChannelCount)
                {
                    var code = ClawBatteryCodes[clawsNo - 1];
                    SetClawWithTrayCode(clawsNo, channel, position, TrayBreak1, ref TrayOneBatteryCodes);
                    ShowMsg($"{name}组盘1下爪成功,通道{channel},条码{ClawBatteryCodes[clawsNo - 1]}");
                }
                else
                    ShowError($"{name}组盘1下爪失败，通道{channel}不存在");
            }
            else if (position == 2)//组盘2
            {
                if (channel > 0 && channel <= Config.ChannelCount)
                {
                    var code = ClawBatteryCodes[clawsNo - 1];
                    SetClawWithTrayCode(clawsNo, channel, position, TrayBreak2, ref TrayTwoBatteryCodes);
                    ShowMsg($"{name}组盘2下爪成功,通道{channel},条码{code}");
                }
                else
                    ShowError($"{name}组盘2下爪失败，通道{channel}不存在");
            }
            else if (position == 3)//NG拉带
            {
                if (channel > 0 && channel <= 4)
                {
                    var code = ClawBatteryCodes[clawsNo - 1];
                    switch (channel)
                    {
                        case 1:
                            Config.NGBatteryCodeOne = code;
                            break;
                        case 2:
                            Config.NGBatteryCodeTwo = code;
                            break;
                        case 3:
                            Config.NGBatteryCodeThree = code;
                            break;
                        case 4:
                            Config.NGBatteryCodeFour = code;
                            break;
                    }
                    NGBatteryCodes[channel - 1] = code;
                    var s = clawsNo == 1 ? Config.ClawBatteryCodeOne = ClawBatteryCodes[clawsNo - 1] = "" : Config.ClawBatteryCodeTwo = ClawBatteryCodes[clawsNo - 1] = "";
                    UIDataDisplay(NGTrayBreak, NGBatteryCodes);
                    UIDataDisplay(ClawTrayBreak, ClawBatteryCodes);
                    JsonHelper.WriteJson(Config, ConfigPath);
                    ShowMsg($"{name}NG拉带下爪成功,通道{channel},条码{code}");
                }
                else
                    ShowError($"{name}NG拉带下爪失败，通道{channel}不存在");
            }
            else if (position == 4)
            {

            }
            else
                ShowError($"{name}下爪失败，位置{position}不存在");
            var result = commPLC.Write(new WriteFormat { Address = "", Value = 1 });
            if (result.IsSuccess)
                ShowMsg($"{name}下爪成功，发送PLC成功");
            else
                ShowError($"{name}下爪成功，发送PLC失败");
            GlobalPara.BaseDA.InserProductionLog(new wcs_device_production_log
            {
                Count = 1,
                DeviceID = Config.DeviceId,
                OperationTime = DateTime.Now,
                OperationType = "DownClaw",
                Result = result.IsSuccess ? 1 : 2
            });
        }

        #endregion

        /// <summary>
        /// 更改界面、数据库与配置文件电芯条码
        /// </summary>
        /// <param name="clawsNo"></param>
        /// <param name="channel"></param>
        /// <param name="position"></param>
        /// <param name="tray"></param>
        /// <param name="test"></param>
        public void SetClawWithTrayCode(int clawsNo, int channel, int position, Tray tray, ref List<wcs_stacking_test> test)
        {
            var code = ClawBatteryCodes[clawsNo - 1];
            test = GlobalPara.BaseDA.UpdateStackTest(position, channel, code, "1");
            GlobalPara.BaseDA.AddSTackH(new wcs_stacking_test { BatteryCode = code, ChannelNo = channel, Result = "1", TestTime = DateTime.Now, TrayType = position, TrayCode = tray.GetTrayCode() });
            ClawBatteryCodes[clawsNo - 1] = "";
            var s = clawsNo == 1 ? Config.ClawBatteryCodeOne = "" : Config.ClawBatteryCodeTwo = ""; 
            UIDataDisplay(tray, test);
            UIDataDisplay(ClawTrayBreak, ClawBatteryCodes);
            JsonHelper.WriteJson(Config, ConfigPath);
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
               DeviceId=Config.DeviceId
            });
        }

        #endregion
    }
}
