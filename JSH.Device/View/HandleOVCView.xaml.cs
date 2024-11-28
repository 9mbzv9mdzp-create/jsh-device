using Communication.Configs;
using Communication.Interface;
using Communication.SerialPortm;
using Communication.TCP;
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
using Wpf.Ui.Controls;

namespace JSH.Device.View
{ 
    /// <summary>
    /// HandleOVCView.xaml 的交互逻辑
    /// </summary>
    public partial class HandleOVCView : DeviceControl
    {
     
        private  readonly string ConfigPath = Directory.GetCurrentDirectory() + @"\JSH_HandleOVC.json";


    

        #region 属性
        public float EnvTemperature { get; set; }
        public bool InMasterTime { get; set; }
        public HandleOCVConfig Config
        {
            get => config;
            set => SetProperty(ref config,value);
        }

        public Shifts CurrentShift { get => currentShift; set => SetProperty(ref currentShift,value); }

        #endregion
        #region 字段
        TCPClientComm tcpVoltmeter;
        SerialPortComm serialResitanceMeter;
        private HandleOCVConfig config;
        private Shifts currentShift;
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
                new SignalItem { Title = "扫码完成", Symbol = SymbolRegular.BarcodeScanner24, Status = 0,SignalType =1 },
                new SignalItem { Title = "测试结果", Symbol = SymbolRegular.Resize24, Status = 1,SignalType =1 },
                new SignalItem { Title = "允许位移", Symbol = SymbolRegular.ArrowStepOver16, Status = 1,SignalType =1 },
                new SignalItem { Title = "上位机启动", Symbol = SymbolRegular.SoundWaveCircle24, Status = 1,SignalType =1 },
                new SignalItem { Title = "NG复测", Symbol = SymbolRegular.ArrowReset24, Status = 1 ,SignalType =1},
                new SignalItem { Title = "结果反馈", Symbol = SymbolRegular.PeopleSearch24, Status = 1,SignalType =1 },
            };
            PLCtoPC = new ObservableCollection<SignalItem>()
            {
                new SignalItem { Title = "自动", Symbol = SymbolRegular.Connected16, Status = 1 ,SignalType =2},
                new SignalItem { Title = "报警", Symbol = SymbolRegular.Warning12, Status = 1,SignalType =2 },
                new SignalItem { Title = "初始化", Symbol = SymbolRegular.ArrowStepOver16, Status = 1,SignalType =2 },
                new SignalItem { Title = "测试触发", Symbol = SymbolRegular.SoundWaveCircle24, Status = 1 ,SignalType =2},
                new SignalItem { Title = "扫码请求", Symbol = SymbolRegular.BarcodeScanner24, Status = 1,SignalType =2 },
                new SignalItem { Title = "请求位移", Symbol = SymbolRegular.TableMoveRight24, Status = 1,SignalType =2 },
                new SignalItem { Title = "校准开始", Symbol = SymbolRegular.Check24, Status = 1 ,SignalType =2},
                new SignalItem { Title = "初始完成", Symbol = SymbolRegular.ArrowCounterclockwise24, Status = 1,SignalType =2 }
            };
            SystemToPC = new ObservableCollection<SignalItem>()
            {
                 new SignalItem { Title = "MES", Symbol = SymbolRegular.CheckmarkCircle24, Status = 1 ,SignalType =2},
                 new SignalItem { Title = "内阻表", Symbol = SymbolRegular.CheckmarkCircle24, Status = 1 ,SignalType =2},
                 new SignalItem { Title = "电压表", Symbol = SymbolRegular.CheckmarkCircle24, Status = 1 ,SignalType =2},
                 new SignalItem { Title = "PLC", Symbol = SymbolRegular.CheckmarkCircle24, Status = 1 ,SignalType =2},
                 new SignalItem { Title = "温度仪", Symbol = SymbolRegular.CheckmarkCircle24, Status = 1 ,SignalType =2},
            };

            BtnStop.Click += BtnStop_Click;
            BtnPlay.Click += BtnStart_Click;
            BtnConfig.Click += BtnConfig_Click;
            BtnData.Click += BtnData_Click;
            BtnHandlePLC.Click += BtnHandlePLC_Click;
        }

    
        #endregion
        #region 重写
        protected override bool SelfCheck()
        {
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
            GlobalPara.NavigateViewPara("10", new View.InternalView.PLCHandleData());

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

        #region 仪表连接

     

        private bool ConnectVoltMeter( ref TCPClientComm tcpVoltmeter)
        {
            try
            { 
                tcpVoltmeter?.Disconnect();
                tcpVoltmeter = null;
                tcpVoltmeter = new TCPClientComm( Config.VoltaMeterConfig);
                var result = tcpVoltmeter.Connect();
                Thread.Sleep(500);
                if (tcpVoltmeter.IsConnected)
                {
                    tcpVoltmeter.Write("SENS:FUNC 'VOLT:DC'" );
                    tcpVoltmeter.Write("SENS:VOLT:RANG 10" );
                    tcpVoltmeter.Write("SENS:VOLT:AVER ON" );
                    ShowMsg("电压表通信成功");
                    return tcpVoltmeter.IsConnected;
                }
                else
                {
                    ShowError($"电压表通信失败`{result.Message}`");
                    return false;
                }
            }
            catch (Exception ex)
            {
                ShowError($"与电压表通信出现未知错误,'{ex.Message}','{Config.VoltaMeterConfig.IP}','{Config.VoltaMeterConfig.Port}'" );
                return false;
            }
        } 
        /// <summary>
        /// 连接内阻表 3562
        /// </summary>
        /// <param name="serialPortComm"></param>
        /// <returns></returns>
        private bool ConnectResistanceMeter(ref SerialPortComm serialPortComm)
        {
            try
            {
                if (serialPortComm == null)
                {
                    serialPortComm = new SerialPortComm( );
                }
                if (serialPortComm.IsConnected)
                    serialPortComm.Disconnect();
                serialPortComm.Connect();
                serialPortComm.Write("*IDN?\r");
                Thread.Sleep(500);
                string sRtn = serialPortComm.Read() ;
                if (string.IsNullOrEmpty(sRtn))
                {
                    ShowMsg("内阻表通信失败，请检查端口或线路!");
                    return false;
                }
                else
                {
                    serialPortComm.Write(":SAMP:RATE MED\r");
                    ShowMsg("内阻表连接成功");
                    return serialPortComm.IsConnected;
                }
            }
            catch (Exception ex)
            {
                ShowError($"与电阻表通信出现未知错误,'{ex.Message}','{Config.ResistanceMeterConfig}'");
                return false;
            }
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
