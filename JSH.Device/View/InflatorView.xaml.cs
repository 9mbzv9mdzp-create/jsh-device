using Communication;
using Communication.Base;
using Communication.Configs;
using Communication.SerialPortm;
using DataBase.Entity;
using DocumentFormat.OpenXml.Wordprocessing;
using JSH.Device.Configs.InflatorConfig;
using JSH.Device.Controls;
using JSH.Device.Tools.ScannerBase;
using System;
using System.Collections.Generic;
using System.Collections.ObjectModel;
using System.IO;
using System.IO.Ports;
using System.Linq;
using System.Text;
using System.Windows;
using Utility;
using Utility.Extensions;
using Wpf.Ui.Controls;

namespace JSH.Device.View
{
    /// <summary>
    /// InflatorView.xaml 的交互逻辑
    /// </summary>
    public partial class InflatorView : DeviceControl
    {
        public override string ConfigPath => Directory.GetCurrentDirectory() + @"\JSH_Inflator.json";
        public InflatorView()
        {
            InitializeComponent();
            if(InDesignMode)
            {
                Config = new InflatorConfig();
            }
            Loaded += (s, e) =>
            {
                Config = JsonHelper.ReadJson<InflatorConfig>(ConfigPath, true);
                CurrentShift = Config.CurrentShift;
            };
            PreviewMouseDown += (s, e) =>
            {
                if(GlobalPara.TimeoutAutoNav())
                {
                    e.Handled = true;
                }
            };
            Initialzation();
        }
        #region 字段
        private InflatorConfig config;
        /// <summary>
        /// PLC
        /// </summary>
        CommunicationBase commPLC;
        /// <summary>
        /// PLC报警
        /// </summary>
        private List<wcs_alarm_dic> Alarms;
        /// <summary>
        /// 当前压力值
        /// </summary>
        private string[] TrayPressValue = new string[2];
        /// <summary>
        /// 一层托盘扫码枪
        /// </summary>
        Scanner commTrayScan;
        /// <summary>
        /// 二层托盘扫码枪
        /// </summary>
        Scanner commTrayScanTwo;
        /// <summary>
        /// 一层测试流程
        /// </summary>
        private int[] TrayOneTestStep = new int[6];
        /// <summary>
        /// 二层测试流程
        /// </summary>
        private int[] TrayTwoTestStep = new int[6];
        /// <summary>
        /// 托盘扫码流程步
        /// </summary>
        private int[] TrayScanStep = new int[2];
        /// <summary>
        /// 一层托盘电芯条码
        /// </summary>
        private List<wcs_capacitybreak_test> TrayOneBatteryCodes;
        /// <summary>
        /// 二层托盘电芯条码
        /// </summary>
        private List<wcs_capacitybreak_test> TrayTwoBatteryCodes;  
        /// <summary>
        /// UPS
        /// </summary>
        SerialPortComm commUPS;

        #endregion

        /// <summary>
        /// PLC心跳
        /// </summary>
        public bool PlcHeart { get; set; }
        #region 一层PLC信号
        /// <summary>
        /// 一层测试模式  1抽气 2充气
        /// </summary>
        public int PlcTestType { get; set; }
        /// <summary>
        /// PLC自动
        /// </summary>
        public bool PlcAuto {  get; set; }
        /// <summary>
        /// PLC手动
        /// </summary>
        public bool PlcManual { get; set; }
        /// <summary>
        /// PLC检修
        /// </summary>
        public bool PlcCheck { get; set; }
        /// <summary>
        /// PLC报警
        /// </summary>
        public bool PlcAlarm { get; set; }
        /// <summary>
        /// PLC请求扫码
        /// </summary>
        public bool PlcReqTrayScan { get; set; }
        /// <summary>
        /// PLC请求开始
        /// </summary>
        public int PlcReqStart { get; set; }
        /// <summary>
        /// PLC充/抽气中
        /// </summary>
        public bool PlcInOperation { get; set; }
        /// <summary>
        /// PLC测试完成
        /// </summary>
        public bool PlcTestEnd { get; set; }
        /// <summary>
        /// PLC请求出盘
        /// </summary>
        public bool PlcTrayOut { get; set; }
        /// <summary>
        /// PLC当前压力值
        /// </summary>
        public int PlcPressValue { get; set; }

        #endregion

        #region 二层PLC信号
        /// <summary>
        /// 二层测试模式  1抽气 2充气
        /// </summary>
        public int PlcTestType2 { get; set; }
        /// <summary>
        /// PLC自动
        /// </summary>
        public bool PlcAuto2 { get; set; }
        /// <summary>
        /// PLC手动
        /// </summary>
        public bool PlcManual2 { get; set; }
        /// <summary>
        /// PLC检修
        /// </summary>
        public bool PlcCheck2 { get; set; }
        /// <summary>
        /// PLC报警
        /// </summary>
        public bool PlcAlarm2 { get; set; }
        /// <summary>
        /// PLC请求扫码
        /// </summary>
        public bool PlcReqTrayScan2 { get; set; }
        /// <summary>
        /// PLC请求开始
        /// </summary>
        public int PlcReqStart2 { get; set; }
        /// <summary>
        /// PLC充/抽气中
        /// </summary>
        public bool PlcInOperation2 { get; set; }
        /// <summary>
        /// PLC测试完成
        /// </summary>
        public bool PlcTestEnd2 { get; set; }
        /// <summary>
        /// PLC请求出盘
        /// </summary>
        public bool PlcTrayOut2 { get; set; }
        /// <summary>
        /// PLC当前压力值
        /// </summary>
        public int PlcPressValue2 { get; set; }

        #endregion

        public InflatorConfig Config
        {
            get => config;
            set => SetProperty(ref config, value);
        }

        #region 重写
        protected override void Run()
        {
            if(!ReadPLC())
            {
                return;
            }
            commPLC.Write(new WriteFormat() { Address = "DB151.0", Value = 1 });
            ReadAlarm(Alarms, commPLC);
            if(PlcAlarm)
            {
                ShowError("一层报警中");
            }
            if (PlcAlarm2)
            {
                ShowError("二层报警中");
            }
            Main();
        }

        protected override bool SelfCheck()
        {
            //if(!ConnectSerial(ref commUPS,Config.UPSCOMConfig))return false;
            //if (!ConnectDevice<SiemensPLC>(ref commPLC, Config.PLCConfig)) return false;        
            //if (!ConnectScan(ref commTrayScan, Config.TraycodeReaderConfig)) return false;
            //if (!ConnectScan(ref commTrayScanTwo, Config.TraycodeTwoReaderConfig)) return false;
            ShowMsg("自检成功");
            return true;
        }

        protected override bool Stop()
        {
            ShowMsg("停止运行");
            return true;
        }
        #endregion

        #region 私有方法
        
        public void Initialzation()
        {
            PCtoPLC = new ObservableCollection<SignalItem>()
            {
                new SignalItem {Id = 1, Title = "上位机启动", Symbol = SymbolRegular.SoundWaveCircle24, Status = 1,SignalType =1 },
                new SignalItem {Id = 2, Title = "一层自动", Symbol = SymbolRegular.Connected16, Status = 1,SignalType =1 },
                new SignalItem {Id = 3, Title = "一层报警", Symbol = SymbolRegular.Warning12, Status = 1,SignalType =1 },
                new SignalItem {Id = 4, Title = "一层扫码OK", Symbol = SymbolRegular.BarcodeScanner24, Status = 1,SignalType =1 },
                new SignalItem {Id = 5, Title = "一层允许开始", Symbol = SymbolRegular.BarcodeScanner24, Status = 1,SignalType =1 },
                new SignalItem {Id = 6, Title = "一层完成流程", Symbol = SymbolRegular.BarcodeScanner24, Status = 1,SignalType =1 },
                new SignalItem {Id = 7, Title = "一层出盘完成", Symbol = SymbolRegular.BarcodeScanner24, Status = 1,SignalType =1 },
                new SignalItem {Id = 8, Title = "二层自动", Symbol = SymbolRegular.Connected16, Status = 1,SignalType =1 },
                new SignalItem {Id = 9, Title = "二层报警", Symbol = SymbolRegular.Warning12, Status = 1,SignalType =1 },
                new SignalItem {Id = 10, Title = "二层扫码OK", Symbol = SymbolRegular.BarcodeScanner24, Status = 1,SignalType =1 },
                new SignalItem {Id = 11, Title = "二层允许开始", Symbol = SymbolRegular.BarcodeScanner24, Status = 1,SignalType =1 },
                new SignalItem {Id = 12, Title = "二层完成流程", Symbol = SymbolRegular.BarcodeScanner24, Status = 1,SignalType =1 },
                new SignalItem {Id = 13, Title = "二层出盘完成", Symbol = SymbolRegular.BarcodeScanner24, Status = 1,SignalType =1 },
            };
            PLCtoPC = new ObservableCollection<SignalItem>()
            {
                new SignalItem {Id = 1,  Title = "初始化", Symbol = SymbolRegular.Connected16, Status = 1 ,SignalType =2},
                new SignalItem {Id = 2,  Title = "一层手自动", Symbol = SymbolRegular.Connected16, Status = 1 ,SignalType =2},
                new SignalItem {Id = 3,  Title = "一层报警", Symbol = SymbolRegular.Warning12, Status = 1,SignalType =2 },
                new SignalItem {Id = 4, Title = "一层扫码", Symbol = SymbolRegular.BarcodeScanner24, Status = 1,SignalType =2 },
                new SignalItem {Id = 5, Title = "一层出盘", Symbol = SymbolRegular.BarcodeScanner24, Status = 1,SignalType =2 },
                new SignalItem {Id = 6, Title = "一层开始", Symbol = SymbolRegular.BarcodeScanner24, Status = 1,SignalType =2 },
                new SignalItem {Id = 7, Title = "一层测试中", Symbol = SymbolRegular.BarcodeScanner24, Status = 1,SignalType =2 },
                new SignalItem {Id = 8, Title = "一层测试完成", Symbol = SymbolRegular.BarcodeScanner24, Status = 1,SignalType =2 },
                new SignalItem {Id = 9,  Title = "二层手自动", Symbol = SymbolRegular.Connected16, Status = 1 ,SignalType =2},
                new SignalItem {Id = 10,  Title = "二层报警", Symbol = SymbolRegular.Warning12, Status = 1,SignalType =2 },
                new SignalItem {Id = 11, Title = "二层扫码", Symbol = SymbolRegular.BarcodeScanner24, Status = 1,SignalType =2 },
                new SignalItem {Id = 12, Title = "二层出盘", Symbol = SymbolRegular.BarcodeScanner24, Status = 1,SignalType =2 },
                new SignalItem {Id = 13, Title = "二层开始", Symbol = SymbolRegular.BarcodeScanner24, Status = 1,SignalType =2 },
                new SignalItem {Id = 14, Title = "二层测试中", Symbol = SymbolRegular.BarcodeScanner24, Status = 1,SignalType =2 },
                new SignalItem {Id = 15, Title = "二层测试完成", Symbol = SymbolRegular.BarcodeScanner24, Status = 1,SignalType =2 },
            };
            SystemToPC = new ObservableCollection<SignalItem>()
            {
                 new SignalItem { Id =1,Title = "MES", Symbol = SymbolRegular.CheckmarkCircle24, Status = 1 ,SignalType =2},
                 new SignalItem { Id =2, Title = "PLC", Symbol = SymbolRegular.CheckmarkCircle24, Status = 1 ,SignalType =2},
            };
            BtnConfig.Click += BtnConfig_Click;
            BtnStop.Click += BtnStop_Click;
            BtnPlay.Click += BtnStart_Click;
            BtnData.Click += BtnData_Click; 
            BtnLog.Click += BtnLog_Click;


            if (InDesignMode) return;
            Config = JsonHelper.ReadJson<InflatorConfig>(ConfigPath, true);
            WriteConfig(Config);

            
            Alarms = GlobalPara.BaseDA.GetAlarms(Config.DeviceId);
            GlobalPara.BaseDA.AlarmEndFromStart();
            LogName = "充气机日志";

        }

        #endregion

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

        #region 扫码枪连接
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

        /// <summary>
        /// 读取PLC数据
        /// </summary>
        /// <returns></returns>
        private bool ReadPLC()
        {
            var readPlcToPcResult = commPLC.Read(new ReadFormat() { Address = "DB150", Length = 28, TypeCode = AddressType.Int16 });
            if (!readPlcToPcResult.IsSuccess)
            {
                ShowError($"读取PLC->PC失败，{readPlcToPcResult.Message}");
                return false;
            }
            var plcValues = readPlcToPcResult.Results.OfType<short>().ToArray();
            PlcHeart = plcValues[0] == 1;
            PlcTestType = plcValues[5];
            PlcAuto = plcValues[6] == 1;
            PlcAlarm = plcValues[7] == 1;
            PlcReqTrayScan = plcValues[8] == 1;
            PlcReqStart = plcValues[10];
            PlcInOperation = plcValues[11] == 1;
            PlcTestEnd = plcValues[12] == 1;
            PlcTrayOut = plcValues[9] == 1;
            PlcPressValue = plcValues[13];
            PlcTestType2 = plcValues[20];
            PlcAuto2 = plcValues[21] == 1;
            PlcAlarm2 = plcValues[22] == 1;
            PlcReqTrayScan2 = plcValues[23] == 1;
            PlcReqStart2 = plcValues[25];
            PlcInOperation2 = plcValues[26] == 1;
            PlcTestEnd2 = plcValues[27] == 1;
            PlcTrayOut2 = plcValues[24] == 1;
            PlcPressValue2 = plcValues[28];


            for (int i = 1; i <= plcValues.Length; i++)
            {
                if (i != 1 && i <= 6 && i > 13 && i < 20) continue;
                int id = i > 6 ? i - 1 : i;
                PLCtoPC.SetSignalStatus(id, plcValues[i - 1]);
            }

            var readPcToPlcResult = commPLC.Read(new ReadFormat() { Address = "DB151", Length = 31, TypeCode = AddressType.Int16 });
            if (!readPcToPlcResult.IsSuccess)
            {
                ShowError($"读取PC-> PLC失败，{readPlcToPcResult.Message}");
                return false;
            }
            var pcValues = readPcToPlcResult.Results.OfType<short>().ToArray();
            for (int i = 1; i <= pcValues.Length; i++)
            {
                if (i != 1 && i <= 6) continue;
                int id = i > 6 ? i - 1 : i;
                PCtoPLC.SetSignalStatus(id, pcValues[i - 1]);
            }

            return true;
        }
        void Main()
        {
            try
            {
                #region 托盘扫码请求
                if (PlcReqTrayScan)
                {
                    TrayScan(1, ref TrayScanStep[0], ref commTrayScan, ref TrayOneBatteryCodes);
                }
                else { TrayScanStep[0] = 0; }

                if (PlcReqTrayScan2)
                {
                    TrayScan(2, ref TrayScanStep[1], ref commTrayScanTwo, ref TrayTwoBatteryCodes);
                }
                else { TrayScanStep[1] = 0; }
                #endregion

                #region 开始流程
                if(PlcReqStart > 0)
                {
                    TestStart(1, PlcReqStart);
                }
                if (PlcReqStart2 > 0)
                {
                    TestStart(2, PlcReqStart2);
                }
                #endregion

                #region 请求完成
                if(PlcTestEnd)
                {
                    int sendData = PlcInOperation ? 1 : 2;
                    string testName = PlcInOperation ? "流程继续" : "流程结束";
                    if (commPLC.Write(new WriteFormat() { Address = "DB151.22", Value = sendData }).IsSuccess)
                        ShowMsg($"一层托盘{testName}发送PLC成功");
                    else
                        ShowError($"一层托盘{testName}发送PLC失败");
                }
                if (PlcTestEnd2)
                {
                    int sendData = PlcInOperation2 ? 1 : 2;
                    string testName = PlcInOperation2 ? "流程继续" : "流程结束";
                    if (commPLC.Write(new WriteFormat() { Address = "DB151.52", Value = sendData }).IsSuccess)
                        ShowMsg($"二层托盘{testName}发送PLC成功");
                    else
                        ShowError($"二层托盘{testName}发送PLC失败");
                }

                #endregion

                #region 请求出盘
                if(PlcTrayOut)
                {
                    if (commPLC.Write(new WriteFormat() { Address = "DB151.18", Value = 1}).IsSuccess)
                        ShowMsg($"一层托盘允许出盘发送PLC成功");
                    else
                        ShowError($"一层托盘允许出盘发送PLC失败");
                }
                if (PlcTrayOut2)
                {
                    if (commPLC.Write(new WriteFormat() { Address = "DB151.48", Value = 1 }).IsSuccess)
                        ShowMsg($"二层托盘允许出盘发送PLC成功");
                    else
                        ShowError($"二层托盘允许出盘发送PLC失败");
                }
                #endregion

            }
            catch (Exception ex)
            {
                ShowError (ex.Message); 
            }
        }
        private void TrayScan(int Floor, ref int scanStatus, ref Scanner commScan, ref List<wcs_capacitybreak_test> datas)
        {
            string name = Floor == 1 ? "一层托盘" : "二层托盘";
            string scanResult = Floor == 1 ? "DB151.16" : "DB151.46";
            string trayCode = string.Empty;
            Tray tray = Floor == 1 ? TrayInflator1 : TrayInflator2;
            if (scanStatus == 0)
            {
                if (Config.OfflineMode)
                {
                    trayCode = Floor == 1 ? Config.TrayBatteryCodeOne = "TestCode1" : Config.TrayBatteryCodeTwo = "TestCode2";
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
                        var str = Floor == 1 ? Config.TrayBatteryCodeOne = code : Config.TrayBatteryCodeTwo = code;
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
                        var testbatt = new wcs_capacitybreak_test
                        {
                            ID = i + 1,
                            BatteryCode = "testcode" + DateTime.Now.ToString("yyyyMMddHHmm") + (i + 1),
                            ChannelNo = i + 1,
                            TestTime = DateTime.Now,
                            TrayCode = tray.GetTrayCode(),
                            TrayType = Floor
                        };
                        if (testbatt.ChannelNo <= 6)
                        {
                            testbatt.Result = "1";
                        }
                        else if (testbatt.ChannelNo > 6 && testbatt.ChannelNo <= 12)
                        {
                            testbatt.Result = "2";
                        }
                        else if (testbatt.ChannelNo > 12 && testbatt.ChannelNo <= 18)
                        {
                            testbatt.Result = "3";
                        }
                        else if (testbatt.ChannelNo > 18 && testbatt.ChannelNo <= 24)
                        {
                            testbatt.Result = "4";
                        }
                        else if (testbatt.ChannelNo > 24 && testbatt.ChannelNo <= 30)
                        {
                            testbatt.Result = "5";
                        }
                        else if (testbatt.ChannelNo > 30 && testbatt.ChannelNo <= 36)
                        {
                            testbatt.Result = "6";
                        }
                        datas[i] = testbatt;
                    }
                }
                else
                {
                    
                }
                foreach (var item in datas)
                {
                    GlobalPara.BaseDA.AddCapaBreakTest(item);
                }
                UIDataDisplay(tray, datas);
                scanStatus = 3;
            }
            if (scanStatus == 3)
            {
                if (commPLC.Write(new WriteFormat { Address = scanResult, Value = 1 }).IsSuccess)
                    ShowMsg($"{name}扫码结束，发送PLC指令成功");
                else
                    ShowError($"{name}扫码结束，发送PLC指令失败");
            }
            if (scanStatus == 4)
            {
                if (commPLC.Write(new WriteFormat { Address = scanResult, Value = 3 }).IsSuccess)
                    ShowMsg($"{name}扫码NG，发送PLC指令成功");
                else
                    ShowError($"{name}扫码NG，发送PLC指令失败");
            }
            if (scanStatus == 10)
            {
                if (commPLC.Write(new WriteFormat { Address = scanResult, Value = 4 }).IsSuccess)
                    ShowMsg($"{name}扫码结束，MES校验失败，异常排出");
                else
                    ShowError($"{name}扫码结束，MES校验失败，异常排出");
            }
        }

        void UIDataDisplay(Tray tray, List<wcs_capacitybreak_test> TrayTest)
        {
            tray.SetCell(TrayTest);
        }
        private void TestStart(int Floor, int TestMode)
        {
            // 基础配置
            bool isFirstFloor = Floor == 1;
            string floorSuffix = isFirstFloor ? "" : "2";//配置字段拼接
            string name = isFirstFloor ? "一层托盘" : "二层托盘";

            // 地址配置
            var addresses = new
            {
                Value = isFirstFloor ? "DB151.20" : "DB151.46",
                Max = isFirstFloor ? "DB151.28" : "DB151.58",//压力上限
                Min = isFirstFloor ? "DB151.30" : "DB151.60",//压力下限
                Time = isFirstFloor ? "DB151.26" : "DB151.56"//保压时长
            };
            // 阶段配置
            string partName;
            string configPrefix;
            switch (TestMode)
            {
                case 1:
                    partName = "阶段一充气";
                    configPrefix = "FirstPress";
                    break;
                case 2:
                    partName = "阶段二充气";
                    configPrefix = "SecondPress";
                    break;
                case 3:
                    partName = "阶段三充气";
                    configPrefix = "ThirdPress";
                    break;
                case 11:
                    partName = "阶段一泄压";
                    configPrefix = "FirstPump";
                    break;
                case 12:
                    partName = "阶段二泄压";
                    configPrefix = "SecondPump";
                    break;
                case 13:
                    partName = "阶段三泄压";
                    configPrefix = "ThirdPump";
                    break;
                default:
                    partName = "未知阶段";
                    configPrefix = "Default";
                    break;
            }
            InflatorConfig inflatorconfig = new InflatorConfig();
            // 获取配置值
            var config = new
            {
                Press = (int)typeof(InflatorConfig).GetProperty($"{configPrefix}{floorSuffix}").GetValue(inflatorconfig),
                Max = (int)typeof(InflatorConfig).GetProperty($"{configPrefix}Max{floorSuffix}").GetValue(inflatorconfig),
                Min = (int)typeof(InflatorConfig).GetProperty($"{configPrefix}Min{floorSuffix}").GetValue(inflatorconfig),
                Time = (int)typeof(InflatorConfig).GetProperty($"{configPrefix}Time{floorSuffix}").GetValue(inflatorconfig)
            };
            // PLC操作列表
            var operations = new[]
            {
                (address: addresses.Value, value: config.Press, success: "压力值{0}发送PLC成功", error: "压力值{0}发送PLC失败"),
                (address: addresses.Max, value: config.Max, success: "压力上限{0}发送PLC成功", error: "压力上限{0}发送PLC失败"),
                (address: addresses.Min, value: config.Min, success: "压力下限{0}发送PLC成功", error: "压力下限{0}发送PLC失败"),
                (address: addresses.Time, value: config.Time, success: "保压时长{0}s发送PLC成功", error: "保压时长{0}s发送PLC失败")
            };
            // 统一执行操作
            foreach (var item in operations)
            {
                var result = commPLC.Write(new WriteFormat { Address = item.address, Value = item.value });
                var msg = $"{name}{partName}{string.Format(result.IsSuccess ? item.success : item.error, item.value)}";

                if (result.IsSuccess)
                    ShowMsg(msg);
                else
                    ShowError(msg);
            }
        }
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
        public static byte[] StringsToBytes(List<wcs_capacitybreak_test> data)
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
        #region UI事件

        private void BtnData_Click(object sender, RoutedEventArgs e)
        {
            GlobalPara.NavigateViewPara("11", new View.InternalView.DeviceData()
            {
                Dt = null,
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
