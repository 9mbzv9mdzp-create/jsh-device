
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
using DataBase.Entity;
using ApiHandle.Models;
using Communication.Configs;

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
            var s = GlobalPara.BaseDA.GetOcvTestH(BattCodeTb.Text,int.Parse(BattTypeCob.SelectionBoxItem.ToString()), StartTestTimeDP.Text, EndTestTimeDP.Text);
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
        private void ReUpLoadTestData(object sender, RoutedEventArgs e)
        {
            List<bc_wcs_ocv_test_h> s = TestDataListDataGrid.ItemsSource as List<bc_wcs_ocv_test_h>;
            if (s.Select(x => x.IsSelected == true).Count() > 2)
            {
                ShowError("最多只能选择20条数据");
            }
            else
            {
                List<CollectData> datas = new List<CollectData>();
                foreach (var item in s)
                {
                    datas.Add(new CollectData()
                    {
                        CellCode = item.BatteryCode,
                        Data = new CellData()
                        {
                            CellTemperature = float.Parse(item.CellTemperature.ToString()),
                            Channel = int.Parse(item.ChannelNo.ToString()),
                            NegativePoleV = float.Parse(item.NegativePoleV.ToString()),
                            PositivePoleV = float.Parse(item.PositivePoleV.ToString()),
                            Resistance = float.Parse(item.Resistance.ToString()),
                            TestTime = item.TestTime.ToString(),
                            Voltage = float.Parse(item.Voltage.ToString()),
                        }
                    });
                } 
                HandleOVCView handleOVCView = new HandleOVCView();
                var mesReuslt = HandleOVCView.mes.UploadOCVMES(new UploadOCVData()
                {
                    Datas = datas,
                    Para = handleOVCView.Config.MessPara,
                });
                GlobalPara.ShowSnackbar("提示", "上传MES结果：" + mesReuslt);
            }
        }
        private void CheckBox_Checked(object sender, RoutedEventArgs e)
        {
            var s = sender as CheckBox;
            List<bc_wcs_ocv_test_h> ss = TestDataListDataGrid.ItemsSource as List<bc_wcs_ocv_test_h>;
            ss.Where(x => x.ID == ((bc_wcs_ocv_test_h)s.DataContext).ID).First().IsSelected = true;
        }
        private void CheckBox_Unchecked(object sender, RoutedEventArgs e)
        {
            var s = sender as CheckBox;
            List<bc_wcs_ocv_test_h> ss = TestDataListDataGrid.ItemsSource as List<bc_wcs_ocv_test_h>;
            ss.Where(x => x.ID == ((bc_wcs_ocv_test_h)s.DataContext).ID).First().IsSelected = false;
        }
    }
}
