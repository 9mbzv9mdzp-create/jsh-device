using Communication;
using Communication.Base;
using Communication.Configs;
using Communication.PLC;
using Communication.SerialPortm;
using DataBase.Entity;
using JSH.Device.Configs.PNNailALRestrictConfig;
using JSH.Device.Configs.RobotConfig;
using JSH.Device.Controls;
using JSH.Device.Tools.ScannerBase;
using MySqlX.XDevAPI.Common;
using System;
using System.Collections.Generic;
using System.Collections.ObjectModel;
using System.IO;
using System.IO.Ports;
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
using Wpf.Ui.Controls;
using static System.Runtime.CompilerServices.RuntimeHelpers;

namespace JSH.Device.View
{
    /// <summary>
    /// PlugUnplugNailAndAddLiftRestrictView.xaml 的交互逻辑
    /// </summary>
    public partial class PlugUnplugNailAndAddLiftRestrictView : DeviceControl
    { 
        public override string ConfigPath => Directory.GetCurrentDirectory() + @"\JSH_PNNailALRestrict.json";
        #region 字段

        private PNNailALRestrictConfig config;
        /// <summary>
        /// 插钉PLC
        /// </summary>
        private CommunicationBase commPLCPN;
        /// <summary>
        /// 拔钉PLC
        /// </summary>
        private CommunicationBase commPLCUN;
        /// <summary>
        /// 拘束PLC
        /// </summary>
        private CommunicationBase commPLCJS;
        /// <summary>
        /// PLC报警
        /// </summary>
        private List<wcs_alarm_dic> Alarms;
        /// <summary>
        /// PLC自动
        /// </summary>
        private bool pLCAuto;
        /// <summary>
        /// 插钉扫码枪
        /// </summary>
        private RFIDTCPReader commPNScan;
        /// <summary>
        /// 拔钉扫码枪
        /// </summary>
        private RFIDTCPReader commUNScan;
        /// <summary>
        /// 加拘扫码枪
        /// </summary>
        private RFIDTCPReader commARScan;
        /// <summary>
        /// 解拘扫码枪
        /// </summary>
        private RFIDTCPReader commLRScan;
        /// <summary>
        /// 托盘扫码流程步 1：插钉 2：拔钉 3：加拘 4：解拘
        /// </summary>
        private int[] TrayScanStep = new int[4];
        /// <summary>
        /// 出盘流程步 1：插钉 2：拔钉 3：加拘 4：解拘
        /// </summary>
        private int[] EndTrayStep = new int[4];
        /// <summary>
        /// 插钉电芯信息
        /// </summary>
        private List<wcs_pnnailalrestrict_test> BattDataPN;
        /// <summary>
        /// 拔钉电芯信息
        /// </summary>
        private List<wcs_pnnailalrestrict_test> BattDataUN;
        /// <summary>
        /// 加拘电芯信息
        /// </summary>
        private List<wcs_pnnailalrestrict_test> BattDataAR;
        /// <summary>
        /// 解拘电芯信息
        /// </summary>
        private List<wcs_pnnailalrestrict_test> BattDataLR;
        /// <summary>
        /// UPS
        /// </summary>
        SerialPortComm commUPS;

        #endregion
        #region 属性
        public PNNailALRestrictConfig Config
        {
            get => config;
            set => SetProperty(ref config, value);
        }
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
            }
        }
        /// <summary>
        /// PLC报警
        /// </summary>
        public bool PLCAlarm { get; set; }
        /// <summary>
        /// 请求插钉扫码
        /// </summary>
        public bool PLCReqTrayPNScan { get; set; }
        /// <summary>
        /// 请求拔钉扫码
        /// </summary>
        public bool PLCReqTrayUNScan { get; set; }
        /// <summary>
        /// 请求加拘扫码
        /// </summary>
        public bool PLCReqTrayARScan { get; set; }
        /// <summary>
        /// 请求解拘扫码
        /// </summary>
        public bool PLCReqTrayLRScan { get; set; }
        /// <summary>
        /// 插钉完成
        /// </summary>
        public bool PLCReqTrayPNOK { get; set; }
        /// <summary>
        /// 插钉异常排出
        /// </summary>
        public bool PLCReqTrayPNError { get; set; }
        /// <summary>
        /// 拔钉完成
        /// </summary>
        public bool PLCReqTrayUNOK { get; set; }
        /// <summary>
        /// 拔钉异常排出
        /// </summary>
        public bool PLCReqTrayUNError { get; set; }
        /// <summary>
        /// 加拘完成
        /// </summary>
        public bool PLCReqTrayAROK { get; set; }
        /// <summary>
        /// 加拘异常排出
        /// </summary>
        public bool PLCReqTrayARError { get; set; }
        /// <summary>
        /// 解拘完成
        /// </summary>
        public bool PLCReqTrayLROK { get; set; }
        /// <summary>
        /// 解拘异常排出
        /// </summary>
        public bool PLCReqTrayLRError { get; set; }
        #endregion
        #endregion
        public PlugUnplugNailAndAddLiftRestrictView()
        {
            InitializeComponent();
            if (InDesignMode)
            {
                Config = new PNNailALRestrictConfig();
            }
            Loaded += (s, e) =>
            {
                Config = JsonHelper.ReadJson<PNNailALRestrictConfig>(ConfigPath, true);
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
        protected override void Run()
        {
            if (!ReadPLC())
            {
                return;
            } 
            if (!PLCAuto)
            {
                ShowMsg("PLC不在自动状态！");
                return;
            }  
            if (PLCAlarm)
            {
                ShowError("PLC报警中");
                return;
            }
            Main();
        }

        protected override bool SelfCheck()
        { 
            if (!ConnectSerial(ref commUPS, Config.UPSConfig)) return false;
            if (Config.PLCPNConfig.Enanble)
            {
                if (!ConnectDevice<SiemensPLC>(ref commPLCPN, Config.PLCPNConfig)) return false;
                if (!ConnectRFIDScan(ref commPNScan, Config.TraycodeReaderPNConfig)) return false;
                commPLCPN.Write(new WriteFormat() { Address = "DB501.0", Value = 1 });
            }
            if (Config.PLCUNConfig.Enanble)
            {
                if (!ConnectDevice<SiemensPLC>(ref commPLCUN, Config.PLCUNConfig)) return false;
                if (!ConnectRFIDScan(ref commUNScan, Config.TraycodeReaderUNConfig)) return false;
                commPLCUN.Write(new WriteFormat() { Address = "DB501.0", Value = 1 });
            }
            if (Config.PLCJSConfig.Enanble)
            {
                if (!ConnectDevice<SiemensPLC>(ref commPLCJS, Config.PLCJSConfig)) return false;
                if (!ConnectRFIDScan(ref commARScan, Config.TraycodeReaderARConfig)) return false;
                if (!ConnectRFIDScan(ref commLRScan, Config.TraycodeReaderLRConfig)) return false;
                commPLCJS.Write(new WriteFormat() { Address = "DB501.0", Value = 1 });
            } 
            SystemToPC.SetSignalStatus(2, 1);
            SystemToPC.SetSignalStatus(1, Config.OfflineMode ? 0 : 1);
            ShowMsg("自检成功！");
            return true;
        }

        protected override bool Stop()
        {
            commUPS?.Disconnect();
            if (Config.PLCPNConfig.Enanble)
            {
                commPLCPN?.Write(new WriteFormat() { Address = "DB501.0", Value = 0 });
                commPLCPN?.Disconnect();
                commPNScan?.Disconnection();
            }
            if (Config.PLCUNConfig.Enanble)
            {
                commPLCUN?.Write(new WriteFormat() { Address = "DB501.0", Value = 0 });
                commPLCUN?.Disconnect();
                commUNScan?.Disconnection();
            }
            if (Config.PLCJSConfig.Enanble)
            { 
                commPLCJS?.Write(new WriteFormat() { Address = "DB501.0", Value = 0 });
                commPLCJS?.Disconnect();
                commARScan?.Disconnection();
                commLRScan?.Disconnection();
            }  
            SystemToPC.SetAllStatus(0);
            PLCtoPC.SetAllStatus(0);
            PCtoPLC.SetAllStatus(0);
            cahceMsg.Clear();
            ShowError("停止运行！");
            return true;
        }
        #endregion
        #region 私有方法

        #region 界面
        /// <summary>
        /// 界面托盘条码处理
        /// </summary>
        /// <param name="tray"></param>
        /// <param name="BreakTests"></param>
        void UIDataDisplay(Tray tray, List<wcs_pnnailalrestrict_test> BreakTests)
        {
            tray.SetCell(BreakTests);
        }
        /// <summary>
        /// 界面所有条码显示
        /// </summary>
        void UIDataShow()
        {
            if (Config.PLCPNConfig == null) return;
            if (Config.PLCPNConfig.Enanble)
                TrayBreak1.SetCell(BattDataPN);
            if(Config.PLCUNConfig.Enanble)
                TrayBreak1.SetCell(BattDataUN);
            if (Config.PLCJSConfig.Enanble)
            {
                TrayBreak1.SetCell(BattDataAR);
                TrayBreak2.SetCell(BattDataLR);
            }
        }
        #endregion
        private void Initialzation()
        {
            PCtoPLC = new ObservableCollection<SignalItem>()
            {
                new SignalItem {Id = 1, Title = "上位机启动", Symbol = SymbolRegular.SoundWaveCircle24, Status = 0,SignalType =1 },
                new SignalItem {Id = 2,Title = "插钉扫码完成", Symbol = SymbolRegular.BarcodeScanner24, Status = 0,SignalType =1 },
                new SignalItem {Id = 3,Title = "拔钉扫码完成", Symbol = SymbolRegular.BarcodeScanner24, Status = 0,SignalType =1 },
                new SignalItem {Id = 4,Title = "加拘扫码完成", Symbol = SymbolRegular.BarcodeScanner24, Status = 0,SignalType =1 },
                new SignalItem {Id = 5,Title = "解拘扫码完成", Symbol = SymbolRegular.BarcodeScanner24, Status = 0,SignalType =1 },
            };
            PLCtoPC = new ObservableCollection<SignalItem>()
            {
                new SignalItem {Id = 1,  Title = "自动", Symbol = SymbolRegular.Connected16, Status = 0 ,SignalType =2},
                new SignalItem {Id = 2,  Title = "报警", Symbol = SymbolRegular.Warning12, Status = 0,SignalType =2 },
                new SignalItem {Id = 3, Title="插钉请求扫码",Symbol=SymbolRegular.BarcodeScanner24,Status = 0,SignalType=2},
                new SignalItem {Id = 4, Title="拔钉请求扫码",Symbol=SymbolRegular.BarcodeScanner24,Status = 0,SignalType=2},
                new SignalItem {Id = 5, Title="加拘请求扫码",Symbol=SymbolRegular.BarcodeScanner24,Status = 0,SignalType=2},
                new SignalItem {Id = 6, Title="解拘请求扫码",Symbol=SymbolRegular.BarcodeScanner24,Status = 0,SignalType=2},
                new SignalItem {Id = 7,  Title="插钉出盘",Symbol=SymbolRegular.ArrowUp16,Status = 0,SignalType=2},
                new SignalItem {Id = 8,  Title="拔钉出盘",Symbol=SymbolRegular.ArrowDown16,Status = 0,SignalType=2},
                new SignalItem {Id = 9,  Title="加拘出盘",Symbol=SymbolRegular.ArrowUp16,Status = 0,SignalType=2},
                new SignalItem {Id = 10,  Title="解拘出盘",Symbol=SymbolRegular.ArrowDown16,Status = 0,SignalType=2},
            };
            SystemToPC = new ObservableCollection<SignalItem>()
            {
                 new SignalItem { Id =1,Title = "MES", Symbol = SymbolRegular.CheckmarkCircle24, Status = 0 ,SignalType =2},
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
            Config = JsonHelper.ReadJson<PNNailALRestrictConfig>(ConfigPath, true);
            WriteConfig(Config);
            Alarms = GlobalPara.BaseDA.GetAlarms(Config.DeviceId);
            BattDataPN = GlobalPara.BaseDA.GetPNNailALRestrictTest(1,Config.ChannelCount);
            BattDataUN = GlobalPara.BaseDA.GetPNNailALRestrictTest(2, Config.ChannelCount);
            BattDataAR = GlobalPara.BaseDA.GetPNNailALRestrictTest(3, Config.ChannelCount);
            BattDataLR = GlobalPara.BaseDA.GetPNNailALRestrictTest(4, Config.ChannelCount);
            GlobalPara.BaseDA.AlarmEndFromStart();
            GlobalPara.BaseDA.ClearBreakH();
            LogName = "插拔钉加解拘日志";

            TrayBreak1.CellCount = Config.ChannelCount;
            TrayBreak2.CellCount = Config.ChannelCount;

            if (Config.PLCPNConfig != null && Config.PLCUNConfig != null && Config.PLCJSConfig != null)
            { 
                if (Config.PLCPNConfig.Enanble)
                    TrayBreak1.SetTrayCode(Config.TrayCodePN);
                if (Config.PLCUNConfig.Enanble)
                    TrayBreak1.SetTrayCode(Config.TrayCodeUN);
                if (Config.PLCJSConfig.Enanble)
                {
                    TrayBreak1.SetTrayCode(Config.TrayCodeAR);
                    TrayBreak2.SetTrayCode(Config.TrayCodeLR);
                }
            }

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
        bool ConnectRFIDScan(ref RFIDTCPReader reader, ModelbusConfig config)
        {
            reader = new RFIDTCPReader(config);
            if (!reader.Connection(out string msg))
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
                ShowMsg("插钉触发重新扫码");
                TrayScanStep[0] = 0;
            }
            else
            if (TrayScanStep[1] == 5)
            {
                ShowMsg("拔钉触发重新扫码");
                TrayScanStep[1] = 0;
            }
            else
            if (TrayScanStep[2] == 5)
            {
                ShowMsg("加拘触发重新扫码");
                TrayScanStep[2] = 0;
            }
            else
            if (TrayScanStep[3] == 5)
            {
                ShowMsg("解拘触发重新扫码");
                TrayScanStep[3] = 0;
            }
            else
                ShowMsg("非扫码失败状态，无法重新扫码");

        }
        public void TrayOneKeyDown(object sender, KeyEventArgs e)
        {
            if (e.Key == Key.Enter)
            {
                if (TrayScanStep[0] != 5 || TrayScanStep[1] != 5 || TrayScanStep[2] != 5)
                    return;
                if (TrayBreak1.GetTrayCode().Length < 5)
                {
                    ShowError($"[{TrayBreak1.TrayTitle}]输入的条码不合法，请重新输入");
                    return;
                }
                if (Config.PLCJSConfig.Enanble)
                {
                    Config.TrayCodeAR = TrayBreak1.GetTrayCode();
                    ShowMsg($"加拘手动补码：[{Config.TrayCodeAR}]");
                    WriteConfig(Config);
                    TrayScanStep[2] = 2;
                    TrayBreak1.SetReadOnly(true);
                }
                else if (Config.PLCUNConfig.Enanble)
                {
                    Config.TrayCodeUN = TrayBreak1.GetTrayCode();
                    ShowMsg($"拔钉手动补码：[{Config.TrayCodeUN}]");
                    WriteConfig(Config);
                    TrayScanStep[1] = 2;
                    TrayBreak1.SetReadOnly(true);
                }
                else
                {
                    Config.TrayCodePN = TrayBreak1.GetTrayCode();
                    ShowMsg($"插钉手动补码：[{Config.TrayCodePN}]");
                    WriteConfig(Config);
                    TrayScanStep[0] = 2;
                    TrayBreak1.SetReadOnly(true);
                }

            }
        }
        public void TrayTwoKeyDown(object sender, KeyEventArgs e)
        {
            if (e.Key == Key.Enter)
            {
                if (TrayScanStep[3] != 5)
                    return;
                if (TrayBreak2.GetTrayCode().Length < 5)
                {
                    ShowError($"[{TrayBreak2.TrayTitle}]输入的条码不合法，请重新输入");
                    return;
                }
                Config.TrayCodeLR = TrayBreak2.GetTrayCode();
                ShowMsg($"手动补码：{Config.TrayCodeLR}");
                WriteConfig(Config);
                TrayScanStep[3] = 2;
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
            if (Config.PLCPNConfig.Enanble)
            { 
                var readPlcToPcResult = commPLCPN.Read(new ReadFormat() { Address = "DB500.0", Length = 10, TypeCode = AddressType.Int16 });
                if (!readPlcToPcResult.IsSuccess)
                {
                    ShowError($"读取PLC->PC失败，{readPlcToPcResult.Message}");
                    return false;
                }
                var plcValues = readPlcToPcResult.Results.OfType<short>().ToArray();
                PLCAuto = plcValues[0] == 1;
                PLCAlarm = plcValues[1] == 1;
                PLCReqTrayPNScan = plcValues[2] == 1;
                PLCReqTrayPNOK = plcValues[3] == 1;
                PLCReqTrayPNError = plcValues[3] == 2; 

                for (int i = 1; i <= plcValues.Length; i++)
                {
                    if (i > 6 && i < 15) continue;
                    PLCtoPC.SetSignalStatus(i, plcValues[i - 1] > 2 ? plcValues[i - 1] > 0 ? 1 : 0 : plcValues[i - 1]);
                }
                var readPcToPlcResult = commPLCPN.Read(new ReadFormat() { Address = "DB501.0", Length = 7, TypeCode = AddressType.Int16 });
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
                ReadAlarm(Alarms,commPLCPN);
                return true;
            }
            if (Config.PLCUNConfig.Enanble)
            {
                var readPlcToPcResult = commPLCUN.Read(new ReadFormat() { Address = "DB500.0", Length = 10, TypeCode = AddressType.Int16 });
                if (!readPlcToPcResult.IsSuccess)
                {
                    ShowError($"读取PLC->PC失败，{readPlcToPcResult.Message}");
                    return false;
                }
                var plcValues = readPlcToPcResult.Results.OfType<short>().ToArray();
                PLCAuto = plcValues[0] == 1;
                PLCAlarm = plcValues[1] == 1;
                PLCReqTrayUNScan = plcValues[2] == 1;
                PLCReqTrayUNOK = plcValues[3] == 1;
                PLCReqTrayUNError = plcValues[3] == 2;

                for (int i = 1; i <= plcValues.Length; i++)
                {
                    if (i > 6 && i < 15) continue;
                    PLCtoPC.SetSignalStatus(i, plcValues[i - 1] > 2 ? plcValues[i - 1] > 0 ? 1 : 0 : plcValues[i - 1]);
                }
                var readPcToPlcResult = commPLCUN.Read(new ReadFormat() { Address = "DB501.0", Length = 7, TypeCode = AddressType.Int16 });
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
                ReadAlarm(Alarms, commPLCUN);
                return true;
            }
            if (Config.PLCJSConfig.Enanble)
            {
                var readPlcToPcResult = commPLCJS.Read(new ReadFormat() { Address = "DB500.0", Length = 10, TypeCode = AddressType.Int16 });
                if (!readPlcToPcResult.IsSuccess)
                {
                    ShowError($"读取PLC->PC失败，{readPlcToPcResult.Message}");
                    return false;
                }
                var plcValues = readPlcToPcResult.Results.OfType<short>().ToArray();
                PLCAuto = plcValues[0] == 1;
                PLCAlarm = plcValues[1] == 1;
                PLCReqTrayARScan = plcValues[2] == 1;
                PLCReqTrayAROK = plcValues[3] == 1;
                PLCReqTrayARError = plcValues[3] == 2;
                PLCReqTrayLRScan = plcValues[4] == 1;
                PLCReqTrayLROK = plcValues[5] == 1;
                PLCReqTrayLRError = plcValues[5] == 2;

                for (int i = 1; i <= plcValues.Length; i++)
                {
                    if (i > 6 && i < 15) continue;
                    PLCtoPC.SetSignalStatus(i, plcValues[i - 1] > 2 ? plcValues[i - 1] > 0 ? 1 : 0 : plcValues[i - 1]);
                }
                var readPcToPlcResult = commPLCJS.Read(new ReadFormat() { Address = "DB501.0", Length = 7, TypeCode = AddressType.Int16 });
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
                ReadAlarm(Alarms, commPLCJS);
                return true;
            }
            return false;
        }
        void Main()
        {
            #region 扫码请求
            if (PLCReqTrayPNScan)
            {
                TrayScan(1, ref TrayScanStep[0], ref commPNScan, ref BattDataPN, ref commPLCPN);
            }
            else { TrayScanStep[0] = 0; }
            if (PLCReqTrayUNScan)
            {
                TrayScan(2, ref TrayScanStep[1], ref commUNScan, ref BattDataUN, ref commPLCUN);
            }
            else { TrayScanStep[1] = 0; }
            if (PLCReqTrayARScan)
            {
                TrayScan(3, ref TrayScanStep[2], ref commARScan, ref BattDataAR, ref commPLCJS);
            }
            else { TrayScanStep[2] = 0; }
            if (PLCReqTrayLRScan)
            {
                TrayScan(4, ref TrayScanStep[3], ref commLRScan, ref BattDataLR, ref commPLCJS);
            }
            else { TrayScanStep[3] = 0; }
            #endregion
            #region 出盘
            if (PLCReqTrayPNOK||PLCReqTrayPNError)
            {
                TrayEnd(1, ref EndTrayStep[0], ref BattDataPN, ref commPLCPN);
            }
            else { EndTrayStep[0] = 0; }
            if (PLCReqTrayUNOK || PLCReqTrayUNError)
            {
                TrayEnd(2, ref EndTrayStep[1], ref BattDataUN, ref commPLCUN);
            }
            else { EndTrayStep[1] = 0; }
            if (PLCReqTrayAROK || PLCReqTrayARError)
            {
                TrayEnd(3, ref EndTrayStep[2], ref BattDataAR, ref commPLCJS);
            }
            else { EndTrayStep[2] = 0; }
            if (PLCReqTrayLROK || PLCReqTrayLRError)
            {
                TrayEnd(4, ref EndTrayStep[3], ref BattDataLR, ref commPLCJS);
            }
            else { EndTrayStep[3] = 0; }
            #endregion
        }
        /// <summary>
        /// 托盘扫码
        /// </summary>
        /// <param name="trayNo"></param>
        /// <param name="scanStatus"></param>
        /// <param name="commScan"></param>
        /// <param name="datas"></param>
        /// <param name="commPLC"></param>
        private void TrayScan(int trayNo, ref int scanStatus, ref RFIDTCPReader commScan, ref List<wcs_pnnailalrestrict_test> datas,ref CommunicationBase commPLC)
        {
            string name = trayNo == 1 ? "插钉" : trayNo == 2 ? "拔钉" : trayNo == 3 ? "加拘" : "解拘";
            string traycodeBlock = trayNo == 1 ? "DB504.128" : trayNo == 2 ? "DB504.160" : trayNo == 3 ? "DB504.192" : "DB504.224";
            string batttypeBlock = trayNo == 1 ? "DB501.64" : "DB501.192";
            string battcodeBlock = trayNo == 1 ? "DB504.256" : "DB504.2304";
            string scanEndBlock = trayNo == 1 ? "DB501.30" : trayNo == 2 ? "DB501.34" : trayNo == 3 ? "DB501.38" : "DB501.42";
            string trayCode = string.Empty;
            Tray tray = trayNo == 1 ? TrayBreak1 : trayNo == 2 ? TrayBreak2 : trayNo == 3 ? TrayBreak1 : TrayBreak2;
            if (scanStatus == 0)
            {
                if (Config.OfflineMode)
                {
                    trayCode = trayNo == 1 ? Config.TrayCodePN = "TestCode1" :
                        trayNo == 2 ? Config.TrayCodeUN = "TestCode2" :
                        trayNo == 3 ? Config.TrayCodeAR = "TestCode3" : Config.TrayCodeLR = "TestCode4";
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
                        var str = trayNo == 1 ? Config.TrayCodePN = code :
                        trayNo == 2 ? Config.TrayCodeUN = code :
                        trayNo == 3 ? Config.TrayCodeAR = code : Config.TrayCodeLR = code;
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
                        var testbatt = new wcs_pnnailalrestrict_test
                        {
                            ID = i + 1,
                            BatteryCode = "testcode" + DateTime.Now.ToString("yyyyMMddHHmm") + (i + 1),
                            ChannelNo = i + 1,
                            TestTime = DateTime.Now,
                            TrayCode = tray.GetTrayCode(),
                            TrayType = trayNo,
                        };
                        datas[i] = testbatt;
                    }
                    foreach (var item in datas)
                    {
                        GlobalPara.BaseDA.AddPNNailALRestrictTest(item);
                    }
                    UIDataDisplay(tray, datas);
                    scanStatus = 3;
                }
                else
                {
                    //MES校验
                    if (true)
                    {
                        scanStatus = 3;
                    }
                    else
                    {
                        //ShowError($"{name}{tray.GetTrayCode()}校验失败,msg:{result.msg}，修改异常盘");
                        //scanStatus = 10;

                    }
                }
            }
            if (scanStatus == 3)
            {
                //发送托盘条码，电芯条码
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

        /// <summary>
        /// 流程结束
        /// </summary>
        /// <param name="trayNo">类型</param>
        /// <param name="endTrayStatus">流程步</param>
        /// <param name="datas">条码数据</param>
        /// <param name="commPLC">PLC</param>
        private void TrayEnd(int trayNo, ref int endTrayStatus, ref List<wcs_pnnailalrestrict_test> datas, ref CommunicationBase commPLC)
        {
            string name = trayNo == 1 ? "插钉" : trayNo == 2 ? "拔钉" : trayNo == 3 ? "加拘" : "解拘";
            string trayEndBlock = trayNo == 1 ? "DB501.32" : trayNo == 2 ? "DB501.36" : trayNo == 3 ? "DB501.40" : "DB501.44";
            Tray tray = trayNo == 1 ? TrayBreak1 : trayNo == 2 ? TrayBreak2 : trayNo == 3 ? TrayBreak1 : TrayBreak2;
            if (trayNo == 1 && PLCReqTrayPNError)
            {
                endTrayStatus = 98;
            }
            if (trayNo == 2 && PLCReqTrayUNError)
            {
                endTrayStatus = 98;
            }
            if (trayNo == 3 && PLCReqTrayARError)
            {
                endTrayStatus = 98;
            }
            if (trayNo == 4 && PLCReqTrayLRError)
            {
                endTrayStatus = 98;
            }
            if (endTrayStatus == 0)
            {
                if (Config.OfflineMode)
                {
                    endTrayStatus = 100;
                    ShowMsg($"{name}完成，[{tray.GetTrayCode()}]PLC请求出盘,本地模式");
                }
                else
                {
                    //MES校验
                    if (true)
                    {

                        foreach (var item in datas) 
                            GlobalPara.BaseDA.AddPNNailALRestrictH(item);
                        GlobalPara.BaseDA.ClearPNNailALRestrictTest(trayNo, Config.ChannelCount);
                    }
                    else
                    {
                        //ShowMsg($"{name}[{tray.GetTrayCode()}]MES校验失败,msg:{result.msg}，修改异常盘");
                        //endTrayStatus = 99;
                    }
                }
            }
            if (endTrayStatus == 98)
            {
                if (commPLC.Write(new WriteFormat { Address = trayEndBlock, Value = 2 }).IsSuccess)
                    ShowMsg($"{name}[{tray.GetTrayCode()}]PLC异常排出指令回复成功");
                else
                    ShowError($"{name}[{tray.GetTrayCode()}]PLC异常排出指令回复失败");
            }
            if (endTrayStatus == 99)
            {
                if (commPLC.Write(new WriteFormat { Address = trayEndBlock, Value = 2 }).IsSuccess)
                    ShowMsg($"{name}[{tray.GetTrayCode()}]请求异常排出，发送PLC指令成功");
                else
                    ShowError($"{name}[{tray.GetTrayCode()}请求异常排出，发送PLC指令失败");
            }
            if (endTrayStatus == 100)
            {
                if (commPLC.Write(new WriteFormat { Address = trayEndBlock, Value = 1 }).IsSuccess)
                {
                    var str = trayNo == 1 ? Config.TrayCodePN = "" :
                        trayNo == 2 ? Config.TrayCodeUN = "" :
                        trayNo == 3 ? Config.TrayCodeAR = "" : Config.TrayCodeLR = "";
                    tray.SetTrayCode(str); 
                    WriteConfig(Config);
                    ShowMsg($"{name}[{tray.GetTrayCode()}]允许出盘，发送PLC指令成功");
                }
                else
                    ShowError($"{name}[{tray.GetTrayCode()}]允许出盘，发送PLC指令失败");
            }
        }

        #endregion
        #endregion

        #region UI 事件
        private void BtnData_Click(object sender, RoutedEventArgs e)
        {
            GlobalPara.NavigateViewPara("11", new View.InternalView.DeviceData()
            {
                Dt = GlobalPara.BaseDA.GetDTPNNailALRestrictH("", "", "", ""),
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
    }
}
