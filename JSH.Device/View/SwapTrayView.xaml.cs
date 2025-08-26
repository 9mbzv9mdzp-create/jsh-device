using Communication;
using Communication.Base;
using Communication.Configs;
using Communication.SerialPortm;
using DataBase.Entity;
using Helper;
using JSH.Device.Configs.RobotConfig;
using JSH.Device.Controls;
using JSH.Device.Tools.Helper.Models;
using JSH.Device.Tools.ScannerBase;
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
using Utility.Extensions;
using Utility;
using Wpf.Ui.Controls;

namespace JSH.Device.View
{
    /// <summary>
    /// SwapTrayView.xaml 的交互逻辑
    /// </summary>
    public partial class SwapTrayView :DeviceControl
    {
        public override string ConfigPath => Directory.GetCurrentDirectory() + @"\JSH_SwapTrayConfig.json";
        #region 字段 

        private SwapTrayConfig config;

      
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
        public SwapTrayConfig Config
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
        /// <summary>
        /// 托盘2组盘完成
        /// </summary>
        public bool PLCReqTrayTwoOK { get; set; }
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
        public SwapTrayView()
        {
            InitializeComponent();
            if (InDesignMode)
            {
                Config = new SwapTrayConfig();
            }
            Loaded += (s, e) =>
            {
                Config = JsonHelper.ReadJson<SwapTrayConfig>(ConfigPath, true);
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
            if (Config == null || Config.PLCConfig == null) return;
            UploadDeviceInfo(new Tools.Helper.Models.DeviceInfo()
            {
                Id = Config.PlcBindId,
                Config = $"{Config.PLCConfig.IP}:{Config.PLCConfig.Port}",
                State = new Tools.Helper.Models.DeviceState()
                {
                    LogServiceAddress = "ws://192.168.78.188:233",// GlobalPara.Config.WebSocketLog,
                    PPM = PPM,
                    PlcStatus = PLCStatus,
                    IsRunning = IsRunning,
                    RunDuration = RunDuration,
                    UploadTime = DateTime.Now,//DateTime.Now.ToString("yyyy-MM-dd HH:mm:ss"),
                    AlarmInfos = new string[] {"qwe"},// alarmStr.Select(a => a.AlarmTime + ":" + a.AlarmInfo).ToArray(),
                }
            });
        }
        protected override bool SelfCheck()
        {
            //if(!ConnectSerial(ref commUPS,Config.UPSCOMConfig))return false;
            //if (!ConnectDevice<SiemensPLC>(ref commPLC, Config.PLCConfig)) return false;
            //if (!ConnectRFIDScan(ref commTrayScan, Config.TraycodeReaderConfig)) return false;
            //if (!ConnectRFIDScan(ref commTrayScanTwo, Config.TrayTwocodeReaderConfig)) return false;
            //if (!ConnectScan(ref commBatteryScan, Config.BatterycodeReaderConfig)) return false;
            //if (!ConnectScan(ref commBatteryScanTwo, Config.BatterycodeTwoReaderConfig)) return false;
            SystemToPC.SetSignalStatus(2, 1);
            //commPLC.Write(new WriteFormat() { Address = "DB501.0", Value = 1 });
            ShowMsg("自检成功！");
            return true;
        }

        protected override bool Stop()
        {
            //commUPS?.Disconnect();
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
            //UIDataDisplay(NGTrayBreak, NGBatteryCodes, Config.NGBatteryCodeStatus);
            //UIDataDisplay(ClawTrayBreak, ClawBatteryCodes, Config.ClawBatteryCodeStatus);
            //UIDataDisplay(GrabTrayBreak, GrabBatteryCodes, Config.GrabBatteryCodeStatus);
            //UIDataDisplay(ScanTrayBreak, ScanBatteryCodes, Config.ScanBatteryCodeStatus);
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
            Config = JsonHelper.ReadJson<SwapTrayConfig>(ConfigPath, true);
            Config.DeviceId = Config.PlcBindId;
            Alarms = GlobalPara.BaseDA.GetAlarms(Config.DeviceId); 
            GlobalPara.BaseDA.AlarmEndFromStart();
            LogName = "换盘机器人日志";
             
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
                ShowMsg("组盘1触发重新扫码");
                TrayScanStep[0] = 0;
            }
            else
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
              
                TrayReScan(null, null);
            }
        }
        public void TrayTwoKeyDown(object sender, KeyEventArgs e)
        {
            if (e.Key == Key.Enter)
            {
                if (TrayScanStep[1] != 99)
                    return;
            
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
            var readPlcToPcResult = commPLC.Read(new ReadFormat() { Address = "DB500", Length = 19, TypeCode = AddressType.Int16 });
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
            PLCReqTrayTwoScan = plcValues[17] == 1;
            PLCReqTrayTwoOK = plcValues[18] == 1;

            for (int i = 1; i <= plcValues.Length; i++)
            {
                if (i > 6 && i < 10 || i > 12 && i < 15) continue;
                PLCtoPC.SetSignalStatus(i, plcValues[i - 1] > 2 ? plcValues[i - 1] > 0 ? 1 : 0 : plcValues[i - 1]);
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
            
        }
        #region 上传组盘
        public ApiResult BindTaryToFMS(List<wcs_stacking_test> tests, Tray tray)
        {
            List<CellAndChannel> data = new List<CellAndChannel>();
            foreach (var item in tests)
            {
                data.Add(new CellAndChannel
                {
                    batt_code = item.BatteryCode,
                    //batt_status = int.Parse(item.Result),
                    channel = item.ChannelNo
                });
            }
            return GlobalPara.FMSApi.BindAllCellWithTray(new fmsMultiCellWithTray
            {
                tray_code = tray.GetTrayCode(),
                //device_code = Config.DeviceId.ToString(),
                //operation = 12,
                //Operationby = 1,
                cellAndChannelList = data
            });
        }

        #endregion
        

   

  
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
            //string[] strs = { "急停中" };
            //if (str[0] == "")
            //{
            //    str = strs;
            //}
            PLCAuto = PLCAuto == true ? false : true;
            //if (PLCAuto)
            //{
            //    str = new string[] { };
            //}
            //else
            //{
            //    str = new string[] { "急停中" };
            //}
            GlobalPara.NavigateViewPara("11", new View.InternalView.DeviceData
            {
                Dt = GlobalPara.BaseDA.GetDTstackingH("", "", "", ""),
                Dt3 = GlobalPara.BaseDA.GetDTAlarmH(Config.DeviceId, "", "", ""),
                DeviceId = Config.DeviceId
            });
        }

        #endregion
    }
}
