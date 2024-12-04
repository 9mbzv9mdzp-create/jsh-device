using DataBase.DAL;
using JSH.Device.Controls;
using LiveCharts;
using LiveCharts.Wpf;
using System;
using System.Collections.Generic;
using System.Collections.ObjectModel;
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
    /// OCVTestView.xaml 的交互逻辑
    /// </summary>
    public partial class OCVTestView : DeviceControl
    {
        public OCVTestView()
        {
            InitializeComponent();
            Name = "UC_OCVTestView";
            Loaded += (s, e) =>
            {
                datas.Clear();
                for (int i = 0; i < 24; i++)
                {
                    datas.Add(new OCVTestData()
                    {
                        ChannelNum = $"{i + 1}",
                        BatteryCode = Guid.NewGuid().ToString(),
                        Voltage = 3200.010f,
                        Resistance = 2.44f,
                        CellTemperature = "24",
                        Result = "1",
                        TestTime = DateTime.Now.ToString(),
                    });
                }
               
                DataContext = this;
                BtnStop.Click += BtnStop_Click;
                BtnPlay.Click += BtnStart_Click;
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
        public bool ShowShellVoltage { get; set; }
        public bool ShowVoltage { get; set; }
        public bool ShowCellTempture { get; set; } =true;

        /// <summary>
        /// 环境温度
        /// </summary>
        public float EnvTemperature { get; set; }

        private ObservableCollection<OCVTestData> datas = new ObservableCollection<OCVTestData>()
        {
             new OCVTestData()
                    {
                        ChannelNum = $"01",
                        BatteryCode = Guid.NewGuid().ToString(),
                        Voltage = 3200.010f,
                        Resistance = 2.44f,
                        CellTemperature = "24",
                        Result = "1",
                        TestTime = DateTime.Now.ToString(),
                    },    new OCVTestData()
                    {
                        ChannelNum = $"10",
                        BatteryCode = Guid.NewGuid().ToString(),
                        Voltage = 3200.010f,
                        Resistance = 2.44f,
                        CellTemperature = "24",
                        Result = "1",
                        TestTime = DateTime.Now.ToString(),
                    },  new OCVTestData()
                    {
                        ChannelNum = $"10",
                        BatteryCode = Guid.NewGuid().ToString(),
                        Voltage = 3200.010f,
                        Resistance = 2.44f,
                        CellTemperature = "24",
                        Result = "1",
                        TestTime = DateTime.Now.ToString(),
                    },  new OCVTestData()
                    {
                        ChannelNum = $"10",
                        BatteryCode = Guid.NewGuid().ToString(),
                        Voltage = 3200.010f,
                        Resistance = 2.44f,
                        CellTemperature = "24",
                        Result = "1",
                        TestTime = DateTime.Now.ToString(),
                    },  new OCVTestData()
                    {
                        ChannelNum = $"10",
                        BatteryCode = Guid.NewGuid().ToString(),
                        Voltage = 3200.010f,
                        Resistance = 2.44f,
                        CellTemperature = "24",
                        Result = "1",
                        TestTime = DateTime.Now.ToString(),
                    },  new OCVTestData()
                    {
                        ChannelNum = $"10",
                        BatteryCode = Guid.NewGuid().ToString(),
                        Voltage = 3200.010f,
                        Resistance = 2.44f,
                        CellTemperature = "24",
                        Result = "1",
                        TestTime = DateTime.Now.ToString(),
                    },  new OCVTestData()
                    {
                        ChannelNum = $"10",
                        BatteryCode = Guid.NewGuid().ToString(),
                        Voltage = 3200.010f,
                        Resistance = 2.44f,
                        CellTemperature = "24",
                        Result = "1",
                        TestTime = DateTime.Now.ToString(),
                    },  new OCVTestData()
                    {
                        ChannelNum = $"10",
                        BatteryCode = Guid.NewGuid().ToString(),
                        Voltage = 3200.010f,
                        Resistance = 2.44f,
                        CellTemperature = "24",
                        Result = "1",
                        TestTime = DateTime.Now.ToString(),
                    },  new OCVTestData()
                    {
                        ChannelNum = $"10",
                        BatteryCode = Guid.NewGuid().ToString(),
                        Voltage = 3200.010f,
                        Resistance = 2.44f,
                        CellTemperature = "24",
                        Result = "1",
                        TestTime = DateTime.Now.ToString(),
                    },  new OCVTestData()
                    {
                        ChannelNum = $"10",
                        BatteryCode = Guid.NewGuid().ToString(),
                        Voltage = 3200.010f,
                        Resistance = 2.44f,
                        CellTemperature = "24",
                        Result = "1",
                        TestTime = DateTime.Now.ToString(),
                    },
        };
        public ObservableCollection<OCVTestData> Datas
        {
            get => datas; set
            {
                datas = value;
                OnPropertyChanged();
            }
        }

        #region OCVData
        public class OCVTestData
        {

            public string ChannelNum { get; set; }//通道 
            public string BatteryCode { get; set; }//电芯条码  
            public float Voltage { get; set; }//电压 
            public float ShellVoltage { get; set; }//壳压
            public float Resistance { get; set; }//内阻    
            public float EnvTemperature { get; set; }//环境温度
            public string CellTemperature { get; set; } //电池温度 
            public string TestTime { get; set; }//时间 
            public string Result { get; set; }//结果
        }
        public class DCRTestData : OCVTestData
        {
            public float Impedance { get; set; } //阻抗 
        }

        public class MasterData
        {
            public string ChannelNum { get; set; }
            public string NormalValue { get; set; }
            public string ObservedValue { get; set; }
            public string ErrorSet { get; set; }
            public string ActualError { get; set; }
            public string TestResult { get; set; }
            public string TestTime { get; set; }
            public string OffSet { get; set; }
        }
        public class CleraData
        {
            public string ChannelNum { get; set; }
            public string Result { get; set; }
            public string TestTime { get; set; }
        }
        #endregion

        #region chart
        private void LoadedChart( )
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
    }
}
