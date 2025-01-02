using ApiHandle;
using Communication.Base;
using DataBase.Entity;
using JSH.Device.Configs.RobotConfig;
using JSH.Device.Controls;
using LiveCharts;
using LiveCharts.Wpf;
using System;
using System.Collections.Generic;
using System.Collections.ObjectModel;
using System.ComponentModel;
using System.IO;
using System.Linq;
using System.Runtime.CompilerServices;
using System.Security.Cryptography;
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
using Utility;
using Wpf.Ui.Controls;
using static JSH.Device.View.HandleOVCView;

namespace JSH.Device.View
{
    /// <summary>
    /// GradeView.xaml 的交互逻辑
    /// </summary>
    public partial class GradeView : DeviceControl
    {
        public override string ConfigPath => Directory.GetCurrentDirectory() + @"\JSH_GradeRobot.json";
        #region 字段
        public static CMES mes = new CMES();
        private GradeRobotConfig config;
        /// <summary>
        /// PLC
        /// </summary>
        CommunicationBase commPLC;
        /// <summary>
        /// PLC报警
        /// </summary>
        private List<wcs_alarm_dic> Alarms;
        private ObservableCollection<AlarmData> alarmStr = new ObservableCollection<AlarmData>();
        /// <summary>
        /// PLC自动
        /// </summary>
        private bool pLCAuto;
        /// <summary>
        /// PLC手动
        /// </summary>
        private bool isManual;
        /// <summary>
        /// PLC是否报警
        /// </summary>
        private bool plcInAlarm;
        #endregion
        #region 属性

        public GradeRobotConfig Config
        {
            get => config;
            set => SetProperty(ref config, value);
        }
        public ObservableCollection<AlarmData> AlarmStr { get => alarmStr; set => SetProperty(ref alarmStr, value); }
        public bool IsManual { get => isManual; set => SetProperty(ref isManual, value); }
        public bool PlcInAlarm { get => plcInAlarm; set => SetProperty(ref plcInAlarm, value); }
        #endregion
        public GradeView():base()
        {
            InitializeComponent();
            if (InDesignMode)
            {
                Config = new GradeRobotConfig();
            }

            Loaded += (s, e) =>
            {
                Config = JsonHelper.ReadJson<GradeRobotConfig>(ConfigPath, true);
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
        #region 私有方法

        #region 界面


        #endregion
        public void Initialzation()
        {
            PCtoPLC = new ObservableCollection<SignalItem>()
            {
                new SignalItem {Id = 1, Title = "上位机启动", Symbol = SymbolRegular.SoundWaveCircle24, Status = 1,SignalType =1 }, 
            };
            PLCtoPC = new ObservableCollection<SignalItem>()
            {
                new SignalItem {Id = 1,  Title = "自动", Symbol = SymbolRegular.Connected16, Status = 1 ,SignalType =2},
                new SignalItem {Id = 2,  Title = "报警", Symbol = SymbolRegular.Warning12, Status = 1,SignalType =2 },
                new SignalItem {Id = 3, Title = "初始化", Symbol = SymbolRegular.ArrowStepOver16, Status = 1,SignalType =2 },
                new SignalItem {Id = 4, Title = "初始化完成", Symbol = SymbolRegular.ArrowStepOver16, Status = 1,SignalType =2 }, 
            };
            SystemToPC = new ObservableCollection<SignalItem>()
            {
                 new SignalItem { Id =1,Title = "MES", Symbol = SymbolRegular.CheckmarkCircle24, Status = 1 ,SignalType =2},
                 new SignalItem { Id =2, Title = "PLC", Symbol = SymbolRegular.CheckmarkCircle24, Status = 0 ,SignalType =2},
                 new SignalItem { Id =3, Title = "机器人1", Symbol = SymbolRegular.CheckmarkCircle24, Status = 0 ,SignalType =2},
                 new SignalItem { Id =4, Title = "机器人2", Symbol = SymbolRegular.CheckmarkCircle24, Status = 0 ,SignalType =2},
                 new SignalItem { Id =5, Title = "机器人3", Symbol = SymbolRegular.CheckmarkCircle24, Status = 0 ,SignalType =2},
            };
            BtnConfig.Click += BtnConfig_Click;
            BtnStop.Click += BtnStop_Click;
            BtnPlay.Click += BtnStart_Click;
            BtnData.Click += BtnData_Click;
            BtnLog.Click += BtnLog_Click;


            if (InDesignMode) return;
            Config = JsonHelper.ReadJson<GradeRobotConfig>(ConfigPath, true);
            Config.DeviceId = Config.PlcBindId;
            WriteConfig(Config);
            Alarms = GlobalPara.BaseDA.GetAlarms(Config.DeviceId);

            GlobalPara.BaseDA.AlarmEndFromStart();
            LogName = "分档机器人日志";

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
