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

namespace JSH.Device.View
{
    /// <summary>
    /// BreakRobotView.xaml 的交互逻辑
    /// </summary>
    public partial class BreakRobotView : DeviceControl
    {
        public override string ConfigPath =>  Directory.GetCurrentDirectory() + @"\JSH_BreakRobot.json"; 
        private BreakRobotConfig config; 

        public BreakRobotConfig Config
        {
            get => config;
            set => SetProperty(ref config, value);
        } 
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
        #region chart
        private void LoadedChart()
        {
            SeriesCollection = new SeriesCollection
            {
                 new LineSeries
                {
                    Title = "产量",
                    Values = new ChartValues<double> { 60, 70, 80, 65 ,55 },

                },
                new LineSeries
                {
                    Title = "停机时间",
                    Values = new ChartValues<double> { 3, 1, 0, 3 ,4 },

                },


            };

            Labels = new[] { "09", "10", "11", "12", "13", "14", "15", "16", "17", "18" };
            YFormatter = value => value + "PCS";
        }

        public SeriesCollection SeriesCollection { get; set; }
        public string[] Labels { get; set; }
        public Func<double, string> YFormatter { get; set; }

        #endregion

        #region 私有方法

        private void Initialzation()
        {
            PCtoPLC = new ObservableCollection<SignalItem>()
            {
                new SignalItem { Title = "上位机启动", Symbol = SymbolRegular.SoundWaveCircle24, Status = 1,SignalType =1 },
            };
            PLCtoPC = new ObservableCollection<SignalItem>()
            {
                new SignalItem { Title = "自动", Symbol = SymbolRegular.Connected16, Status = 1 ,SignalType =2},
                new SignalItem { Title = "报警", Symbol = SymbolRegular.Warning12, Status = 1,SignalType =2 },
                new SignalItem { Title = "初始化", Symbol = SymbolRegular.ArrowStepOver16, Status = 1,SignalType =2 },
            };
            SystemToPC = new ObservableCollection<SignalItem>()
            {
                 new SignalItem { Title = "MES", Symbol = SymbolRegular.CheckmarkCircle24, Status = 1 ,SignalType =2},
            };

            BtnConfig.Click += BtnConfig_Click;
            BtnStop.Click += BtnStop_Click;
            BtnPlay.Click += BtnStart_Click;
            BtnData.Click += BtnData_Click;
            BtnLog.Click += BtnLog_Click;

            LogName = "拆盘机器人日志";
        }

        #endregion


        #region UI 事件
        private void BtnData_Click(object sender, RoutedEventArgs e)
        {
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
    }
}
