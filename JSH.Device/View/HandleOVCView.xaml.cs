using ApiHandle;
using ApiHandle.Models;
using Communication;
using Communication.Base;
using Communication.Configs;
using Communication.DataAnnotations;
using Communication.Interface;
using Communication.PLC;
using Communication.SerialPortm;
using Communication.TCP;
using ControlzEx.Standard;
using DataBase.Entity;
using JSH.Device.Configs;
using JSH.Device.Configs.OCVConfig;
using JSH.Device.Controls;
using JSH.Device.Tools.CodeReader;
using System;
using System.Collections.Generic;
using System.Collections.ObjectModel;
using System.IO;
using System.IO.Ports;
using System.Linq;
using System.Text;
using System.Threading;
using System.Threading.Tasks;
using System.Windows;
using System.Windows.Controls;
using System.Windows.Data;
using System.Windows.Documents;
using System.Windows.Input;
using System.Windows.Interop;
using System.Windows.Media;
using System.Windows.Media.Imaging;
using System.Windows.Navigation;
using System.Windows.Shapes;
using System.Windows.Threading;
using Utility;
using Utility.Extensions;
using Wpf.Ui.Controls;
using ConfigBase = JSH.Device.Configs.ConfigBase;

namespace JSH.Device.View
{ 
    /// <summary>
    /// HandleOVCView.xaml 的交互逻辑
    /// </summary>
    public partial class HandleOVCView : DeviceControl
    {
     
        public override string ConfigPath => Directory.GetCurrentDirectory() + @"\JSH_HandleOVC.json";
        public static string HandleConfigPath => Directory.GetCurrentDirectory() + @"\JSH_HandleOVC.json";
        public class AlarmData
        {
            public int ID { get; set; }
            public string AlarmInfo { get; set; }
            public DateTime AlarmTime { get; set; }
        }
        public class ClearData
        { 
            public string Result { get; set; } 
            public DateTime TestTime { get; set; }
        }

        #region 字段 
        public static CMES mes = new CMES();
        CommunicationBase commPLC;
        CommunicationBase commVMeter;
        CommunicationBase commNVMeter;
        CommunicationBase commPVMeter;
        CommunicationBase commRMeter;
        CommunicationBase commCellTMeter;

        private HandleOCVConfig config; 
        private float envTemperature;
        private int needleCount;
        private int needleCount2;
        private bool pLCAuto;
        private bool isManual;
        private List<wcs_alarm_dic> Alarms;
        private ObservableCollection<AlarmData> alarmStr = new ObservableCollection<AlarmData>();
        private wcs_ocv_test testData = new wcs_ocv_test()
        {
            ChannelNo = 1,
            Resistance = 2.4f,
            PositivePoleV = 0.1134f,
            NegativePoleV = 3100.12f,
            BatteryCode = "AXDDSQWE00044221",
            TestTime = DateTime.Now,
            Voltage = 3200.24f,
            CellTemperature = 16f,
            Result = "1"
        };
        private bool inClear;
        private bool inMaster;
        private bool inTest =true;
        private ClearData clear_data;
        private wcs_ocv_master masterData;
        private bool needMaster;
        private int masterType =1;
        private string batteryCode;
        private bool plcInAlarm;
        private string testType ="左右测试";
        private bool isMsa;
        private int msaCount;

        #endregion

        #region 属性
        /// <summary>
        /// 环境温度
        /// </summary>
        public float EnvTemperature { get => envTemperature; set => SetProperty(ref envTemperature,value); }
        /// <summary>
        /// 左右探针
        /// </summary>
        public int NeedleCount { get => needleCount; set => SetProperty(ref needleCount,value); }
        /// <summary>
        /// 竖向探针
        /// </summary>
        public int NeedleCount2 { get => needleCount2; set => SetProperty(ref needleCount2,value); }
        public bool InMasterTime { get; set; }
        public HandleOCVConfig Config
        {
            get => config;
            set => SetProperty(ref config,value);
        }

 
        public ObservableCollection<AlarmData> AlarmStr { get => alarmStr; set => SetProperty(ref alarmStr, value); }


        public wcs_ocv_test TestData { get => testData; set => SetProperty(ref testData, value); }
        public wcs_ocv_master MasterData { get => masterData; set =>  SetProperty(ref masterData,value); }
        public ClearData Clear_Data { get => clear_data; set => SetProperty(ref clear_data,value); }

        
        public bool IsManual { get => isManual; set =>  SetProperty(ref isManual,value); }
        public bool InTest { get => inTest; set =>SetProperty(ref inTest,value); }
        public bool InMaster { get => inMaster; set => SetProperty (ref inMaster ,value); }
        public bool InClear { get => inClear; set => SetProperty(ref inClear, value); }

        public bool NeedMaster { get => needMaster; set => SetProperty(ref needMaster, value); } 

        /// <summary>
        /// 1左右探针
        /// 2竖向探针
        /// </summary>
        public int MasterType
        {
            get => masterType; set
            {
                SetProperty(ref masterType, value);
                if (value == 1)
                { 
                    commPLC?.Write(new WriteFormat() { Address = "V7020", Value = MasterType });
                    TestType = "左右测试";
                }
                else
                { 
                    commPLC?.Write(new WriteFormat() { Address = "V7020", Value = MasterType });
                    TestType = "竖向测试"; 
                }
            }

        }

        public string BatteryCode { get => batteryCode; set => SetProperty(ref batteryCode,value); }
        public bool PlcInAlarm { get => plcInAlarm; set => SetProperty(ref plcInAlarm,value); }

        public string TestType { get => testType; set => SetProperty(ref testType,value); }
        public bool IsMsa { get => isMsa; set =>SetProperty(ref isMsa,value); }
        public int MsaCount { get => msaCount; set => SetProperty(ref msaCount,value); } 

        #region PLC信号
        public bool PLCAuto { get => pLCAuto; set => SetProperty(ref pLCAuto,value); }
        public bool PLCAlarm { get; set; }
        public bool PLCInitialization { get; set; }
        /// <summary>
        /// 请求测试
        /// </summary>
        public bool PLCReqTest { get; set; }
        /// <summary>
        /// 请求扫码
        /// </summary>
        public bool PLCReqScan { get; set; }
        /// <summary>
        /// 探针使用次数
        /// </summary>
        public int PLCNeedleCount { get; set; }
        /// <summary>
        /// 请求位移
        /// </summary>
        public bool PLCReqMove { get; set; }
        /// <summary>
        /// 请求校准
        /// </summary>
        public bool PLCMasterStart { get; set; }
        /// <summary>
        /// 请求清零
        /// </summary>
        public bool PLCCleraStart { get; set; }
        public bool PLCIniStart { get; set; }

        #endregion
        #endregion



        public HandleOVCView() : base()
        {
            InitializeComponent();
            if (InDesignMode)
            {
                Config = new HandleOCVConfig();
            }
            PreviewMouseDown += (s, e) =>
            {
                if (GlobalPara.TimeoutAutoNav())
                {
                    e.Handled = true;
                }
            }; 
            //每次页面加载都会调用
            Loaded += (s, e) =>
            {
                //加载时都重写读取一次配置文件
                Config = JsonHelper.ReadJson<HandleOCVConfig>(ConfigPath, true);
                CurrentShift = Config.CurrentShift;
                TbBatterCode.Focus();
            }; 
             
            Initialzation(); 
        }


        #region 私有方法
        private void Initialzation()
        {
            PCtoPLC = new ObservableCollection<SignalItem>()
            {
                new SignalItem {Id =1,Title = "扫码完成", Symbol = SymbolRegular.BarcodeScanner24, Status = 0,SignalType =1 },
                new SignalItem {Id =2,Title = "测试结果", Symbol = SymbolRegular.Resize24, Status = 0,SignalType =1 },
                new SignalItem {Id =3,Title = "允许位移", Symbol = SymbolRegular.ArrowStepOver16, Status = 0,SignalType =1 },
                new SignalItem {Id =4,Title = "上位机启动", Symbol = SymbolRegular.SoundWaveCircle24, Status = 0,SignalType =1 },
                new SignalItem {Id =5,Title = "NG复测", Symbol = SymbolRegular.ArrowReset24, Status = 0 ,SignalType =1},
                new SignalItem {Id =6,Title = "结果反馈", Symbol = SymbolRegular.PeopleSearch24, Status = 0,SignalType =1 },
            };
            PLCtoPC = new ObservableCollection<SignalItem>()
            {
                new SignalItem {Id =1,  Title = "自动", Symbol = SymbolRegular.Connected16, Status = 0 ,SignalType =2},
                new SignalItem {Id =2, Title = "报警", Symbol = SymbolRegular.Warning12, Status = 0,SignalType =2 },
                new SignalItem {Id =3, Title = "初始化", Symbol = SymbolRegular.ArrowStepOver16, Status = 0,SignalType =2 },
                new SignalItem {Id =4, Title = "测试触发", Symbol = SymbolRegular.SoundWaveCircle24, Status = 0 ,SignalType =2},
                new SignalItem {Id =5, Title = "扫码请求", Symbol = SymbolRegular.BarcodeScanner24, Status = 0,SignalType =2 },
                new SignalItem {Id =6, Title = "请求位移", Symbol = SymbolRegular.TableMoveRight24, Status = 0,SignalType =2 },
                new SignalItem {Id =7, Title = "校准开始", Symbol = SymbolRegular.Check24, Status = 0 ,SignalType =2},
                new SignalItem { Id =8, Title = "初始完成", Symbol = SymbolRegular.ArrowCounterclockwise24, Status = 0,SignalType =2 },
                new SignalItem {Id =9, Title = "清零开始", Symbol = SymbolRegular.Check24, Status = 0 ,SignalType =2},
            };
            SystemToPC = new ObservableCollection<SignalItem>()
            {
                 new SignalItem { Id =1, Title = "MES", Symbol = SymbolRegular.CheckmarkCircle24, Status = 0 ,SignalType =2},
                 new SignalItem { Id =2, Title = "内阻表", Symbol = SymbolRegular.CheckmarkCircle24, Status = 0 ,SignalType =2},
                 new SignalItem { Id =3, Title = "极柱电压", Symbol = SymbolRegular.CheckmarkCircle24, Status = 0 ,SignalType =2},
                 new SignalItem { Id =4, Title = "正极壳压", Symbol = SymbolRegular.CheckmarkCircle24, Status = 0 ,SignalType =2},
                 new SignalItem { Id =5, Title = "负极壳压", Symbol = SymbolRegular.CheckmarkCircle24, Status = 0 ,SignalType =2},
                 new SignalItem { Id =6, Title = "PLC", Symbol = SymbolRegular.CheckmarkCircle24, Status = 0 ,SignalType =2},
                 new SignalItem { Id =7, Title = "温度仪", Symbol = SymbolRegular.CheckmarkCircle24, Status = 0 ,SignalType =2},
            };

            BtnStop.Click += BtnStop_Click;
            BtnPlay.Click += BtnStart_Click;
            BtnConfig.Click += BtnConfig_Click;
            BtnData.Click += BtnData_Click;
            BtnHandlePLC.Click += BtnHandlePLC_Click;
            BtnLog.Click += BtnLog_Click;

            if (InDesignMode) return;
            Config = JsonHelper.ReadJson<HandleOCVConfig>(ConfigPath, true);
            Alarms = GlobalPara.BaseDA.GetAlarms(Config.DeviceId);
            GlobalPara.BaseDA.AlarmEndFromStart();//把没有完结的报警自动结束，标记为异常结束
            LogName = "手动OCV日志";
            TestData = GlobalPara.BaseDA.GetCurrentOcvTest();
            MasterData = GlobalPara.BaseDA.GetMasterDate(MasterType);
            MasterType = 0;
      
        }

       

        #region 仪表连接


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
        private bool ConnectMeter(CommunicationBase comm, int signalId, string cmd)
        {
            try
            { 
                if (comm == null)
                {
                    ShowError("通讯对象为空，连接失败!");
                    return false;
                }
                if (!comm.Config.Enanble)
                {
                    ShowError($"[{comm.Config.DeviceName}]未启用！");
                    return true;
                }
                comm.Write(cmd);
                Thread.Sleep(100);
                string result = comm.Read();
                if (string.IsNullOrEmpty(result))
                {
                    ShowError($"[{comm.Config.DeviceName}]读取表信息为空，连接失败！");
                    SystemToPC.SetSignalStatus(signalId, 0);
                    return false;
                }
                ShowMsg($"[{comm.Config.DeviceName}]读取表信息为{result}，连接成功！");
                SystemToPC.SetSignalStatus(signalId, 1);
              
                return true;
            }
            catch (Exception ex)
            {
                ShowError($"连接错误：{comm.Config}{ex.GetExceptionString()}");
                return false;
            }
        }


       

        #endregion
        #region 数据读取 

        private bool ReadPLC()
        { 
            var readPlcToPcResult = commPLC.Read(new ReadFormat() { Address = "V8000", Length = 9, TypeCode = AddressType.Int16 });
            if (!readPlcToPcResult.IsSuccess)
            {
                ShowError($"读取PLC->PC失败，{readPlcToPcResult.Message}");
                return false;
            }
            var readPlcToPcClera = commPLC.Read(new ReadFormat() { Address = "V8026", TypeCode = AddressType.Int16 });
            MsaCount= commPLC.Read(new ReadFormat() { Address = "V7018", TypeCode = AddressType.Int16 }).Result.CastTo(0);
            IsMsa = commPLC.Read(new ReadFormat() { Address = "V7016", TypeCode = AddressType.Int16 }).Result.CastTo(0) == 1;
            var plcValues = readPlcToPcResult.Results.OfType<short>().ToArray();
            PLCAuto = plcValues[0] == 1;// 设备手自动 VW8000
            PLCAlarm = plcValues[1] == 1;//设备报警中 VW8002
            PLCInitialization = plcValues[2] == 1;//设备初始化 VW8004
            PLCReqTest = plcValues[3] == 1;//测试触发 VW8006
            PLCReqScan = plcValues[4] == 1;//请求扫码结果 VW8008
            PLCNeedleCount = plcValues[5];   //探针使用次数 VW8010
            PLCReqMove = plcValues[6] == 1;//请求移位 VW8012
            PLCMasterStart = plcValues[7] == 1;//校准开始 VW8014
            PLCIniStart = plcValues[8] == 1;//设备初始化完成 VW8016 
            PLCCleraStart = readPlcToPcClera.Result.CastTo(0) == 1;//清零开始 VW8026
             NeedleCount = plcValues[5];
            PLCtoPC.SetSignalStatus(9, PLCCleraStart?1:0);
            NeedleCount2 = commPLC.Read(new ReadFormat() { Address = "V8030" }).Result.CastTo(0);
            IsManual = !PLCAuto;

            for (int i = 1; i <= plcValues.Length  ; i++)
            {
                if (i == 6) continue;
                int id = i > 6 ? i -1 : i;
              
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
            var readType=  commPLC.Read(new ReadFormat() { Address = "V8040.5", TypeCode = AddressType.Boolean });
            var mType = (bool)readType.Result ? 1 : 2;
            if(mType != MasterType && IsManual)
            {
                ShowMsg($"切换型号[{mType}]原[{MasterType}]");
                MasterType = mType;
            
                MasterData = GlobalPara.BaseDA.GetMasterDate(MasterType);
            }
    

            return true;
        }
         
        /// <summary>
        /// 读取PLC报警信息
        /// </summary>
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
                            GlobalPara.BaseDA.AlarmEnd(block);

                        }

                    }
                }
                PlcInAlarm = AlarmStr.Count > 0;
            }

           
            
        }

        private void MainTest()
        {
            //扫码请求
            if (PLCReqScan)
            {
                var bCode = BatteryCode;
                if(string.IsNullOrWhiteSpace(bCode))
                {
                    ShowError("条码不能为空");
                    return;
                }
               

                short testType = 0;
                if(bCode == Config.MasterCodeLR || bCode == Config.MasterCodeUD  )
                {
                    ShowMsg("校准条码，进入校准模式");
                    InTest = false;
                    InClear = false;
                    InMaster = true;
                    testType = 3;
                } 
                else if(bCode == Config.ClearCodeLR || bCode == Config.ClearCodeUD )
                {
                    ShowMsg("清零条码，进入清零模式");
                    testType = 4;
                    InTest = false;
                    InClear = true;
                    InMaster = false;
                }
                else
                {
                    if (bCode.Length != Config.BatteryCodeLength)
                    {
                        ShowError($"条码长度校验失败，实际[{bCode.Length}],需要[{Config.BatteryCodeLength}]");
                        return;
                    }
                    ShowMsg("测试模式");
                    testType = 1;
                    InTest = true;
                    InClear = false;
                    InMaster = false;
                }
                if(testType == 1 && NeedMaster)
                {
                    ShowError("需要校准，请先进行校准再进行测试！");
                    BatteryCode = string.Empty;
                    return;
                }
                if(Config.EnableMSA)
                { 
                    ShowMsg($"进入MSA测试模式，测试次数[{config.MSACount}]");
                    commPLC.Write(new WriteFormat() { Address = "V7016", Value = 1 });
                    var plcmsaWrite = commPLC.Write(new WriteFormat() { Address = "V7018", Value = config.MSACount });
                    ShowMsg($"扫码成功,写入plc{plcmsaWrite.IsSuccess.GetBoolString()}");
                    Config.EnableMSA = false;
                    Config.MSACount = 0;
                    WriteConfig(Config);
                }

                var plcWrite = commPLC.Write(new WriteFormat() { Address = "V7000", Value = testType });
                ShowMsg($"扫码成功,写入plc{plcWrite.IsSuccess.GetBoolString()}");
            }

            //移位请求
            if (PLCReqMove)
            {
                TestData = new wcs_ocv_test() { ID = testData.ID, BatteryCode = BatteryCode };
                BatteryCode = string.Empty;
                GlobalPara.BaseDA.UpdateOcvTest(TestData);
                //允许移位
                var plcWrite = commPLC.Write(new WriteFormat() { Address = "V7006", Value = 1 });
                ShowMsg($"允许位移,写入plc{plcWrite.IsSuccess.GetBoolString()}");
            }
            //测试请求
            if (PLCReqTest)
            {
                if (InTest)
                {
                    commPLC.Write(new WriteFormat() { Address = "V7010", Value = Config.CellNGRepCount });
                    wcs_ocv_test tempTest = new wcs_ocv_test()
                    {
                        ID = testData.ID,
                        BatteryCode = TestData.BatteryCode,
                        Result = "0",
                    };
                    
                    string result = string.Empty;
                    int intResult = 0;
                    ShowMsg($"开始测试电池[{TestData.BatteryCode}]");
                    if (Config.VoltaMeterConfig.Enanble)
                    {
                        float v = ReadV(commVMeter);
                        tempTest.Voltage = v;
                        if (v < 0)
                        {
                            ShowError($"电池放反报警"); 
                            Stop();
                            IsRunning = false;
                        }
                        if (!Config.VMinMax.IsInRange(v))
                        {
                            result += "2,";
                            ShowError($"极柱电压NG[{v}]");
                        }
                        else
                        {
                            ShowMsg($"极柱电压[{v}]");
                        }
                      
                    }
                    if (Config.VoltaPMeterConfig.Enanble)
                    {
                        float nv = ReadV(commPVMeter);
                        tempTest.PositivePoleV = nv;
                        if (!Config.PVMinMax.IsInRange(nv))
                        {
                            result += "4,";
                            ShowError($"正极壳压NG[{nv}]");
                        }
                        else
                        {
                            ShowMsg($"正极壳压[{nv}]");
                        }
                       
                    }
                    if (Config.VoltaNMeterConfig.Enanble)
                    {
                        float nv = ReadV(commNVMeter);
                        tempTest.NegativePoleV = nv;
                        if (!Config.NVMinMax.IsInRange(nv))
                        {
                            result += "5,";
                            ShowError($"负极壳压NG[{nv}]");
                        }
                        else
                        {
                            ShowMsg($"负极壳压[{nv}]");
                        }
             
                    }
                    if (Config.ResistanceMeterConfig.Enanble)
                    {
                        float r = ReadR(commRMeter);

                        if (Config.EnableOffset && r > 0)
                        {
                            ShowMsg($"启用校准补偿值[{r + MasterData.OffSet}]=[{r}]+[{MasterData.OffSet}]");
                            r += MasterData.OffSet  ;
                        }
                        tempTest.Resistance = r;
                        if (!Config.IMinMax.IsInRange(r))
                        {
                            result += "6,";
                            ShowError($"内阻NG[{r}]");
                        }
                        else
                        {
                           
                            ShowMsg($"内阻[{r}]");
                        }
                     
                    }
                    if (Config.CellTemperatureCOM.Enanble)
                    {
                        float ct = ReadCellT(commCellTMeter);
                        tempTest.CellTemperature = ct;
                        if (!Config.CellTMinMax.IsInRange(ct))
                        {
                            result += "7,";
                            ShowError($"电池温度NG[{ct}]");  
                        }
                        else
                        {
                            ShowMsg($"电池温度[{ct}]");
                        }
                  
                    }
                    tempTest.Result = result;
                    tempTest.TestTime = DateTime.Now;
                    tempTest.BatteryType = TestType == "左右测试" ? 1 : 2;
                    TestData = tempTest;
                  
                 
                    GlobalPara.BaseDA.InsertOcvRecrod(TestData);
                    GlobalPara.BaseDA.UpdateOcvTest(TestData);
                    GlobalPara.BaseDA.InserProductionLog(new wcs_device_production_log()
                    {
                        Count = 1,
                        DeviceID = 1,
                        OperationTime = DateTime.Now,
                        OperationType = "TestOCV",
                        Result = intResult
                    });
                  
                    if (string.IsNullOrEmpty(result))
                    { 
                        result = "1";
                        intResult = 1;
                    }
                    else
                    {
                        intResult = 2;
                    }
                    if (Config.EnableMes)
                    {
                        try
                        {
                            var mesReuslt = mes.UploadOCVMES(new UploadOCVData()
                            {
                                Datas = new List<CollectData>()
                            {
                                new CollectData()
                                {
                                    CellCode = TestData.BatteryCode,
                                    Data = new CellData()
                                    {
                                        CellTemperature = TestData.CellTemperature,
                                        Channel =    TestData.ChannelNo,
                                        NegativePoleV = TestData.NegativePoleV,
                                        PositivePoleV = TestData.PositivePoleV,
                                        Resistance = TestData.Resistance,
                                        TestTime = TestData.TestTime.ToString(),
                                        Voltage = TestData.Voltage,
                                    }
                                }
                            },
                                Para = Config.MessPara,
                            });
                            ShowMsg(mesReuslt);
                        }
                        catch (Exception ex)
                        {
                            ShowError($"上传MES失败请稍后补传，错误信息:\r\n{ex.Message},");
                        }
                  
                    }
                    var plcWrite = commPLC.Write(new WriteFormat() { Address = "V7004", Value = intResult });
                    ShowMsg($"测试[{(intResult ==1).GetBoolString()}]写入plc[{plcWrite.IsSuccess.GetBoolString()}]");
                    ShowMsg($"电芯[{TestData.BatteryCode}],极柱电压[{TestData.Voltage}]," +
                      $"正极壳压[{TestData.PositivePoleV}],负极壳压[{TestData.NegativePoleV}],内阻[{TestData.Resistance}]," +
                      $"电池温度[{TestData.CellTemperature}],结果[{TestData.ResultStr}]");
                } 
            }
            //请求校准
            if (PLCMasterStart)
            {
                if (InMaster)
                {
                    commPLC.Write(new WriteFormat() { Address = "V7010", Value = Config.MasterNGCount });

                    if (!Config.ResistanceMeterConfig.Enanble)
                    {
                        ShowError("错误！内阻表未启用，校准失败！");
                        return;
                    }
                    ShowMsg("开始校准！");
                    wcs_ocv_master tempMaster = new wcs_ocv_master()
                    {
                        ID=MasterData.ID,
                        StandardValue = MasterData.StandardValue,
                        ErrorSet = TestType == "左右测试"?config.HandErrorSetLr:config.HandErrorSetOd,
                        MasterType = MasterType,
                        OffSet= TestType == "左右测试" ? config.HandOffsetLr : config.HandOffsetOd,
                    };
                    MasterData = tempMaster;
                     
                    int result = 0;
                    for (int i = 0; i < 1; i++)
                    {
                        var r = ReadR(commRMeter);
                        tempMaster = tempMaster.Clone();   
                        {
                            //第二遍测试校准
                            tempMaster.TestValue = r;
                            var fixedValue = (float)Math.Round(tempMaster.StandardValue + tempMaster.OffSet,4);
                            tempMaster.AcutalError = (float)Math.Round(tempMaster.StandardValue - fixedValue,4);
                            ShowMsg($"计算实际误差[{tempMaster.AcutalError}]=[{tempMaster.StandardValue}]-([{tempMaster.StandardValue}]+[{tempMaster.OffSet}])");
                            result =Math.Abs( tempMaster.AcutalError) > tempMaster.ErrorSet ? 2 : 1;
                            ShowMsg($"校准结果[{(result == 1).GetBoolString()}],实际误差[{tempMaster.AcutalError}] 允许误差[{tempMaster.ErrorSet}]");
                            tempMaster.TestReuslt = result;
                            tempMaster.MasterType = MasterType;
                            tempMaster.TestTime = DateTime.Now;
                        }
                        MasterData = tempMaster;
                    }
                    GlobalPara.BaseDA.UpdateMasterData(MasterData);
                    GlobalPara.BaseDA.InsertMastedateH(MasterData);
                    if(MasterData.TestReuslt == 1)
                    {
                        ShowMsg("校准成功，允许测试。");
                        NeedMaster = false;
                    }
                    var plcWrite = commPLC.Write(new WriteFormat() { Address = "V7004", Value = MasterData.TestReuslt  });
                    ShowMsg($"校准{(MasterData.TestReuslt==1).GetBoolString()}写入plc{plcWrite.IsSuccess.GetBoolString()}");

                }
         
            } 
            if (PLCCleraStart)
            {
                if (InClear)
                {
                    commRMeter.Write(":ADJust?");
                    Thread.Sleep(1000);
                    var result = commRMeter.Read().Split('\r')[0].CastTo(0) ;
                    ClearData tempData = new ClearData()
                    {
                        TestTime = DateTime.Now
                    };
                    if (result == 0)
                    {
                        ShowMsg("调零成功！");
                        tempData.Result = "成功";
                    }
                    else
                    {
                        ShowMsg("调零失败！请检查接触后报警复位再次测试");
                        tempData.Result = "失败";

                    }
                    Clear_Data = tempData;
                    var plcWrite = commPLC.Write(new WriteFormat() { Address = "V7004", Value = result });
                    ShowMsg($"调零{(result == 0).GetBoolString()}写入plc{plcWrite.IsSuccess.GetBoolString()}");
                }
            }
        }

        private float ReadV(CommunicationBase comm)
        {
            try
            {
                comm.Write(":Read?\r\n");
                Thread.Sleep(100);
                string result = comm.Read(); 
                float.TryParse(result, out float value);

                float v = value * 1000;
                return (float)Math.Round(v, 2);
            }
            catch (Exception)
            {

                return 0f;
            }
        }
        private float ReadR(CommunicationBase comm)
        {
            try
            {
                comm.Write("*TRG");
                Thread.Sleep(300);
                comm.Write(":FETCH?"); 
                string results = comm.Read();
                var result = results.Split('\r');
                float.TryParse(result[0], out float value);

                float I = value * 1000;
                return (float)Math.Round(I, 4);
            }
            catch (Exception)
            {

                return 0f;
            }
        }

        private float ReadCellT(CommunicationBase comm)
        {
            comm.Write("?T\r\n");
            Thread.Sleep(300);
            string result = comm.Read();
            result  = result.Substring(2, result.Length - 2);
            float.TryParse(result, out float value);

            float t = (float)Math.Round(value, 4);
            return t;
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
        #region 重写



        protected override bool SelfCheck()
        { 
            if (!ConnectDevice<SiemensPLC>(ref commPLC, Config.PLCConfig)) return false;
       
            if (!ConnectDevice<TCPClientComm>(ref commVMeter, Config.VoltaMeterConfig)) return false;
            if (!ConnectDevice<TCPClientComm>(ref commNVMeter, Config.VoltaNMeterConfig)) return false;
            if (!ConnectDevice<TCPClientComm>(ref commPVMeter, Config.VoltaPMeterConfig)) return false;
            if (!ConnectDevice<TCPClientComm>(ref commRMeter, Config.ResistanceMeterConfig)) return false;
            if (!ConnectDevice<SerialPortComm>(ref commCellTMeter, Config.CellTemperatureCOM)) return false;


            if (!ConnectMeter(commRMeter, 2, "*IDN?")) return false;
            if (!ConnectMeter(commVMeter, 3, $":READ?")) return false;
            if (!ConnectMeter(commPVMeter, 4, $":READ?")) return false;
            if (!ConnectMeter(commNVMeter, 5, $":READ?")) return false;
            SystemToPC.SetSignalStatus(6, 1);
            if (!ConnectMeter(commCellTMeter, 7, $"?T\r\n")) return false; 

            //上位机启动
            commPLC.Write(new WriteFormat() { Address = "V7008", Value = 1 }); 
            ShowMsg("自检成功！");
            return true;
        }

        protected override bool Stop()
        { 

            //上位机关闭
            commPLC?.Write(new WriteFormat() { Address = "V7008", Value = 0 });

            commPLC?.Disconnect();
            commVMeter?.Disconnect();
            commNVMeter?.Disconnect();
            commPVMeter?.Disconnect();
            commRMeter?.Disconnect();
            commCellTMeter.Disconnect();

            SystemToPC.SetAllStatus(0);
            PLCtoPC.SetAllStatus(0);
            PCtoPLC.SetAllStatus(0);
            IsManual = false;
            cahceMsg.Clear();
            return true;
        }

        protected override void Run()
        { 

            if (!ReadPLC())
            {
                return;
            }
            ReadAlarm();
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

            MainTest();
        }


        #endregion
        #region UI 事件
        private void BtnHandlePLC_Click(object sender, RoutedEventArgs e)
        {
            GlobalPara.NavigateViewPara("10", new View.InternalView.PLCHandleData()
            {
                ScreenConfigs = GlobalPara.BaseDA.GetScreenConfig(),
                PLC = commPLC as PLCBase 
            });

        }
        private void BtnData_Click(object sender, RoutedEventArgs e)
        {
            GlobalPara.NavigateViewPara("11", new View.InternalView.DeviceData()
            {
                //todo:构建显示数据
                Dt = GlobalPara.BaseDA.GetDTOcvTestH("", "", "", ""),
                Dt2 = GlobalPara.BaseDA.GetDTOcvMasterH("", ""),
                Dt3 = GlobalPara.BaseDA.GetDTAlarmH(Config.DeviceId,"", "", ""),
                DeviceId=Config.DeviceId
            });
        }
        private void BtnConfig_Click(object sender, RoutedEventArgs e)
        {
            if (MainWindow.Jurisdiction > 2)
            {
                GlobalPara.ShowSnackbar("提示", "账号权限不足");
                return;
            }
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
            var currentTime = new TimeSpan(DateTime.Now.Hour, DateTime.Now.Minute, 0);
            if (config.EnableMaster1 && CheckInTime(currentTime, config.MasterTime1, config.MasterTimeInsertTime1))
            {
                ShowMsg($"到达预定时间'{config.MasterTime1}',执行校准1");
                if (!NeedMaster)
                {
                    GetMaster();
                    ShowMsg($"到达预定时间'{config.MasterTime1}',执行校准1");
                }
                else
                {
                    ShowMsg("已经在要校准,本次校准取消");
                }
                config.MasterTimeInsertTime1 = DateTime.Now.ToString("yyyy-MM-dd");
                WriteConfig(config);
            }

            if (config.EnableMaster2 && CheckInTime(currentTime, config.MasterTime2, config.MasterTimeInsertTime2))
            {
                ShowMsg($"到达预定时间'{config.MasterTime2}',执行校准2");
                if (!NeedMaster)
                {
                    GetMaster();
                }
                else
                {
                    ShowMsg("已经在要校准,本次校准取消");
                }
                config.MasterTimeInsertTime2 = DateTime.Now.ToString("yyyy-MM-dd");
                WriteConfig(config);
            }
            base.BackWork();
        }
    
        public void GetMaster()
        {
         
            NeedMaster = true;
        }

        #endregion
        #region MES


        bool UploadOutputData(DateTime startTime, DateTime endTime)
        {
            //这里上传mes 开始时间到结束时间产量
            return false;
        }




        #endregion

        public void Grid_KeyDown(object sender, KeyEventArgs e)
        {
            TbBatterCode.Focus();
        }
    }
}
