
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
using System.Data;
using ClosedXML.Excel;
using Microsoft.Win32;
using SqlSugar;
using JSH.Device.Configs.OCVConfig;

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
        #region TestData
        private void SearchTestData(object sender, RoutedEventArgs e)
        {
            var s = GlobalPara.BaseDA.GetOcvTestH(BattCodeTb.Text, int.Parse(BattTypeCob.SelectionBoxItem.ToString()), StartTestTimeDP.Text, EndTestTimeDP.Text);
            TestDataListDataGrid.ItemsSource = s;
        }
        private void ReUpLoadTestData(object sender, RoutedEventArgs e)
        {
            if (TestDataListDataGrid.ItemsSource == null)
            {
                GlobalPara.ShowSnackbar("提示", "请先查询数据");
                return;
            }
            List<bc_wcs_ocv_test_h> s = TestDataListDataGrid.ItemsSource as List<bc_wcs_ocv_test_h>;
            if (s.Where(x => x.IsSelected == true).Count() > 20)
            {
                GlobalPara.ShowSnackbar("提示", "最多只能选择20条数据");
            }
            else if (s.Where(x => x.IsSelected == true).Count() == 0)
            {
                GlobalPara.ShowSnackbar("提示", "勾选复选框上传数据");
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
                try
                {
                 
                    var mesReuslt = HandleOVCView.mes.UploadOCVMES(new UploadOCVData()
                    {
                        Datas = datas,
                        Para = JsonHelper.ReadJson<HandleOCVConfig>(HandleOVCView. HandleConfigPath).MessPara,
                    });
                    GlobalPara.ShowSnackbar("提示", "上传MES结果：" + mesReuslt);
                    ShowError("上传MES结果：" + mesReuslt);
                }
                catch (Exception ex)
                {
                    GlobalPara.ShowSnackbar("提示", "上传MES失败：" + ex.Message);
                    ShowError("上传MES失败：" + ex.Message);
                }
            }
        }
         
        private void CheckBox_Checked(object sender, RoutedEventArgs e)
        {
            var s = sender as CheckBox;
            List<bc_wcs_ocv_test_h> bcOcvh = TestDataListDataGrid.ItemsSource as List<bc_wcs_ocv_test_h>;
            bcOcvh.Where(x => x.ID == ((bc_wcs_ocv_test_h)s.DataContext).ID).First().IsSelected = true;
        }
        private void CheckBox_Unchecked(object sender, RoutedEventArgs e)
        {
            var s = sender as CheckBox;
            List<bc_wcs_ocv_test_h> bcOcvh = TestDataListDataGrid.ItemsSource as List<bc_wcs_ocv_test_h>;
            var result = bcOcvh.Where(x => x.ID == ((bc_wcs_ocv_test_h)s.DataContext).ID).First().IsSelected;
            if (result)
                bcOcvh.Where(x => x.ID == ((bc_wcs_ocv_test_h)s.DataContext).ID).First().IsSelected = false;
        }
        private void ExportTestDataClick(object sender, RoutedEventArgs e)
        {
            if (TestDataListDataGrid.ItemsSource == null)
            {
                GlobalPara.ShowSnackbar("提示", "请先查询数据");
                return;
            }
            List<bc_wcs_ocv_test_h> s = TestDataListDataGrid.ItemsSource as List<bc_wcs_ocv_test_h>;
            if (s.Where(x => x.IsSelected == true).Count() == 0)
            {
                GlobalPara.ShowSnackbar("提示", "勾选复选框导出数据");
            }
            else
            {
                DataGrid dataGrid = new DataGrid();
                dataGrid.ItemsSource = s.Where(x => x.IsSelected == true).ToList();
                 ExportToExcel(dataGrid,TestDataListDataGrid);
            }
        }

        #endregion

        #region MasterData
        private void SearchMasterData(object sender, RoutedEventArgs e)
        {
            var s = GlobalPara.BaseDA.GetOcvMasterH(StartMasterTimeDP.Text, EndMasterTimeDP.Text);
            MasterDataListDataGrid.ItemsSource = s;
        }
        private void MasterCheckBox_Checked(object sender, RoutedEventArgs e)
        {
            var s = sender as CheckBox;
            List<ex_wcs_ocv_master_h> bcOcvh = MasterDataListDataGrid.ItemsSource as List<ex_wcs_ocv_master_h>;
            bcOcvh.Where(x => x.ID == ((ex_wcs_ocv_master_h)s.DataContext).ID).First().IsSelected = true;
        }
        private void MasterCheckBox_Unchecked(object sender, RoutedEventArgs e)
        {
            var s = sender as CheckBox;
            List<ex_wcs_ocv_master_h> bcOcvh = MasterDataListDataGrid.ItemsSource as List<ex_wcs_ocv_master_h>;
            var result = bcOcvh.Where(x => x.ID == ((ex_wcs_ocv_master_h)s.DataContext).ID).First().IsSelected;
            if (result)
                bcOcvh.Where(x => x.ID == ((ex_wcs_ocv_master_h)s.DataContext).ID).First().IsSelected = false;
        }
        private void ExportMasterDataClick(object sender, RoutedEventArgs e)
        {
            if (MasterDataListDataGrid.ItemsSource == null)
            {
                GlobalPara.ShowSnackbar("提示", "请先查询数据");
                return;
            }
            List<ex_wcs_ocv_master_h> s = MasterDataListDataGrid.ItemsSource as List<ex_wcs_ocv_master_h>;
            if (s.Where(x => x.IsSelected == true).Count() == 0)
            {
                GlobalPara.ShowSnackbar("提示", "勾选复选框导出数据");
            }
            else
            {
                DataGrid dataGrid = new DataGrid();
                dataGrid.ItemsSource = s.Where(x => x.IsSelected == true).ToList();
                ExportToExcel(dataGrid,MasterDataListDataGrid);
            }
        }

        #endregion

        #region AlarmData
        private void SearchAlarmData(object sender, RoutedEventArgs e)
        {
            var s = GlobalPara.BaseDA.GetAlarmH(AlarmTb.Text, StartAlarmTimeDP.Text, EndAlarmTimeDP.Text);
            AlarmDataListDataGrid.ItemsSource = s;
        }
        private void AlarmCheckBox_Checked(object sender, RoutedEventArgs e)
        {
            var s = sender as CheckBox;
            List<ex_wcs_alarm_h> bcOcvh = AlarmDataListDataGrid.ItemsSource as List<ex_wcs_alarm_h>;
            bcOcvh.Where(x => x.ID == ((ex_wcs_alarm_h)s.DataContext).ID).First().IsSelected = true;
        }
        private void AlarmCheckBox_Unchecked(object sender, RoutedEventArgs e)
        {
            var s = sender as CheckBox;
            List<ex_wcs_alarm_h> bcOcvh = AlarmDataListDataGrid.ItemsSource as List<ex_wcs_alarm_h>;
            var result = bcOcvh.Where(x => x.ID == ((ex_wcs_alarm_h)s.DataContext).ID).First().IsSelected;
            if (result)
                bcOcvh.Where(x => x.ID == ((ex_wcs_alarm_h)s.DataContext).ID).First().IsSelected = false;
        }

        private void ExportAlarmDataClick(object sender, RoutedEventArgs e)
        {
            if (AlarmDataListDataGrid.ItemsSource == null)
            {
                GlobalPara.ShowSnackbar("提示", "请先查询数据");
                return;
            }
            List<ex_wcs_alarm_h> s = AlarmDataListDataGrid.ItemsSource as List<ex_wcs_alarm_h>;
            if (s.Where(x => x.IsSelected == true).Count() == 0)
            {
                GlobalPara.ShowSnackbar("提示", "勾选复选框导出数据");
            }
            else
            {
                DataGrid dataGrid = new DataGrid();
                dataGrid.ItemsSource = s.Where(x => x.IsSelected == true).ToList();
                ExportToExcel(dataGrid, AlarmDataListDataGrid);
            }
        }

        #endregion
        void ExportToExcel(DataGrid newdataGrid,DataGrid olddataGrid)
        {
            SaveFileDialog saveFileDialog = new SaveFileDialog
            {
                Filter = "Excel文件 (*.xlsx)|*.xlsx",
                Title = "保存Excel文件"
            }; 
            if (saveFileDialog.ShowDialog() == true)
            {
                string filePath = saveFileDialog.FileName;

                DataTable dt = new DataTable(); 
                foreach (DataGridColumn column in olddataGrid.Columns)
                {
                    if (column.Header.ToString() != "选择")
                        dt.Columns.Add(column.Header.ToString());
                } 
                foreach (var item in newdataGrid.Items)
                {  
                        DataRow row = dt.NewRow();
                        foreach (DataGridColumn column in olddataGrid.Columns)
                        {
                            if (column.GetCellContent(item) is TextBlock cellContent)
                            {
                                row[column.Header.ToString()] = cellContent.Text;
                            }
                        }
                        dt.Rows.Add(row);  
                } 
                using (var workbook = new XLWorkbook())
                {
                    var worksheet = workbook.Worksheets.Add("Data");
                    worksheet.Cell(1, 1).InsertTable(dt);
                    workbook.SaveAs(filePath);
                }
            }
        }
    }
}
