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

namespace JSH.Device.View
{
    /// <summary>
    /// StackRobotView.xaml 的交互逻辑
    /// </summary>
    public partial class StackRobotView : DeviceControl
    {
        public StackRobotView():base()  
        {
            InitializeComponent();
            Loaded += (s, e) =>
            {
                var trays = GridMain.FindVisualChildren<Tray>();
                foreach (var tray in trays)
                {
                    tray.ResetCell();
                }
                LoadedChart();
                DataContext = this;
                BtnStop.Click += BtnStop_Click;
                BtnPlay.Click += BtnStart_Click;
                BtnLog.Click += BtnLog_Click;
                BtnData.Click += BtnData_Click;
                ShowMsg("机器人请求上爪，回复机器人上爪[401]");
                ShowMsg("机器人回复下爪，回复机器人上爪[101]");
                ShowMsg("机器人请求上爪，回复机器人上爪[501]");
                ShowMsg("机器人请求下爪，回复机器人上爪[301]");


                ShowError($"电芯NG,条码[{Guid.NewGuid().ToString().Take(24).ToList()}]校验失败!");
            };

            PreviewMouseDown += (s, e) =>
            {
                if (GlobalPara.TimeoutAutoNav())
                {
                    e.Handled = true;
                }
            };
        }
         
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

        public override string ConfigPath => throw new NotImplementedException();
        #endregion

        #region UI事件 
        private void BtnLog_Click(object sender, RoutedEventArgs e)
        {
            GlobalPara.NavigateViewPara("14", new View.InternalView.LogsConfigData()
            {
                FilePath = "d:/data/device",
            });
        }
        private void BtnData_Click(object sender, RoutedEventArgs e)
        {
            GlobalPara.NavigateViewPara("11", new View.InternalView.DeviceData
            {
                Dt = GlobalPara.BaseDA.GetDTstackingH("", "", "", ""),
               
            });
        }

        #endregion
    }
}
