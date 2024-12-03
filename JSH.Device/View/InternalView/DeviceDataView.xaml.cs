
using JSH.Device.Configs;
using JSH.Device.Controls;
using System;
using System.Collections.Generic;
using System.Collections.ObjectModel;
using System.Linq;
using System.Text;
using System.Threading;
using System.Threading.Tasks;
using System.Windows;
using System.Windows.Controls;
using System.Windows.Data;
using System.Windows.Documents;
using System.Windows.Input;
using System.Windows.Markup;
using System.Windows.Media;
using System.Windows.Media.Imaging;
using System.Windows.Navigation;
using System.Windows.Shapes;
using static JSH.Device.View.InternalView.PLCHandleVIew;
using Utility;

namespace JSH.Device.View.InternalView
{
    public class DeviceData
    {
        //todo:构建显示数据
    }
    /// <summary>
    /// DeviceDataView.xaml 的交互逻辑
    /// </summary>
    public partial class DeviceDataView : VMControl,IAutoInjectTransient
    {
        private DeviceData data;

        public DeviceData Data { get => data; private set => SetProperty(ref data,value); }
        public DeviceDataView():base()
        {
            InitializeComponent();
            Loaded += (s, e) =>
            {
                if (!(Tag is DeviceData data))
                {
                    ShowError("加载失败,传入的DataContext不是 `DeviceData`");
                    return;
                }
                //if (data.Config == null)
                //{
                //    ShowError("加载失败,传入空的配置对象");
                //    return;
                //}
                Data = data;
                
            }; 
        }
        private void SearchTestData(object sender, RoutedEventArgs e)
        {
           var s= GlobalPara.BaseDA.GetOcvTestH(BattCodeTb.Text,int.Parse(BattTypeCob.SelectionBoxItem.ToString()), StartTestTimeDP.Text, EndTestTimeDP.Text);
            TestDataListDataGrid.ItemsSource = s;
        }
        private void SearchMasterData(object sender, RoutedEventArgs e)
        {
            var s = GlobalPara.BaseDA.GetOcvMasterH(StartMasterTimeDP.Text, EndMasterTimeDP.Text);
            MasterDataListDataGrid.ItemsSource = s;
        }
        private void SearchAlarmData(object sender, RoutedEventArgs e)
        {
            var s = GlobalPara.BaseDA.GetAlarmH(AlarmTb.Text, StartAlarmTimeDP.Text, EndAlarmTimeDP.Text);
            AlarmDataListDataGrid.ItemsSource = s;
        }
    }
}
