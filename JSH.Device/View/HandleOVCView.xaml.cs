using Communication;
using Communication.Base;
using Communication.Configs;
using Communication.Interface;
using Communication.PLC;
using Communication.SerialPortm;
using Communication.TCP;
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
using Utility;
using Utility.Extensions;
using Wpf.Ui.Controls;

namespace JSH.Device.View
{ 
    /// <summary>
    /// HandleOVCView.xaml 的交互逻辑
    /// </summary>
    public partial class HandleOVCView : DeviceControl
    {
     
        private  readonly string ConfigPath = Directory.GetCurrentDirectory() + @"\JSH_HandleOVC.json";


        #region 字段 

        CommunicationBase commPLC;
        CommunicationBase commVoltMeter;
        CommunicationBase commNVoltMeter;
        CommunicationBase commPVoltMeter;
        CommunicationBase commResitMeter;

        private HandleOCVConfig config;
        private Shifts currentShift;
        private string resultStr;
        private float envTemperature;
        #endregion

        #region 属性
        /// <summary>
        /// 环境温度
        /// </summary>
        public float EnvTemperature { get => envTemperature; set => SetProperty(ref envTemperature,value); }
        public bool InMasterTime { get; set; }
        public HandleOCVConfig Config
        {
            get => config;
            set => SetProperty(ref config,value);
        }

        public Shifts CurrentShift { get => currentShift; set => SetProperty(ref currentShift,value); }


        public wcs_ocv_test Test_Data { get; set; } = new wcs_ocv_test()
        {
            ChannelNo = 1, 
            Resistance = 2.4f,
            PositivePoleV = 0.1134f,
            NegativePoleV = 3100.12f,
            BatteryCode = "AXDDSQWE00044221",
            TestTime = DateTime.Now,
            Voltage = 3200.24f,
            Result ="1"
        };

   

        #endregion
    
        protected BarcodeReader BarcodeReader { get; set; }
  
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
                new SignalItem { Id =8, Title = "初始完成", Symbol = SymbolRegular.ArrowCounterclockwise24, Status = 0,SignalType =2 }
            };
            SystemToPC = new ObservableCollection<SignalItem>()
            {
                 new SignalItem { Id =1, Title = "MES", Symbol = SymbolRegular.CheckmarkCircle24, Status = 1 ,SignalType =2},
                 new SignalItem { Id =2, Title = "内阻表", Symbol = SymbolRegular.CheckmarkCircle24, Status = 0 ,SignalType =2},
                 new SignalItem { Id =3, Title = "电压表1", Symbol = SymbolRegular.CheckmarkCircle24, Status = 0 ,SignalType =2},
                 new SignalItem { Id =4, Title = "电压表2", Symbol = SymbolRegular.CheckmarkCircle24, Status = 0 ,SignalType =2},
                 new SignalItem { Id =5, Title = "电压表3", Symbol = SymbolRegular.CheckmarkCircle24, Status = 0 ,SignalType =2},
                 new SignalItem { Id =6, Title = "PLC", Symbol = SymbolRegular.CheckmarkCircle24, Status = 0 ,SignalType =2},
                 new SignalItem { Id =7, Title = "温度仪", Symbol = SymbolRegular.CheckmarkCircle24, Status = 0 ,SignalType =2},
            };

            BtnStop.Click += BtnStop_Click;
            BtnPlay.Click += BtnStart_Click;
            BtnConfig.Click += BtnConfig_Click;
            BtnData.Click += BtnData_Click;
            BtnHandlePLC.Click += BtnHandlePLC_Click;
        }

        #region 仪表连接


        private Result<T> ConnectTarget<T>(Communication.Configs.ConfigBase configBase) where T : CommunicationBase, new()
        {
            Result<T> result = new Result<T>();
            try
            {
                var value = Activator.CreateInstance(typeof(T), configBase) as T;

                var cntResult = value.Connect();
                result.IsSuccess = value.IsConnected;
                result.Message = $"{configBase.DeviceName}连接{value.IsConnected.GetBoolString()},{cntResult.Message}";
                result.Content = value;
                return result;
            }
            catch (Exception ex)
            {
                result.IsSuccess = false;
                result.Message = $"与{configBase.DeviceName}通信出现未知错误,'{ex.GetExceptionString()}'";
                return result;
            }
        }
        bool ConnectDevice<T>(ref CommunicationBase comm) where T : CommunicationBase, new()
        {
            var connect = ConnectTarget<T>(config.PLCConfig);
            if (!connect.IsSuccess)
            {
                ShowMsg($"{connect.Message} ");
                return false;
            }
            ShowMsg($"{connect.Message} ");
            comm = connect.Content;
            return true;
        }


        private bool ConnectV(CommunicationBase comm, int signalId)
        {
            if (comm == null)
            {
                ShowError("电压表对象为空，连接失败!");
                return false;
            }
            comm.Write(":READ?\r\n");
            Thread.Sleep(100);
            string result = comm.Read();
 
            if (string.IsNullOrEmpty(result))
            {
                ShowError($"[{comm.Config.DeviceName}]读取表信息为空，连接失败！");
                SystemToPC.SetSignalStatus(signalId, 0);
                return false;
            }
            ShowError($"[{comm.Config.DeviceName}]读取表信息为{result}，连接成功！");
            SystemToPC.SetSignalStatus(signalId, 1);
            return true;
        }
   
        private bool ConnectR(CommunicationBase comm, int signalId)
        {
            if (comm == null)
            {
                ShowError("内阻表对象为空，连接失败!");
                return false;
            }
            comm.Write("*IDN?\r\n");
            Thread.Sleep(100);
            string result = comm.Read();
            var signal = SystemToPC.Where(a => a.Id == signalId).FirstOrDefault();
            if (string.IsNullOrEmpty(result))
            {
                ShowError($"[{comm.Config.DeviceName}]读取表信息为空，连接失败！");
                signal.Status = 0;
                return false;
            }
            ShowError($"[{comm.Config.DeviceName}]读取表信息为{result}，连接成功！");
            signal.Status = 1;
            return true;
        }
        #region PLC READ

        public bool PLCAuto             { get; set; }
        public bool PLCAlarm            { get; set; }
        public bool PLCInitialization   { get; set; }
        public bool PLCReqTest           { get; set; }
        public bool PLCReqScan          { get; set; }
        public int  PLCNeedleCount          { get; set; }
        public bool PLCReqMove          { get; set; }
        public bool PLCMasterStart      { get; set; }
        public bool PLCIniStart             { get; set; }
         
        #endregion
        private void ReadPLC()
        {
            var readPlcToPcResult = commPLC.Read(new ReadFormat() { Address = "V8000", Length = 9, TypeCode =  AddressType.Int16 });
            if (!readPlcToPcResult.IsSuccess)
            {
                ShowError($"读取PLC失败，{readPlcToPcResult.Message}");
                return;
            }
            var plcValues = readPlcToPcResult.Results.OfType<short>().ToArray();
            PLCAuto             = plcValues[0] == 1;// 设备手自动 VW8000
            PLCAlarm            = plcValues[1] == 1;//设备报警中 VW8002
            PLCInitialization   = plcValues[2] == 1;//设备初始化 VW8004
            PLCReqTest          = plcValues[3] == 1;//测试触发 VW8006
            PLCReqScan          = plcValues[4] == 1;//请求扫码结果 VW8008
            PLCNeedleCount      = plcValues[5]  ;   //探针使用次数 VW8010
            PLCReqMove          = plcValues[6] == 1;//请求移位 VW8012
            PLCMasterStart      = plcValues[7] == 1;//校准开始 VW8014
            PLCIniStart         = plcValues[8] == 1;//设备初始化完成 VW8016 

            Config.NeedleCount = plcValues[5];
            short[] signalValues = new short[plcValues.Length -1];
          
            //移除第6位
            Array.Copy(plcValues, 0, signalValues, 0, 5); 
            Array.Copy(plcValues, 6, signalValues, 5, 4);
            foreach (var signal in PLCtoPC)
            {
                signal.Status = plcValues[signal.Id - 1];
            }

            var readPcToPlcResult = commPLC.Read(new ReadFormat() { Address = "V7000", Length = 7, TypeCode = AddressType.Int16 });
            var pcValues = readPcToPlcResult.Results.OfType<short>().ToArray();
            short[] signalPcValues = new short[pcValues.Length - 1];

           
            //移除第2位
            Array.Copy(pcValues, 0, signalPcValues, 0, 1);
            Array.Copy(pcValues, 2, signalPcValues, 2, 6);
            foreach (var signal in PCtoPLC)
            {
                signal.Status = pcValues[signal.Id - 1];
            }

        }



        #endregion

        /// <summary>
        /// 从双字节整型值中提取指定位的信息。
        /// </summary>
        /// <param name="value">PLC返回的整型值。</param>
        /// <param name="bitIndex">要获取的位的索引（0表示最低位）。</param>
        /// <returns>返回指定位的布尔值（true表示该位为1，false表示该位为0）。</returns>
        public  bool GetBitValue(int value, int bitIndex)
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
        #region 重写



        protected override bool SelfCheck()
        { 
            if (!ConnectDevice<SiemensPLC>(ref commPLC)) return false;
            if (!ConnectDevice<TCPClientComm>(ref commVoltMeter) && ConnectR(commVoltMeter,2)) return false;
            if (!ConnectDevice<TCPClientComm>(ref commNVoltMeter) && ConnectV(commNVoltMeter, 3)) return false;
            if (!ConnectDevice<TCPClientComm>(ref commPVoltMeter) && ConnectV(commPVoltMeter, 4)) return false;
            if (!ConnectDevice<TCPClientComm>(ref commResitMeter) && ConnectV(commResitMeter, 5)) return false; 
       
            ShowMsg("自检成功！");
            return true;
        }

        protected override bool Stop()
        {
            ShowError("停止运行！");
            return true;
        }

        protected override void Run()
        {
            ShowMsg($"运行中{Guid.NewGuid()}");
        }


        #endregion
        #region UI 事件
        private void BtnHandlePLC_Click(object sender, RoutedEventArgs e)
        {
            GlobalPara.NavigateViewPara("10", new View.InternalView.PLCHandleData()
            {
                ScreenConfigs = GlobalPara.BaseDA.GetScreenConfig()

            });

        }
        private void BtnData_Click(object sender, RoutedEventArgs e)
        {
            GlobalPara.NavigateViewPara("11", new View.InternalView.DeviceData()
            {
                //todo:构建显示数据
                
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
        #endregion

    

        #region 后台线程 自动切换交接班 上传MES产量

        /// <summary>
        /// 达到设置时间自动切换班次
        /// </summary>
        private  void AutoSwitchShifts()
        {
            var currentHour = DateTime.Now.ToString("HH:mm");
            if (CheckInTime(currentHour, config.DayShift.ToString(), config.DayShiftInsertTime))
            {
                //当前时间和换班设置的时间一致 ，并且已经插入的时间不为空 或 当前日期不和插入日期一致，才进入
                GlobalPara.BaseDA.InsertUploadOutput(config.DayShift.ToString());
                Config.CurrentShift = CurrentShift = Shifts.白班;
                config.DayShiftInsertTime = DateTime.Now.ToString("yyyy-MM-dd");
                WriteConfig();
            }
            else if (CheckInTime(currentHour, config.NightShift.ToString(), config.NightShiftInsertTime))
            {
                GlobalPara.BaseDA.InsertUploadOutput(config.NightShift.ToString());
                Config.CurrentShift = CurrentShift = Shifts.夜班;
                config.NightShiftInsertTime = DateTime.Now.ToString("yyyy-MM-dd");
                WriteConfig();
            }
        }
        /// <summary>
        /// 后台线程检测固定时间进行上传产量信息和要校准工装
        /// </summary>
        private void BackThread()
        {
            while (true)
            { 
                var currentHour = DateTime.Now.ToString("HH:mm");
                AutoSwitchShifts();
                 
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
                 
                if (config.EnableMaster1 && CheckInTime(currentHour, config.MasterTime1.ToString(), config.MasterTimeInsertTime1))
                {
                    ShowMsg($"到达预定时间'{config.MasterTime1}',执行校准1");
                    if (!InMasterTime)
                    {
                        GetMaster();
                        ShowMsg($"到达预定时间'{config.MasterTime1}',执行校准1");
                    }
                    else
                    {
                        ShowMsg("已经在要校准,本次校准取消");
                    }
                    config.MasterTimeInsertTime1 = DateTime.Now.ToString("yyyy-MM-dd");
                    WriteConfig();
                }

                if (config.EnableMaster2 && CheckInTime(currentHour, config.MasterTime2.ToString(), config.MasterTimeInsertTime2))
                {
                    ShowMsg($"到达预定时间'{config.MasterTime2}',执行校准2");
                    if (!InMasterTime)
                    {
                        GetMaster();
                    }
                    else
                    {
                        ShowMsg("已经在要校准,本次校准取消");
                    }
                    config.MasterTimeInsertTime2 = DateTime.Now.ToString("yyyy-MM-dd");
                    WriteConfig();
                } 
                Thread.Sleep(5000);
            }
        }
         
        private bool CheckInTime(string current, string startTime, string insterTime)
        {
            if (string.IsNullOrWhiteSpace(current) || string.IsNullOrWhiteSpace(startTime)) return false;
            return current == startTime && (string.IsNullOrWhiteSpace(insterTime) || DateTime.Now.ToString("yyyy-MM-dd") != DateTime.Parse(insterTime).ToString("yyyy-MM-dd"));

        }
        private void WriteConfig()
        {
            JsonHelper.WriteJson(config, ConfigPath);
        }
        public void GetMaster()
        {
            //todo:这里调用master工装
        }

        #endregion
        #region MES


        bool UploadOutputData(DateTime startTime, DateTime endTime)
        {
            //这里上传mes 开始时间到结束时间产量
            return false;
        }
        #endregion


        #region 后台线程 自动切换交接班 上传MES产量

        /// <summary>
        /// 达到设置时间自动切换班次
        /// </summary>
        private  void AutoSwitchShifts()
        {
            var currentHour = DateTime.Now.ToString("HH:mm");
            if (CheckInTime(currentHour, config.DayShift.ToString(), config.DayShiftInsertTime))
            {
                //当前时间和换班设置的时间一致 ，并且已经插入的时间不为空 或 当前日期不和插入日期一致，才进入
                GlobalPara.BaseDA.InsertUploadOutput(config.DayShift.ToString());
                Config.CurrentShift = CurrentShift = Shifts.白班;
                config.DayShiftInsertTime = DateTime.Now.ToString("yyyy-MM-dd");
                WriteConfig();
            }
            else if (CheckInTime(currentHour, config.NightShift.ToString(), config.NightShiftInsertTime))
            {
                GlobalPara.BaseDA.InsertUploadOutput(config.NightShift.ToString());
                Config.CurrentShift = CurrentShift = Shifts.夜班;
                config.NightShiftInsertTime = DateTime.Now.ToString("yyyy-MM-dd");
                WriteConfig();
            }
        }
        /// <summary>
        /// 后台线程检测固定时间进行上传产量信息和要校准工装
        /// </summary>
        private void BackThread()
        {
            while (true)
            { 
                var currentHour = DateTime.Now.ToString("HH:mm");
                AutoSwitchShifts();
                 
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
                 
                if (config.EnableMaster1 && CheckInTime(currentHour, config.MasterTime1.ToString(), config.MasterTimeInsertTime1))
                {
                    ShowMsg($"到达预定时间'{config.MasterTime1}',执行校准1");
                    if (!InMasterTime)
                    {
                        GetMaster();
                        ShowMsg($"到达预定时间'{config.MasterTime1}',执行校准1");
                    }
                    else
                    {
                        ShowMsg("已经在要校准,本次校准取消");
                    }
                    config.MasterTimeInsertTime1 = DateTime.Now.ToString("yyyy-MM-dd");
                    WriteConfig();
                }

                if (config.EnableMaster2 && CheckInTime(currentHour, config.MasterTime2.ToString(), config.MasterTimeInsertTime2))
                {
                    ShowMsg($"到达预定时间'{config.MasterTime2}',执行校准2");
                    if (!InMasterTime)
                    {
                        GetMaster();
                    }
                    else
                    {
                        ShowMsg("已经在要校准,本次校准取消");
                    }
                    config.MasterTimeInsertTime2 = DateTime.Now.ToString("yyyy-MM-dd");
                    WriteConfig();
                } 
                Thread.Sleep(5000);
            }
        }
         
        private bool CheckInTime(string current, string startTime, string insterTime)
        {
            if (string.IsNullOrWhiteSpace(current) || string.IsNullOrWhiteSpace(startTime)) return false;
            return current == startTime && (string.IsNullOrWhiteSpace(insterTime) || DateTime.Now.ToString("yyyy-MM-dd") != DateTime.Parse(insterTime).ToString("yyyy-MM-dd"));

        }
        private void WriteConfig()
        {
            JsonHelper.WriteJson(config, ConfigPath);
        }
        public void GetMaster()
        {
            //todo:这里调用master工装
        }

        #endregion
        #region MES


        bool UploadOutputData(DateTime startTime, DateTime endTime)
        {
            //这里上传mes 开始时间到结束时间产量
            return false;
        }
        #endregion

    }
}
