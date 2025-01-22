using ApiHandle;
using Communication;
using Communication.Base;
using Communication.Configs;
using Communication.PLC;
using DataBase.Entity;
using JSH.Device.Configs.RobotConfig;
using JSH.Device.Controls;
using JSH.Device.Tools.ScannerBase;
using System;
using System.Collections.Generic;
using System.Collections.ObjectModel;
using System.IO;
using System.Linq;
using System.Text;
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
using Utility;
using Utility.Extensions;
using Wpf.Ui.Controls;

namespace JSH.Device.View
{
    /// <summary>
    /// SortView.xaml 的交互逻辑
    /// </summary>
    public partial class SortView : DeviceControl
    {
        public override string ConfigPath => Directory.GetCurrentDirectory() + @"\JSH_SortRobot.json";

        #region 字段 
        public static CMES mes = new CMES();
        private SortRobotConfig config;

        /// <summary>
        /// PLC
        /// </summary>
        CommunicationBase commPLC; 
        /// <summary>
        /// 分选位扫码枪
        /// </summary>
        RFIDTCPReader commTrayScan;
        /// <summary>
        /// 复测位扫码枪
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
        /// <summary>
        /// PLC是否报警
        /// </summary>
        private bool plcInAlarm; 
        /// <summary>
        /// 托盘扫码流程步
        /// </summary>
        private int[] TrayScanStep = new int[2];
        /// <summary>
        /// 分选位电芯条码
        /// </summary>
        private List<wcs_stacking_test> TrayOneBatteryCodes;
        /// <summary>
        /// 复测位电芯条码
        /// </summary>
        private List<wcs_stacking_test> TrayTwoBatteryCodes; 
        /// <summary>
        /// 机器人夹爪电芯条码
        /// </summary>
        private string[] ClawBatteryCodes = new string[2]; 
        #endregion
        #region 属性
        public SortRobotConfig Config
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
        /// 请求分选位扫码
        /// </summary>
        public bool PLCReqTrayScan { get; set; }
        /// <summary>
        /// 请求复测位扫码
        /// </summary>
        public bool PLCReqTrayTwoScan { get; set; }
        /// <summary>
        /// 分选位拆盘完成
        /// </summary>
        public bool PLCReqTrayOK { get; set; }
        /// <summary>
        /// 复测位组盘完成
        /// </summary>
        public bool PLCReqTrayTwoOK { get; set; }  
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

        public SortView()
        {
            InitializeComponent();
            if (InDesignMode)
            {
                Config = new SortRobotConfig();
            }
            Loaded += (s, e) =>
            {
                Config = JsonHelper.ReadJson<SortRobotConfig>(ConfigPath, true);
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

        protected override bool SelfCheck()
        {
            if (!ConnectDevice<SiemensPLC>(ref commPLC, Config.PLCConfig)) return false;
            if (!ConnectRFIDScan(ref commTrayScan, Config.TraycodeReaderConfig)) return false;
            if (!ConnectRFIDScan(ref commTrayScanTwo, Config.TrayTwocodeReaderConfig)) return false; 
            SystemToPC.SetSignalStatus(2, 1);

            //commPLC.Write(new WriteFormat() { Address = "", Value = 1 });
            ShowMsg("自检成功！");
            return true;
        }

        protected override bool Stop()
        {
            commPLC?.Write(new WriteFormat() { Address = "", Value = 0 });
            commPLC?.Disconnect(); 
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
            UIDataDisplay(ClawTrayBreak, ClawBatteryCodes); 
        }

        #endregion

        private void Initialzation()
        {
            PCtoPLC = new ObservableCollection<SignalItem>()
            {
                new SignalItem {Id = 1,Title = "上位机启动", Symbol = SymbolRegular.SoundWaveCircle24, Status = 1,SignalType =1 },
                new SignalItem {Id = 2,Title = "托盘扫码完成", Symbol = SymbolRegular.BarcodeScanner24, Status = 0,SignalType =1 },
                new SignalItem {Id = 3,Title = "电芯扫码完成", Symbol = SymbolRegular.BarcodeScanner24, Status = 0,SignalType =1 }, 
            };
            PLCtoPC = new ObservableCollection<SignalItem>()
            {
                new SignalItem {Id = 1,  Title = "自动", Symbol = SymbolRegular.Connected16, Status = 1 ,SignalType =2},
                new SignalItem {Id = 2,  Title = "报警", Symbol = SymbolRegular.Warning12, Status = 1,SignalType =2 },
                new SignalItem {Id = 3, Title = "初始化", Symbol = SymbolRegular.ArrowStepOver16, Status = 1,SignalType =2 },
                new SignalItem {Id = 4, Title = "初始化完成", Symbol = SymbolRegular.ArrowStepOver16, Status = 1,SignalType =2 },
                new SignalItem {Id = 5, Title="托盘请求扫码",Symbol=SymbolRegular.BarcodeScanner24,Status=1,SignalType=2},
                new SignalItem {Id = 6, Title="托盘分选完成",Symbol=SymbolRegular.CheckmarkCircle16,Status=1,SignalType=2}, 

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
            Config = JsonHelper.ReadJson<SortRobotConfig>(ConfigPath, true);
            Config.DeviceId = Config.PlcBindId;
            Alarms = GlobalPara.BaseDA.GetAlarms(Config.DeviceId);
            TrayOneBatteryCodes = GlobalPara.BaseDA.GetStackingTest(1, Config.ChannelCount);
            TrayTwoBatteryCodes = GlobalPara.BaseDA.GetStackingTest(2, Config.ChannelCount);
            GlobalPara.BaseDA.AlarmEndFromStart();
            LogName = "组盘机器人日志";

            TrayBreak1.SetTrayCode(Config.TrayBatteryCodeOne);
            TrayBreak2.SetTrayCode(Config.TrayBatteryCodeTwo);
             
            ClawBatteryCodes[0] = Config.ClawBatteryCodeOne;
            ClawBatteryCodes[1] = Config.ClawBatteryCodeTwo;
             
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
                ShowMsg("分选位触发重新扫码");
                TrayScanStep[0] = 0;
            }
            else
            if (TrayScanStep[1] == 99)
            {
                ShowMsg("复测位触发重新扫码");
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
        #endregion

        #endregion


        #region 数据读取

        /// <summary>
        /// 读取PLC数据
        /// </summary>
        /// <returns></returns>
        private bool ReadPLC()
        {

            var readPlcToPcResult = commPLC.Read(new ReadFormat() { Address = "", Length = 20, TypeCode = AddressType.Int16 });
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
            PLCReqTrayTwoScan = plcValues[17] == 1;
            PLCReqTrayTwoOK = plcValues[18] == 1;

            for (int i = 1; i <= plcValues.Length; i++)
            {
                if (i == 12) continue;
                int id = i > 12 ? i - 1 : i;

                PLCtoPC.SetSignalStatus(id, plcValues[i - 1]);
            }
            var readPcToPlcResult = commPLC.Read(new ReadFormat() { Address = "DB501", Length = 13, TypeCode = AddressType.Int16 });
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

            #region 分选位托盘请求扫码
            if (PLCReqTrayScan)
            {
                if (TrayScanStep[0] == 0)
                {
                    if (!string.IsNullOrWhiteSpace(TrayBreak1.GetTrayCode()))
                    {
                        ShowMsg($"分选位托盘获取条码成功[{TrayBreak1.GetTrayCode()}]");
                        TrayScanStep[0] = 2;
                    }
                    else
                    {
                        if (commTrayScan.Connection(out string msg))
                        {
                            commTrayScan.Init();
                            TrayScanStep[0] = 1;
                            ShowMsg("分选位托盘扫码枪开始扫码");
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
                            ShowMsg($"分选位托盘获取条码成功[{code}]");
                            TrayBreak1.SetTrayCode(code);
                            Config.TrayBatteryCodeOne = code;
                            WriteConfig(Config);
                            TrayScanStep[0] = 2;
                        }
                        else
                        {
                            ShowError($"分选位托盘获取条码失败[{code}]");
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

                            var result = commPLC.Write(new WriteFormat { Address = "DB501.30", Value = Encoding.UTF8.GetBytes(TrayBreak1.GetTrayCode()) });
                            if (result.IsSuccess)
                                ShowMsg("分选位托盘校验成功，发送PLC条码成功");
                            else
                                ShowError($"分选位托盘获取条码成功，发送PLC条码失败");

                        }
                        //else 
                        TrayScanStep[0] = 100;
                    }
                    else
                    {
                        var result = commPLC.Write(new WriteFormat { Address = "DB501.30", Value = Encoding.UTF8.GetBytes(TrayBreak1.GetTrayCode()) });
                        if (result.IsSuccess)
                            ShowMsg($"分选位托盘获取条码成功，发送PLC指令成功");
                        else
                            ShowError($"分选位托盘获取条码成功，发送PLC指令失败");
                    }
                }
                if (TrayScanStep[0] == 99)
                {
                    ShowMsg($"分选位托盘获取条码失败,请人工处理或重新扫码");
                }
                if (TrayScanStep[0] == 100)
                {
                    var result = commPLC.Write(new WriteFormat { Address = "DB501.30", Value = 2 });
                    if (result.IsSuccess)
                        ShowMsg($"分选位托盘获取条码失败，发送PLC指令成功");
                    else
                        ShowError($"分选位托盘获取条码失败，发送PLC指令失败");
                }
            }
            else
            {
                TrayScanStep[0] = 0;
            }
            #endregion
            #region 复测位托盘请求扫码
            if (PLCReqTrayTwoScan)
            {
                if (TrayScanStep[1] == 0)
                {
                    if (!string.IsNullOrWhiteSpace(TrayBreak2.GetTrayCode()))
                    {
                        ShowMsg($"复测位托盘获取条码成功[{TrayBreak2.GetTrayCode()}]");
                        TrayScanStep[1] = 2;
                    }
                    else
                    {
                        if (commTrayScanTwo.Connection(out string msg))
                        {
                            commTrayScanTwo.Init();
                            TrayScanStep[1] = 1;
                            ShowMsg("复测位托盘扫码枪开始扫码");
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
                            ShowMsg($"复测位托盘获取条码成功[{code}]");
                            TrayBreak2.SetTrayCode(code);
                            Config.TrayBatteryCodeTwo = code;
                            WriteConfig(Config);
                            TrayScanStep[1] = 2;
                        }
                        else
                        {
                            ShowError($"复测位托盘获取条码失败[{code}]");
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
                            var result = commPLC.Write(new WriteFormat { Address = "DB501.34", Value = Encoding.UTF8.GetBytes(TrayBreak2.GetTrayCode()) });
                            if (result.IsSuccess)
                                ShowMsg("复测位托盘校验成功，发送PLC指令成功");
                            else
                                ShowError($"复测位托盘获取条码成功，发送PLC指令失败");

                        }
                        //else 
                        TrayScanStep[1] = 100;
                    }
                    else
                    {
                        var result = commPLC.Write(new WriteFormat { Address = "DB501.34", Value = Encoding.UTF8.GetBytes(TrayBreak2.GetTrayCode()) });
                        if (result.IsSuccess)
                            ShowMsg($"复测位托盘获取条码成功，发送PLC指令成功");
                        else
                            ShowError($"复测位托盘获取条码成功，发送PLC指令失败");
                    }
                }
                if (TrayScanStep[1] == 99)
                {
                    ShowMsg($"复测位托盘获取条码失败，请人工处理或重新扫码");
                }
                if (TrayScanStep[1] == 100)
                {
                    var result = commPLC.Write(new WriteFormat { Address = "DB501.34", Value = 2 });
                    if (result.IsSuccess)
                        ShowMsg($"复测位托盘获取条码失败，发送PLC指令成功");
                    else
                        ShowError($"复测位托盘获取条码失败，发送PLC指令失败");
                }
            }
            else
            {
                TrayScanStep[1] = 0;
            }
            #endregion
            #region 分选位拆盘完成
            if (PLCReqTrayOK)
            {
                if (!Config.OfflineMode)
                {
                    //var apiresult = BindTaryToFMS(TrayOneBatteryCodes, TrayBreak1);
                    //if (apiresult.code == 200)
                    //{
                    //    var result = commPLC.Write(new WriteFormat { Address = "DB501.32", Value = 1 });
                    //    if (result.IsSuccess)
                    //    {
                    //        ShowMsg($"托盘1组盘完成，上传FMS成功");
                    //        Config.TrayBatteryCodeOne = "";
                    //        TrayBreak1.SetTrayCode(Config.TrayBatteryCodeOne);
                    //        TrayOneBatteryCodes = GlobalPara.BaseDA.ClearSTackTest(1, Config.ChannelCount);
                    //        UIDataDisplay(TrayBreak1, TrayOneBatteryCodes);
                    //        WriteConfig(Config);
                    //        ShowMsg($"托盘1组盘完成，发送PLC指令成功");
                    //    }
                    //    else
                    //        ShowError($"托盘1组盘完成，发送PLC指令失败");
                    //}
                    //else
                    //    ShowError($"托盘1组盘完成，上传FMS失败[{apiresult.msg}]，请人工处理");


                }
                else
                {
                    var result = commPLC.Write(new WriteFormat { Address = "DB501.32", Value = 1 });
                    if (result.IsSuccess)
                    {
                        Config.TrayBatteryCodeOne = "";
                        TrayBreak1.SetTrayCode(Config.TrayBatteryCodeOne);
                        TrayOneBatteryCodes = GlobalPara.BaseDA.ClearSTackTest(1, Config.ChannelCount);
                        UIDataDisplay(TrayBreak1, TrayOneBatteryCodes);
                        WriteConfig(Config);
                        ShowMsg($"托盘1组盘完成，发送PLC指令成功");
                    }
                    else
                        ShowError($"托盘1组盘完成，发送PLC指令失败");
                }

            }
            #endregion
            #region 复测位托盘组盘完成
            if (PLCReqTrayTwoOK)
            {
                if (!Config.OfflineMode)
                {
                    //var apiresult = BindTaryToFMS(TrayTwoBatteryCodes, TrayBreak2);
                    //if (apiresult.code == 200)
                    //{
                    //    ShowMsg($"复测位托盘组盘完成，上传FMS成功");
                    //    var result = commPLC.Write(new WriteFormat { Address = "DB501.36", Value = 1 });
                    //    if (result.IsSuccess)
                    //    {
                    //        Config.TrayBatteryCodeTwo = "";
                    //        TrayBreak2.SetTrayCode(Config.TrayBatteryCodeTwo);
                    //        TrayTwoBatteryCodes = GlobalPara.BaseDA.ClearSTackTest(2, Config.ChannelCount);
                    //        UIDataDisplay(TrayBreak2, TrayTwoBatteryCodes);
                    //        WriteConfig(Config);
                    //        ShowMsg($"复测位托盘组盘完成，发送PLC指令成功");
                    //    }
                    //    else
                    //        ShowError($"复测位托盘组盘完成，发送PLC指令失败");
                    //}
                    //else
                    //    ShowError($"复测位托盘组盘完成，上传FMS失败[{apiresult.msg}]，请人工处理");
                }
                else
                {
                    var result = commPLC.Write(new WriteFormat { Address = "DB501.36", Value = 1 });
                    if (result.IsSuccess)
                    {
                        Config.TrayBatteryCodeTwo = "";
                        TrayBreak2.SetTrayCode(Config.TrayBatteryCodeTwo);
                        TrayTwoBatteryCodes = GlobalPara.BaseDA.ClearSTackTest(2, Config.ChannelCount);
                        UIDataDisplay(TrayBreak2, TrayTwoBatteryCodes);
                        WriteConfig(Config);
                        ShowMsg($"复测位托盘组盘完成，发送PLC指令成功");
                    }
                    else
                        ShowError($"复测位托盘组盘完成，发送PLC指令失败");
                }
            }
            #endregion
        }
        #endregion

        #region 转换 
        public static byte[] StringsToBytes(List<wcs_break_test> data)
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
                Dt = null,
                DeviceId = Config.DeviceId
            });
        }

        #endregion
    }
}
