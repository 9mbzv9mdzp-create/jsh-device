using System;
using System.Collections.Generic;
using System.Collections.ObjectModel;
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
using System.Windows.Shapes;

namespace JSH.Device.InfoWindow
{
    /// <summary>
    /// PLCAlarmInfoWindow.xaml 的交互逻辑
    /// </summary>
    public partial class PLCAlarmInfoWindow  
    {
        public PLCAlarmInfoWindow()
        {
            InitializeComponent();
          
            DataContext = this;
        }

        public ObservableCollection<string> AlarmsInfo { get; set; } = new ObservableCollection<string>()
        {
            "12321321",
            "12321321",
            "12321321",
            "12321321",
            "12321321",
            "12321321",
            "12321321",
            "12321321",
            "12321321",
            "12321321",
        };
    }
}
