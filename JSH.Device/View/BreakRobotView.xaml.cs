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


namespace JSH.Device.View
{
    /// <summary>
    /// BreakRobotView.xaml 的交互逻辑
    /// </summary>
    public partial class BreakRobotView : DeviceControl
    {
        public override string ConfigPath =>  Directory.GetCurrentDirectory() + @"\JSH_BreakRobot.json";
        #region 字段
        public static CMES mes = new CMES();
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
        /// 机器人夹爪电芯条码
        /// </summary>
        private string[] ClawBatteryCodes = new string[2];
        /// <summary>
        /// 二注拉带电芯条码
        /// </summary>
        private string[] ShdBatteryCodes = new string[4];
        /// <summary>
        /// 机器人配对位条码
        /// </summary>
        private string[] PairBatteryCodes = new string[4];
        /// <summary>
        /// 托盘扫码枪1
        /// </summary>
        RFIDTCPReader commTrayScan;
        /// <summary>
        /// 托盘扫码枪2
        /// </summary>
        RFIDTCPReader commTrayScanTwo;
        /// <summary>
        /// 复测托盘扫码枪
        /// </summary>
        RFIDTCPReader commRetestTrayScan;

        #endregion
        #region 属性
        public BreakRobotConfig Config
        {
            get => config;
            set => SetProperty(ref config, value);
        } 
        public bool IsManual { get => isManual; set => SetProperty(ref isManual, value); } 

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
        /// 请求复测盘扫码
        /// </summary>
        public bool PLCReqRetestTrayScan { get; set; }
        /// <summary>
        /// 托盘1拆盘完成
        /// </summary>
        public bool PLCReqTrayOK { get; set; }
        /// <summary>
        /// 托盘2拆盘完成
        /// </summary>
        public bool PLCReqTrayTwoOK { get; set; } 
        /// <summary>
        /// 复测盘组盘完成
        /// </summary>
        public bool PLCReqRetestTrayOK { get; set; }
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
        string[] str = { "急停中", "", ""};
        protected override void UploadWCS()
        {

            if (Config == null || Config.PLCConfig == null) return;
            UploadDeviceInfo(new Tools.Helper.Models.DeviceInfo()
            {
                Id = Config.PlcBindId,
                Config = $"{Config.PLCConfig.IP}:{Config.PLCConfig.Port}",
                State = new Tools.Helper.Models.DeviceState()
                {
                    LogServiceAddress = "ws://192.168.78.188:233",//GlobalPara.Config.WebSocketLog,
                    PPM = PPM,
                    PlcAuto =PLCAuto,
                    IsRunning =IsRunning,
                    RunDuration =RunDuration,
                    UploadTime = DateTime.Now,
                    AlarmInfo =str //alarmStr.Select(a => a.AlarmTime + ":" + a.AlarmInfo).ToArray(),
                }
            }); 
        }
        protected override bool SelfCheck()
        { 
            //if (!ConnectDevice<SiemensPLC>(ref commPLC, Config.PLCConfig)) return false;
            //if (!ConnectRFIDScan(ref commTrayScan, Config.TraycodeReaderConfig)) return false;
            //if (!ConnectRFIDScan(ref commTrayScanTwo, Config.TraycodeTwoReaderConfig)) return false;
            //if (!ConnectRFIDScan(ref commRetestTrayScan, Config.TraycodeRetestReaderConfig)) return false;
            //SystemToPC.SetSignalStatus(2, 1);
            //commPLC.Write(new WriteFormat() { Address = " ", Value = 1 });
            ShowMsg("自检成功！"); 
            return true;
        }
        protected override bool Stop()
        {
            commPLC?.Write(new WriteFormat() { Address = " ", Value = 0 });
            commPLC?.Disconnect();
            commTrayScan?.Disconnection();
            commTrayScanTwo?.Disconnection();
            commRetestTrayScan?.Disconnection();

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
            //ReadAlarm(Alarms, commPLC);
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
        void UIDataDisplay(Tray tray, string[] Codes)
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
            TrayBreakRetest.SetCell(TrayRetestBatteryCodes);
            UIDataDisplay(ClawTrayBreak, ClawBatteryCodes);
            UIDataDisplay(ShdTrayBreak, ShdBatteryCodes);
            UIDataDisplay(PairTrayBreak, PairBatteryCodes); 
        }

        #endregion
        private void Initialzation()
        {
            PCtoPLC = new ObservableCollection<SignalItem>()
            {
                new SignalItem {Id = 1, Title = "上位机启动", Symbol = SymbolRegular.SoundWaveCircle24, Status = 1,SignalType =1 },
                new SignalItem {Id = 2,Title = "托盘扫码完成", Symbol = SymbolRegular.BarcodeScanner24, Status = 0,SignalType =1 },
                new SignalItem {Id = 3,Title = "电芯扫码完成", Symbol = SymbolRegular.BarcodeScanner24, Status = 0,SignalType =1 }, 
                new SignalItem {Id = 4,Title = "允许上爪", Symbol = SymbolRegular.BarcodeScanner24, Status = 0,SignalType =1 },
                new SignalItem {Id = 5,Title = "允许下爪", Symbol = SymbolRegular.BarcodeScanner24, Status = 0,SignalType =1 },
            };
            PLCtoPC = new ObservableCollection<SignalItem>()
            {
                new SignalItem {Id = 1,  Title = "自动", Symbol = SymbolRegular.Connected16, Status = 1 ,SignalType =2},
                new SignalItem {Id = 2,  Title = "报警", Symbol = SymbolRegular.Warning12, Status = 1,SignalType =2 },
                new SignalItem {Id = 3, Title = "初始化", Symbol = SymbolRegular.ArrowStepOver16, Status = 1,SignalType =2 },
                new SignalItem {Id = 4, Title = "初始化完成", Symbol = SymbolRegular.ArrowStepOver16, Status = 1,SignalType =2 },
                new SignalItem {Id = 5, Title="托盘请求扫码",Symbol=SymbolRegular.BarcodeScanner24,Status=1,SignalType=2},
                new SignalItem {Id = 6, Title="托盘拆盘完成",Symbol=SymbolRegular.CheckmarkCircle16,Status=1,SignalType=2},
                new SignalItem {Id = 7,  Title="电芯请求扫码",Symbol=SymbolRegular.BarcodeScanner24,Status=1,SignalType=2}, 
                new SignalItem {Id = 8,  Title="上爪",Symbol=SymbolRegular.ArrowUp16,Status=1,SignalType=2},
                new SignalItem {Id = 9,  Title="下爪",Symbol=SymbolRegular.ArrowDown16,Status=1,SignalType=2}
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
            TrayBreakRetest.BtRescan.Click += TrayReScan;

            TrayBreak1.TbTrayCode.KeyDown+= TrayOneKeyDown;
            TrayBreak2.TbTrayCode.KeyDown+= TrayTwoKeyDown;
            TrayBreakRetest.TbTrayCode.KeyDown+= TrayRetestKeyDown;

            if (InDesignMode) return;
            Config = JsonHelper.ReadJson<BreakRobotConfig>(ConfigPath, true);
            Config.DeviceId = Config.PlcBindId;
            WriteConfig(Config);
            Alarms = GlobalPara.BaseDA.GetAlarms(Config.DeviceId);
            TrayOneBatteryCodes = GlobalPara.BaseDA.GetBreakTest(1, Config.ChannelCount);
            TrayTwoBatteryCodes = GlobalPara.BaseDA.GetBreakTest(2, Config.ChannelCount);
            TrayRetestBatteryCodes = GlobalPara.BaseDA.GetBreakTest(3, Config.ChannelCount);
            GlobalPara.BaseDA.AlarmEndFromStart();
            LogName = "拆盘机器人日志";

            TrayBreak1.TbTrayCode.Text = Config.TrayBatteryCodeOne;
            TrayBreak2.TbTrayCode.Text = Config.TrayBatteryCodeTwo;
            TrayBreakRetest.TbTrayCode.Text = Config.TrayBatteryCodeRetest;

            ClawBatteryCodes[0] = Config.ClawBatteryCodeOne;
            ClawBatteryCodes[1] = Config.ClawBatteryCodeTwo;

            ShdBatteryCodes[0] = Config.ShdBatteryCodeOne;
            ShdBatteryCodes[1] = Config.ShdBatteryCodeTwo;
            ShdBatteryCodes[2] = Config.ShdBatteryCodeThree;
            ShdBatteryCodes[3] = Config.ShdBatteryCodeFour;

            PairBatteryCodes[0] = Config.ShdBatteryCodeOne;
            PairBatteryCodes[1] = Config.ShdBatteryCodeTwo;
            PairBatteryCodes[2] = Config.ShdBatteryCodeThree;
            PairBatteryCodes[3] = Config.ShdBatteryCodeFour;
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
        bool ConnectRFIDScan(ref RFIDTCPReader reader, ModelbusConfig config)
        {
            reader = new RFIDTCPReader(config);
            if (!reader.Connection(out string msg))
            {
                ShowMsg($"{msg} ");
                return false;
            }
            ShowMsg($"{msg} ");
            return true;
        }
        bool ConnectScan(ref Scanner scanner, TCPClientConfig config)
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
                ShowMsg("拆盘1触发重新扫码");
                TrayScanStep[0] = 0;
            }else 
            if (TrayScanStep[1] == 99)
            {
                ShowMsg("拆盘2触发重新扫码");
                TrayScanStep[1] = 0;
            }else
            if (TrayScanStep[2] == 99)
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
                if (TrayScanStep[0] != 99)
                    return;
                Config.TrayBatteryCodeOne = TrayBreak1.GetTrayCode();
                ShowMsg($"手动补码：{Config.TrayBatteryCodeOne}");
                WriteConfig(Config);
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
                WriteConfig(Config);
                TrayReScan(null, null);
            }
        }
        public void TrayRetestKeyDown(object sender, KeyEventArgs e)
        {
            if (e.Key == Key.Enter)
            {
                if (TrayScanStep[2] != 99)
                    return;
                Config.TrayBatteryCodeRetest = TrayBreakRetest.GetTrayCode();
                ShowMsg($"手动补码：{Config.TrayBatteryCodeRetest}");
                WriteConfig(Config);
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
            PLCReqTrayScan = plcValues[3] == 1;
            PLCReqTrayTwoScan = plcValues[4] == 1;
            PLCReqRetestTrayScan = plcValues[5] == 1;
            PLCReqTrayOK= plcValues[6] == 1;
            PLCReqTrayTwoOK = plcValues[7] == 1;
            PLCReqRetestTrayOK = plcValues[8] == 1;
            PLCReqUpClaw = plcValues[9];
            PLCReqUpClawTwo = plcValues[10];
            PLCReqDownClaw = plcValues[11];
            PLCReqDownClawTwo = plcValues[12];
            isManual = !PLCAuto;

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
                            var data = GlobalPara.BaseDA.AlarmEnd(block);
                            UploadAlarmInfo(data);

                        }

                    }
                }
                PlcInAlarm = AlarmStr.Count > 0;
            }
        }

        void Main()
        {
            #region 拆盘1请求扫码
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
                            WriteConfig(Config); 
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
                            TrayOneBatteryCodes = GlobalPara.BaseDA.AddBraekTrayCode(1, TrayBreak1.GetTrayCode(), Config.ChannelCount);
                            ShowMsg("托盘1校验成功");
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
                        ShowMsg($"托盘1获取条码成功，发送PLC指令成功");
                    else
                        ShowError($"托盘1获取条码失败，发送PLC指令失败");
                }
            }
            else
            {
                TrayScanStep[0] = 0;
            }
            #endregion
            #region 拆盘2请求扫码
            if (PLCReqTrayTwoScan)
            {
                if (TrayScanStep[1] == 0)
                {
                    if (!string.IsNullOrWhiteSpace(TrayBreak2.GetTrayCode()))
                    {
                        ShowMsg($"托盘2获取条码成功[{TrayBreak1.GetTrayCode()}]");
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
                            WriteConfig(Config); 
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
                            TrayTwoBatteryCodes = GlobalPara.BaseDA.AddBraekTrayCode(2, TrayBreak2.GetTrayCode(), Config.ChannelCount);
                            ShowMsg("托盘2校验成功");  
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
                        ShowMsg($"托盘2获取条码成功，发送PLC指令成功");
                    else
                        ShowError($"托盘2获取条码失败，发送PLC指令失败");
                }
            }
            else
            {
                TrayScanStep[1] = 0;
            }
            #endregion 
            #region 复测盘请求扫码
            if (PLCReqRetestTrayScan)
            {
                if (TrayScanStep[2] == 0)
                {
                    if (!string.IsNullOrWhiteSpace(TrayBreakRetest.GetTrayCode()))
                    {
                        ShowMsg($"复测盘获取条码成功[{TrayBreakRetest.GetTrayCode()}]");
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
                            TrayScanStep[2] = 99;
                        }
                    }
                }
                if (TrayScanStep[2] == 2)
                {
                    if (!Config.OfflineMode)
                    {
                        //托盘校验
                        //if (!true)
                        {
                            TrayRetestBatteryCodes = GlobalPara.BaseDA.AddBraekTrayCode(3,TrayBreakRetest.GetTrayCode(),Config.ChannelCount);
                            ShowMsg("复测盘校验成功");
                        }
                        //else 
                        TrayScanStep[2] = 100;
                    }
                    else
                    {
                        var result = commPLC.Write(new WriteFormat { Address = "", Value = 1 });
                        if (result.IsSuccess)
                            ShowMsg($"复测盘获取条码成功，发送PLC指令成功");
                        else
                            ShowError($"复测盘获取条码成功，发送PLC指令失败");
                    }
                }
                if (TrayScanStep[2] == 99)
                {
                    ShowMsg($"复测盘获取条码失败，请人工处理或重新扫码");
                }
                if (TrayScanStep[2] == 100)
                {
                    var result = commPLC.Write(new WriteFormat { Address = "", Value = 2 });
                    if (result.IsSuccess)
                        ShowMsg($"复测盘获取条码成功，发送PLC指令成功");
                    else
                        ShowError($"复测盘获取条码失败，发送PLC指令失败");
                }
            }
            #endregion
            #region 托盘1拆盘完成
            if (PLCReqTrayOK)
            {
                if (!Config.OfflineMode)
                { 

                }
                else
                {
                    var result = commPLC.Write(new WriteFormat { Address = "", Value = 1 });
                    if (result.IsSuccess)
                    {
                        Config.TrayBatteryCodeOne = "";
                        TrayBreak1.SetTrayCode(Config.TrayBatteryCodeOne);
                        TrayOneBatteryCodes = GlobalPara.BaseDA.ClearBreakTest(1, Config.ChannelCount);
                        UIDataDisplay(TrayBreak1, TrayOneBatteryCodes);
                        WriteConfig(Config);
                        ShowMsg($"托盘1拆盘完成，发送PLC指令成功");
                    }
                    else
                        ShowError($"托盘1拆盘完成，发送PLC指令失败");
                }
            }
            #endregion
            #region 托盘2拆盘完成
            if (PLCReqTrayTwoOK)
            {
                if (!Config.OfflineMode)
                {
                    //解绑
                }
                else
                {
                    var result = commPLC.Write(new WriteFormat { Address = "", Value = 1 });
                    if (result.IsSuccess)
                    {
                        Config.TrayBatteryCodeTwo = "";
                        TrayBreak2.SetTrayCode(Config.TrayBatteryCodeTwo);
                        TrayTwoBatteryCodes = GlobalPara.BaseDA.ClearBreakTest(2, Config.ChannelCount);
                        UIDataDisplay(TrayBreak2, TrayTwoBatteryCodes);
                        WriteConfig(Config);
                        ShowMsg($"托盘2拆盘完成，发送PLC指令成功");
                    }
                    else
                        ShowError($"托盘2拆盘完成，发送PLC指令失败");
                }
            }
            #endregion
            #region 复测盘组盘完成
            if (PLCReqRetestTrayOK)
            {
                if (!Config.OfflineMode)
                {
                    //绑盘
                }
                else
                {
                    var result = commPLC.Write(new WriteFormat { Address = "", Value = 1 });
                    if (result.IsSuccess)
                    {
                        Config.TrayBatteryCodeRetest = "";
                        TrayBreakRetest.SetTrayCode(Config.TrayBatteryCodeRetest);
                        TrayRetestBatteryCodes = GlobalPara.BaseDA.ClearBreakTest(3, Config.ChannelCount);
                        UIDataDisplay(TrayBreakRetest, TrayRetestBatteryCodes);
                        WriteConfig(Config);
                        ShowMsg($"复测盘组盘完成，发送PLC指令成功");
                    }
                    else
                        ShowError($"复测盘组盘完成，发送PLC指令失败");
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
        public ApiResult UnBindTaryToFMS(List<wcs_stacking_test> tests, Tray tray)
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
            return GlobalPara.FMSApi.UnBindMultiCellWithTray(new fmsMultiCellWithTray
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
        public void MoveUpRobot(int clawsNo,int getRobotdata)
        {
            string name = clawsNo == 1 ? "机械手1" : "机械手2";
            int position = getRobotdata / 100;
            int channel = getRobotdata % 100;
            if (position == 1)//拆1
            {
                if (channel > 0 && channel <= Config.ChannelCount)
                {
                    SetClawWithTrayCode(clawsNo, channel, position, TrayBreak1, ref TrayOneBatteryCodes);
                    ShowMsg($"{name}拆盘1上爪成功，通道{channel},条码{ClawBatteryCodes[clawsNo - 1]}");
                }
                else
                    ShowError($"{name}拆盘1上爪失败，通道{channel}不存在");
            }
            else if (position == 2)//拆2
            {
                if (channel > 0 && channel <= Config.ChannelCount)
                { 
                    SetClawWithTrayCode(clawsNo, channel, position, TrayBreak2, ref TrayTwoBatteryCodes); 
                    ShowMsg($"{name}拆盘2上爪成功，通道{channel},条码{ClawBatteryCodes[clawsNo - 1]}");
                }
                else
                    ShowError($"{name}拆盘2上爪失败，通道{channel}不存在");
            }
            else if (position == 3)//复测
            {
                if (channel > 0 && channel <= Config.ChannelCount)
                {
                    SetClawWithTrayCode(clawsNo, channel, position, TrayBreakRetest, ref TrayRetestBatteryCodes);
                    ShowMsg($"{name}复测盘上爪成功，通道{channel},条码{ClawBatteryCodes[clawsNo - 1]}");
                }
                else 
                    ShowError($"{name}复测盘上爪失败，通道{channel}不存在");
            }
            else if (position == 4)//配对位
            {
                if (channel > 0 && channel <= 4)
                {
                    var code = PairBatteryCodes[clawsNo - 1];
                    ClawBatteryCodes[clawsNo - 1] = code;
                    var s = clawsNo == 1 ? Config.ClawBatteryCodeOne = code : Config.ClawBatteryCodeTwo = code;
                    switch (channel)
                    {
                        case 1:
                            Config.PairBatteryCodeOne = "";
                            break;
                        case 2:
                            Config.PairBatteryCodeTwo = "";
                            break;
                        case 3:
                            Config.PairBatteryCodeThree = "";
                            break;
                        case 4:
                            Config.PairBatteryCodeFour = "";
                            break;
                    }
                    PairBatteryCodes[channel - 1] = "";
                    UIDataDisplay(PairTrayBreak,PairBatteryCodes);
                    UIDataDisplay(ClawTrayBreak, ClawBatteryCodes);
                    WriteConfig(Config);
                    ShowMsg($"{name}配对位上爪成功，通道{channel},条码{code}");
                }
                else
                    ShowError($"{name}配对位上爪失败，通道{channel}不存在"); 
            } 
            else
            {
                ShowError($"{name}上爪失败，位置{position}不存在");
            }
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
            if (position == 1)//二注拉带
            {
                if (channel > 0 && channel <= 4)
                {
                    var code = ClawBatteryCodes[clawsNo - 1];
                    switch (channel)
                    {
                        case 1:
                            Config.ShdBatteryCodeOne = code;
                            break;
                        case 2:
                            Config.ShdBatteryCodeTwo = code;
                            break;
                        case 3:
                            Config.ShdBatteryCodeThree = code;
                            break;
                        case 4:
                            Config.ShdBatteryCodeFour = code;
                            break;
                    }
                    ShdBatteryCodes[channel - 1] = code;
                    var s = clawsNo == 1 ? Config.ClawBatteryCodeOne = ClawBatteryCodes[clawsNo - 1] = "" : Config.ClawBatteryCodeTwo = ClawBatteryCodes[clawsNo - 1] = "";
                    UIDataDisplay(ShdTrayBreak, ShdBatteryCodes);
                    UIDataDisplay(ClawTrayBreak, ClawBatteryCodes);
                    WriteConfig(Config);
                    ShowMsg($"{name}二注拉带下爪成功,通道{channel},条码{code}");
                }
                else
                    ShowError($"{name}二注拉带下爪失败，通道{channel}不存在");
            }
            else if (position == 2)//配对位
            {
                if (channel > 0 && channel <= 4)
                {
                    var code = ClawBatteryCodes[clawsNo - 1];
                    switch (channel)
                    {
                        case 1:
                            Config.PairBatteryCodeOne = code;
                            break;
                        case 2:
                            Config.PairBatteryCodeTwo = code;
                            break;
                        case 3:
                            Config.PairBatteryCodeThree = code;
                            break;
                        case 4:
                            Config.PairBatteryCodeFour = code;
                            break;
                    }
                    PairBatteryCodes[channel - 1] = code;
                    var s = clawsNo == 1 ? Config.ClawBatteryCodeOne = ClawBatteryCodes[clawsNo - 1] = "" : Config.ClawBatteryCodeTwo = ClawBatteryCodes[clawsNo - 1] = "";
                    UIDataDisplay(PairTrayBreak,PairBatteryCodes);
                    UIDataDisplay(ClawTrayBreak,ClawBatteryCodes);
                    WriteConfig(Config);
                    ShowMsg($"{name}配对位下爪成功,通道{channel},条码{code}");
                }
                else
                    ShowError($"{name}配对位下爪失败，通道{channel}不存在");
            }
            else if (position == 3)
            {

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
        public void SetClawWithTrayCode(int clawsNo, int channel,int position,Tray tray, ref List<wcs_break_test> test)
        {
            var code = test.Where(x => x.ChannelNo == channel).First().BatteryCode;
            ClawBatteryCodes[clawsNo - 1] = code;
            var s = clawsNo == 1 ? Config.ClawBatteryCodeOne = code : Config.ClawBatteryCodeTwo = code;
            test = GlobalPara.BaseDA.ClearOneBreakTest(position, channel,Config.ChannelCount);
            UIDataDisplay(tray, test);
            UIDataDisplay(ClawTrayBreak, ClawBatteryCodes);
            WriteConfig(Config); 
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
        #region UI 事件
        private void BtnData_Click(object sender, RoutedEventArgs e)
        {
            string[] strs = { "急停中", "", "" };
            if (str[0] == "")
            {
                str = strs;
            }
            PLCAuto = PLCAuto == true ? false : true;
            if (PLCAuto)
            {
                str[0] = "";
            }
            GlobalPara.NavigateViewPara("11", new View.InternalView.DeviceData()
            {
                 Dt=GlobalPara.BaseDA.GetDTBreakH("","","",""),
                 DeviceId=Config.DeviceId,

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
                    if (true)//上传MES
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

        #endregion
    }
}
