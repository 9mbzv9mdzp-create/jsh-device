using ApiHandle;
using Communication;
using Communication.Base;
using Communication.Configs;
using Communication.PLC;
using DataBase.Entity;
using DataBase.Entity.AVIC_OCV;
using JSH.Device.Configs.OCVConfig;
using JSH.Device.Configs.RobotConfig;
using JSH.Device.Controls;
using JSH.Device.Tools.ScannerBase;
using System;
using System.Collections.Generic;
using System.Collections.ObjectModel;
using System.Globalization;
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
using static JSH.Device.View.OCVTestView;

namespace JSH.Device.View
{
    /// <summary>
    /// AVICHandleOCVView.xaml 的交互逻辑
    /// </summary>
    public partial class AVICHandleOCVView : DeviceControl
    {
        public override string ConfigPath => Directory.GetCurrentDirectory() + @"\JSH_AVICHandleOCV.json";
        #region 字段 
        public static CMES mes = new CMES();
        private AVICHandleOCVConfig config;
        /// <summary>
        /// 环境温度
        /// </summary>
        public float EnvTemperature { get; set; }

        private ObservableCollection<avic_ocv_test> ocvdata = new ObservableCollection<avic_ocv_test>()
        {
                new avic_ocv_test()
                {
                    TrayCode="test"+DateTime.Now.ToString("yyyyMMdd"),
                    BatteryCode="1234567891234567123",
                    ChannelNo=1,
                    Voltage=3.14f,
                    PositivePoleV=0.002f,
                    NegativePoleV=0.001f,
                    ShellVoltage=0,
                    Resistance=0.2f,
                    EnvTemperature=23.9f,
                    CellTemperature=24,
                    TestTime=DateTime.Now,
                    Result="1",
                },
                new avic_ocv_test()
                {
                    TrayCode="test"+DateTime.Now.ToString("yyyyMMdd"),
                    BatteryCode="1234567891234567123",
                    ChannelNo=1,
                    Voltage=3.14f,
                    PositivePoleV=0.002f,
                    NegativePoleV=0.001f,
                    ShellVoltage=0,
                    Resistance=0.2f,
                    EnvTemperature=23.9f,
                    CellTemperature=24,
                    TestTime=DateTime.Now,
                    Result="3",
                },
                new avic_ocv_test()
                {
                    TrayCode="test"+DateTime.Now.ToString("yyyyMMdd"),
                    BatteryCode="1234567891234567123",
                    ChannelNo=1,
                    Voltage=3.14f,
                    PositivePoleV=0.002f,
                    NegativePoleV=0.001f,
                    ShellVoltage=0,
                    Resistance=0.2f,
                    EnvTemperature=23.9f,
                    CellTemperature=24,
                    TestTime=DateTime.Now,
                    Result="2",
                },
                new avic_ocv_test()
                {
                    TrayCode="test"+DateTime.Now.ToString("yyyyMMdd"),
                    BatteryCode="1234567891234567123",
                    ChannelNo=1,
                    Voltage=3.14f,
                    PositivePoleV=0.002f,
                    NegativePoleV=0.001f,
                    ShellVoltage=0,
                    Resistance=0.2f,
                    EnvTemperature=23.9f,
                    CellTemperature=24,
                    TestTime=DateTime.Now,
                    Result="2",
                },
                new avic_ocv_test()
                {
                    TrayCode="test"+DateTime.Now.ToString("yyyyMMdd"),
                    BatteryCode="1234567891234567123",
                    ChannelNo=1,
                    Voltage=3.14f,
                    PositivePoleV=0.002f,
                    NegativePoleV=0.001f,
                    ShellVoltage=0,
                    Resistance=0.2f,
                    EnvTemperature=23.9f,
                    CellTemperature=24,
                    TestTime=DateTime.Now,
                    Result="1",
                },
                new avic_ocv_test()
                {
                    TrayCode="test"+DateTime.Now.ToString("yyyyMMdd"),
                    BatteryCode="1234567891234567123",
                    ChannelNo=1,
                    Voltage=3.14f,
                    PositivePoleV=0.002f,
                    NegativePoleV=0.001f,
                    ShellVoltage=0,
                    Resistance=0.2f,
                    EnvTemperature=23.9f,
                    CellTemperature=24,
                    TestTime=DateTime.Now,
                    Result="1",
                },
                new avic_ocv_test()
                {
                    TrayCode="test"+DateTime.Now.ToString("yyyyMMdd"),
                    BatteryCode="1234567891234567123",
                    ChannelNo=1,
                    Voltage=3.14f,
                    PositivePoleV=0.002f,
                    NegativePoleV=0.001f,
                    ShellVoltage=0,
                    Resistance=0.2f,
                    EnvTemperature=23.9f,
                    CellTemperature=24,
                    TestTime=DateTime.Now,
                    Result="1",
                },
                new avic_ocv_test()
                {
                    TrayCode="test"+DateTime.Now.ToString("yyyyMMdd"),
                    BatteryCode="1234567891234567123",
                    ChannelNo=1,
                    Voltage=3.14f,
                    PositivePoleV=0.002f,
                    NegativePoleV=0.001f,
                    ShellVoltage=0,
                    Resistance=0.2f,
                    EnvTemperature=23.9f,
                    CellTemperature=24,
                    TestTime=DateTime.Now,
                    Result="1",
                },
                new avic_ocv_test()
                {
                    TrayCode="test"+DateTime.Now.ToString("yyyyMMdd"),
                    BatteryCode="1234567891234567123",
                    ChannelNo=1,
                    Voltage=3.14f,
                    PositivePoleV=0.002f,
                    NegativePoleV=0.001f,
                    ShellVoltage=0,
                    Resistance=0.2f,
                    EnvTemperature=23.9f,
                    CellTemperature=24,
                    TestTime=DateTime.Now,
                    Result="1",
                },
                new avic_ocv_test()
                {
                    TrayCode="test"+DateTime.Now.ToString("yyyyMMdd"),
                    BatteryCode="1234567891234567123",
                    ChannelNo=1,
                    Voltage=3.14f,
                    PositivePoleV=0.002f,
                    NegativePoleV=0.001f,
                    ShellVoltage=0,
                    Resistance=0.2f,
                    EnvTemperature=23.9f,
                    CellTemperature=24,
                    TestTime=DateTime.Now,
                    Result="1",
                },
                new avic_ocv_test()
                {
                    TrayCode="test"+DateTime.Now.ToString("yyyyMMdd"),
                    BatteryCode="1234567891234567123",
                    ChannelNo=1,
                    Voltage=3.14f,
                    PositivePoleV=0.002f,
                    NegativePoleV=0.001f,
                    ShellVoltage=0,
                    Resistance=0.2f,
                    EnvTemperature=23.9f,
                    CellTemperature=24,
                    TestTime=DateTime.Now,
                    Result="1",
                },
                new avic_ocv_test()
                {
                    TrayCode="test"+DateTime.Now.ToString("yyyyMMdd"),
                    BatteryCode="1234567891234567123",
                    ChannelNo=1,
                    Voltage=3.14f,
                    PositivePoleV=0.002f,
                    NegativePoleV=0.001f,
                    ShellVoltage=0,
                    Resistance=0.2f,
                    EnvTemperature=23.9f,
                    CellTemperature=24,
                    TestTime=DateTime.Now,
                    Result="1",
                },
                new avic_ocv_test()
                {
                    TrayCode="test"+DateTime.Now.ToString("yyyyMMdd"),
                    BatteryCode="1234567891234567123",
                    ChannelNo=1,
                    Voltage=3.14f,
                    PositivePoleV=0.002f,
                    NegativePoleV=0.001f,
                    ShellVoltage=0,
                    Resistance=0.2f,
                    EnvTemperature=23.9f,
                    CellTemperature=24,
                    TestTime=DateTime.Now,
                    Result="1",
                },
                new avic_ocv_test()
                {
                    TrayCode="test"+DateTime.Now.ToString("yyyyMMdd"),
                    BatteryCode="1234567891234567123",
                    ChannelNo=1,
                    Voltage=3.14f,
                    PositivePoleV=0.002f,
                    NegativePoleV=0.001f,
                    ShellVoltage=0,
                    Resistance=0.2f,
                    EnvTemperature=23.9f,
                    CellTemperature=24,
                    TestTime=DateTime.Now,
                    Result="1",
                },
                new avic_ocv_test()
                {
                    TrayCode="test"+DateTime.Now.ToString("yyyyMMdd"),
                    BatteryCode="1234567891234567123",
                    ChannelNo=1,
                    Voltage=3.14f,
                    PositivePoleV=0.002f,
                    NegativePoleV=0.001f,
                    ShellVoltage=0,
                    Resistance=0.2f,
                    EnvTemperature=23.9f,
                    CellTemperature=24,
                    TestTime=DateTime.Now,
                    Result="1",
                },
                new avic_ocv_test()
                {
                    TrayCode="test"+DateTime.Now.ToString("yyyyMMdd"),
                    BatteryCode="1234567891234567123",
                    ChannelNo=1,
                    Voltage=3.14f,
                    PositivePoleV=0.002f,
                    NegativePoleV=0.001f,
                    ShellVoltage=0,
                    Resistance=0.2f,
                    EnvTemperature=23.9f,
                    CellTemperature=24,
                    TestTime=DateTime.Now,
                    Result="1",
                },
                new avic_ocv_test()
                {
                    TrayCode="test"+DateTime.Now.ToString("yyyyMMdd"),
                    BatteryCode="1234567891234567123",
                    ChannelNo=1,
                    Voltage=3.14f,
                    PositivePoleV=0.002f,
                    NegativePoleV=0.001f,
                    ShellVoltage=0,
                    Resistance=0.2f,
                    EnvTemperature=23.9f,
                    CellTemperature=24,
                    TestTime=DateTime.Now,
                    Result="1",
                },
                new avic_ocv_test()
                {
                    TrayCode="test"+DateTime.Now.ToString("yyyyMMdd"),
                    BatteryCode="1234567891234567123",
                    ChannelNo=1,
                    Voltage=3.14f,
                    PositivePoleV=0.002f,
                    NegativePoleV=0.001f,
                    ShellVoltage=0,
                    Resistance=0.2f,
                    EnvTemperature=23.9f,
                    CellTemperature=24,
                    TestTime=DateTime.Now,
                    Result="1",
                },
                new avic_ocv_test()
                {
                    TrayCode="test"+DateTime.Now.ToString("yyyyMMdd"),
                    BatteryCode="1234567891234567123",
                    ChannelNo=1,
                    Voltage=3.14f,
                    PositivePoleV=0.002f,
                    NegativePoleV=0.001f,
                    ShellVoltage=0,
                    Resistance=0.2f,
                    EnvTemperature=23.9f,
                    CellTemperature=24,
                    TestTime=DateTime.Now,
                    Result="1",
                },
                new avic_ocv_test()
                {
                    TrayCode="test"+DateTime.Now.ToString("yyyyMMdd"),
                    BatteryCode="1234567891234567123",
                    ChannelNo=1,
                    Voltage=3.14f,
                    PositivePoleV=0.002f,
                    NegativePoleV=0.001f,
                    ShellVoltage=0,
                    Resistance=0.2f,
                    EnvTemperature=23.9f,
                    CellTemperature=24,
                    TestTime=DateTime.Now,
                    Result="1",
                },
                new avic_ocv_test()
                {
                    TrayCode="test"+DateTime.Now.ToString("yyyyMMdd"),
                    BatteryCode="1234567891234567123",
                    ChannelNo=1,
                    Voltage=3.14f,
                    PositivePoleV=0.002f,
                    NegativePoleV=0.001f,
                    ShellVoltage=0,
                    Resistance=0.2f,
                    EnvTemperature=23.9f,
                    CellTemperature=24,
                    TestTime=DateTime.Now,
                    Result="1",
                },
                new avic_ocv_test()
                {
                    TrayCode="test"+DateTime.Now.ToString("yyyyMMdd"),
                    BatteryCode="1234567891234567123",
                    ChannelNo=1,
                    Voltage=3.14f,
                    PositivePoleV=0.002f,
                    NegativePoleV=0.001f,
                    ShellVoltage=0,
                    Resistance=0.2f,
                    EnvTemperature=23.9f,
                    CellTemperature=24,
                    TestTime=DateTime.Now,
                    Result="1",
                },
                new avic_ocv_test()
                {
                    TrayCode="test"+DateTime.Now.ToString("yyyyMMdd"),
                    BatteryCode="1234567891234567123",
                    ChannelNo=1,
                    Voltage=3.14f,
                    PositivePoleV=0.002f,
                    NegativePoleV=0.001f,
                    ShellVoltage=0,
                    Resistance=0.2f,
                    EnvTemperature=23.9f,
                    CellTemperature=24,
                    TestTime=DateTime.Now,
                    Result="1",
                },
                new avic_ocv_test()
                {
                    TrayCode="test"+DateTime.Now.ToString("yyyyMMdd"),
                    BatteryCode="1234567891234567123",
                    ChannelNo=1,
                    Voltage=3.14f,
                    PositivePoleV=0.002f,
                    NegativePoleV=0.001f,
                    ShellVoltage=0,
                    Resistance=0.2f,
                    EnvTemperature=23.9f,
                    CellTemperature=24,
                    TestTime=DateTime.Now,
                    Result="1",
                },
                new avic_ocv_test()
                {
                    TrayCode="test"+DateTime.Now.ToString("yyyyMMdd"),
                    BatteryCode="1234567891234567123",
                    ChannelNo=1,
                    Voltage=3.14f,
                    PositivePoleV=0.002f,
                    NegativePoleV=0.001f,
                    ShellVoltage=0,
                    Resistance=0.2f,
                    EnvTemperature=23.9f,
                    CellTemperature=24,
                    TestTime=DateTime.Now,
                    Result="1",
                },
                new avic_ocv_test()
                {
                    TrayCode="test"+DateTime.Now.ToString("yyyyMMdd"),
                    BatteryCode="1234567891234567123",
                    ChannelNo=1,
                    Voltage=3.14f,
                    PositivePoleV=0.002f,
                    NegativePoleV=0.001f,
                    ShellVoltage=0,
                    Resistance=0.2f,
                    EnvTemperature=23.9f,
                    CellTemperature=24,
                    TestTime=DateTime.Now,
                    Result="1",
                },
                new avic_ocv_test()
                {
                    TrayCode="test"+DateTime.Now.ToString("yyyyMMdd"),
                    BatteryCode="1234567891234567123",
                    ChannelNo=1,
                    Voltage=3.14f,
                    PositivePoleV=0.002f,
                    NegativePoleV=0.001f,
                    ShellVoltage=0,
                    Resistance=0.2f,
                    EnvTemperature=23.9f,
                    CellTemperature=24,
                    TestTime=DateTime.Now,
                    Result="1",
                },
                new avic_ocv_test()
                {
                    TrayCode="test"+DateTime.Now.ToString("yyyyMMdd"),
                    BatteryCode="1234567891234567123",
                    ChannelNo=1,
                    Voltage=3.14f,
                    PositivePoleV=0.002f,
                    NegativePoleV=0.001f,
                    ShellVoltage=0,
                    Resistance=0.2f,
                    EnvTemperature=23.9f,
                    CellTemperature=24,
                    TestTime=DateTime.Now,
                    Result="1",
                },
                new avic_ocv_test()
                {
                    TrayCode="test"+DateTime.Now.ToString("yyyyMMdd"),
                    BatteryCode="1234567891234567123",
                    ChannelNo=1,
                    Voltage=3.14f,
                    PositivePoleV=0.002f,
                    NegativePoleV=0.001f,
                    ShellVoltage=0,
                    Resistance=0.2f,
                    EnvTemperature=23.9f,
                    CellTemperature=24,
                    TestTime=DateTime.Now,
                    Result="1",
                },
                new avic_ocv_test()
                {
                    TrayCode="test"+DateTime.Now.ToString("yyyyMMdd"),
                    BatteryCode="1234567891234567123",
                    ChannelNo=1,
                    Voltage=3.14f,
                    PositivePoleV=0.002f,
                    NegativePoleV=0.001f,
                    ShellVoltage=0,
                    Resistance=0.2f,
                    EnvTemperature=23.9f,
                    CellTemperature=24,
                    TestTime=DateTime.Now,
                    Result="1",
                },
                new avic_ocv_test()
                {
                    TrayCode="test"+DateTime.Now.ToString("yyyyMMdd"),
                    BatteryCode="1234567891234567123",
                    ChannelNo=1,
                    Voltage=3.14f,
                    PositivePoleV=0.002f,
                    NegativePoleV=0.001f,
                    ShellVoltage=0,
                    Resistance=0.2f,
                    EnvTemperature=23.9f,
                    CellTemperature=24,
                    TestTime=DateTime.Now,
                    Result="1",
                },
                new avic_ocv_test()
                {
                    TrayCode="test"+DateTime.Now.ToString("yyyyMMdd"),
                    BatteryCode="1234567891234567123",
                    ChannelNo=1,
                    Voltage=3.14f,
                    PositivePoleV=0.002f,
                    NegativePoleV=0.001f,
                    ShellVoltage=0,
                    Resistance=0.2f,
                    EnvTemperature=23.9f,
                    CellTemperature=24,
                    TestTime=DateTime.Now,
                    Result="1",
                },
                new avic_ocv_test()
                {
                    TrayCode="test"+DateTime.Now.ToString("yyyyMMdd"),
                    BatteryCode="1234567891234567123",
                    ChannelNo=1,
                    Voltage=3.14f,
                    PositivePoleV=0.002f,
                    NegativePoleV=0.001f,
                    ShellVoltage=0,
                    Resistance=0.2f,
                    EnvTemperature=23.9f,
                    CellTemperature=24,
                    TestTime=DateTime.Now,
                    Result="1",
                },
                new avic_ocv_test()
                {
                    TrayCode="test"+DateTime.Now.ToString("yyyyMMdd"),
                    BatteryCode="1234567891234567123",
                    ChannelNo=1,
                    Voltage=3.14f,
                    PositivePoleV=0.002f,
                    NegativePoleV=0.001f,
                    ShellVoltage=0,
                    Resistance=0.2f,
                    EnvTemperature=23.9f,
                    CellTemperature=24,
                    TestTime=DateTime.Now,
                    Result="1",
                },
                new avic_ocv_test()
                {
                    TrayCode="test"+DateTime.Now.ToString("yyyyMMdd"),
                    BatteryCode="1234567891234567123",
                    ChannelNo=1,
                    Voltage=3.14f,
                    PositivePoleV=0.002f,
                    NegativePoleV=0.001f,
                    ShellVoltage=0,
                    Resistance=0.2f,
                    EnvTemperature=23.9f,
                    CellTemperature=24,
                    TestTime=DateTime.Now,
                    Result="1",
                },
                new avic_ocv_test()
                {
                    TrayCode="test"+DateTime.Now.ToString("yyyyMMdd"),
                    BatteryCode="1234567891234567123",
                    ChannelNo=1,
                    Voltage=3.14f,
                    PositivePoleV=0.002f,
                    NegativePoleV=0.001f,
                    ShellVoltage=0,
                    Resistance=0.2f,
                    EnvTemperature=23.9f,
                    CellTemperature=24,
                    TestTime=DateTime.Now,
                    Result="0",
                }


        };

        /// <summary>
        /// PLC
        /// </summary>
        CommunicationBase commPLC;
        /// <summary>
        /// 托盘扫码枪1
        /// </summary>
        RFIDTCPReader commTrayScan;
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
        /// 托盘电芯条码
        /// </summary>
        private List<avic_ocv_test> TrayBatteryCodes;

        #endregion

        #region 属性
        public AVICHandleOCVConfig Config
        {
            get => config;
            set => SetProperty(ref config, value);
        }
        public ObservableCollection<avic_ocv_test> OCVData
        {
            get => ocvdata; set
            {
                ocvdata = value;
                OnPropertyChanged();
            }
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
        /// PLC初始化
        /// </summary>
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
        /// 请求电池测温
        /// </summary>
        public bool PLCReqCellTemp { get; set; }
        /// <summary>
        /// 请求出盘
        /// </summary>
        public bool PLCReqOutTray { get; set; }
        /// <summary>
        /// 请求测试的通道号
        /// </summary>
        public int PLCReqChannel { get; set; }
        /// <summary>
        /// 通道1次数累计
        /// </summary>
        public int PLCChannelOneCount { get; set; }
        /// <summary>
        /// 通道2次数累计
        /// </summary>
        public int PLCChannelTwoCount { get; set; }
        /// <summary>
        /// 请求校准
        /// </summary>
        public bool PLCMasterStart { get; set; }
        /// <summary>
        /// 请求清零
        /// </summary>
        public bool PLCCleraStart { get; set; }
        /// <summary>
        /// 初始化完成
        /// </summary>
        public bool PLCIniStart { get; set; }
        /// <summary>
        /// 请求挑选
        /// </summary>
        public bool PLCReqSelect { get; set; }
        /// <summary>
        /// 上爪请求
        /// </summary>
        public int PLCReqUpClaw { get; set; }
        /// <summary>
        /// 下爪请求
        /// </summary>
        public int PLCReqDownClaw { get; set; }
        #endregion

        #endregion

        public AVICHandleOCVView():base()
        {
            InitializeComponent();
            if (InDesignMode)
            {
                Config = new AVICHandleOCVConfig();
            }
            Loaded += (s, e) =>
            {
                Config = JsonHelper.ReadJson<AVICHandleOCVConfig>(ConfigPath, true);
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
            //if (!ConnectDevice<SiemensPLC>(ref commPLC, Config.PLCConfig)) return false;
            //if (!ConnectRFIDScan(ref commTrayScan, Config.TraycodeReaderConfig)) return false;
            SystemToPC.SetSignalStatus(2, 1);
            //commPLC.Write(new WriteFormat() { Address = " ", Value = 1 });
            ShowMsg("自检成功！");
            return true;
        }

        protected override bool Stop()
        {
            commPLC?.Write(new WriteFormat() { Address = " ", Value = 0 });
            commPLC?.Disconnect();
            commTrayScan?.Disconnection();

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
                 new SignalItem { Id =3, Title = "内阻表", Symbol = SymbolRegular.CheckmarkCircle24, Status = 0 ,SignalType =2},
                 new SignalItem { Id =4, Title = "电压表", Symbol = SymbolRegular.CheckmarkCircle24, Status = 0 ,SignalType =2},
                 new SignalItem { Id =5, Title = "壳压表", Symbol = SymbolRegular.CheckmarkCircle24, Status = 0 ,SignalType =2},
                 new SignalItem { Id =6, Title = "温度仪", Symbol = SymbolRegular.CheckmarkCircle24, Status = 0 ,SignalType =2},
            };
            BtnStop.Click += BtnStop_Click;
            BtnPlay.Click += BtnStart_Click;
            BtnConfig.Click += BtnConfig_Click;
            BtnData.Click += BtnData_Click;
            BtnHandlePLC.Click += BtnHandlePLC_Click;
            BtnLog.Click += BtnLog_Click;

            if (InDesignMode) return;
            Config = JsonHelper.ReadJson<AVICHandleOCVConfig>(ConfigPath, true); 
            Alarms = GlobalPara.BaseDA.GetAlarms(Config.DeviceId);
            GlobalPara.BaseDA.AlarmEndFromStart();
            LogName = "中航OCV日志";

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
        #region 数据读取

        /// <summary>
        /// 读取PLC数据
        /// </summary>
        /// <returns></returns>
        private bool ReadPLC()
        {
            var readPlcToPcResult = commPLC.Read(new ReadFormat() { Address = "", Length = 15, TypeCode = AddressType.Int16 });
            if (!readPlcToPcResult.IsSuccess)
            {
                ShowError($"读取PLC->PC失败，{readPlcToPcResult.Message}");
                return false;
            } 
            var plcValues = readPlcToPcResult.Results.OfType<short>().ToArray();
            PLCAuto = plcValues[0] == 1;
            PLCAlarm = plcValues[1] == 1;
            PLCInitialization = plcValues[2] == 1;
            PLCIniStart = plcValues[3] == 1;
            PLCReqTest = plcValues[4] == 1;
            PLCReqScan = plcValues[5] == 1;
            PLCReqCellTemp = plcValues[6] == 1;
            PLCReqOutTray = plcValues[7] == 1;
            PLCMasterStart = plcValues[8] == 1;
            PLCCleraStart = plcValues[9] == 1;
            PLCReqUpClaw = plcValues[10];
            PLCReqSelect = plcValues[11] == 1;
            PLCReqChannel = plcValues[12];
            PLCReqDownClaw = plcValues[13];
            PLCChannelTwoCount = plcValues[14];
            IsManual = !PLCAuto;
            for (int i = 1; i <= plcValues.Length; i++)
            {
                if (i == 15) continue;
                int id = i > 15 ? i - 1 : i;

                PLCtoPC.SetSignalStatus(id, plcValues[i - 1]);
            }

            var readPcToPlcResult = commPLC.Read(new ReadFormat() { Address = "", Length = 7, TypeCode = AddressType.Int16 });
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
        #endregion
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
                DeviceId = Config.DeviceId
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
    }
} 
