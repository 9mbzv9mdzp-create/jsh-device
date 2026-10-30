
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
using System.ComponentModel;
using static System.Windows.Forms.VisualStyles.VisualStyleElement.Tab;
using JSH.Device.ViewModel;

namespace JSH.Device.View.InternalView
{
    public class DeviceData : ViewModelBase
    {
        //todo:构建显示数据
        private DataTable dt;
        private DataTable dt2;
        private DataTable dt3;
        private DataTable dt4;
        private DataTable dt5;
        public int DeviceId;
        /// <summary>
        /// 生产数据
        /// </summary>
        public DataTable Dt { get => dt; set => SetProperty(ref dt, value); }
        /// <summary>
        /// 校准数据
        /// </summary>
        public DataTable Dt2 { get => dt2; set => SetProperty(ref dt2, value); }
        /// <summary>
        /// 历史报警
        /// </summary>
        public DataTable Dt3 { get => dt3; set => SetProperty(ref dt3, value); }
        /// <summary>
        /// 清零数据
        /// </summary>
        public DataTable Dt4 { get => dt4; set => SetProperty(ref dt4, value); }
        /// <summary>
        /// MSA数据
        /// </summary>
        public DataTable Dt5 { get => dt5; set => SetProperty(ref dt5, value); }

        public Func<string, string, string, string, DataTable> DtFunc;
        public Func<string, string, DataTable> DtFunc2;
        public Func<int, string, string, string, DataTable> DtFunc3;
        public Func<string, string, DataTable> DtFunc4;
        public Func<string, string, DataTable> DtFunc5;

    }
    /// <summary>
    /// DeviceDataView.xaml 的交互逻辑
    /// </summary>
    public partial class DeviceDataView : VMControl, IAutoInjectTransient
    {
        private DeviceData data;
        private int isallselect = 0;
        private int isallAlarmselect = 0;
        public DeviceData Data { get => data; private set => SetProperty(ref data, value); }
        public DeviceDataView() : base()
        {
            InitializeComponent();
            Loaded += (s, e) =>
            {
                if (!(Tag is DeviceData data))
                {
                    ShowError("加载失败,传入的DataContext不是 `DeviceData`");
                    return;
                }
                Data = data;
                TabItemDisplay();
                isallselect = 0;
                isallAlarmselect = 0;

                SetDPSet(StartTestTimeDP);
                SetDPSet(EndTestTimeDP);
            };
        }

        private void SetDPSet(MahApps.Metro.Controls.DateTimePicker dtp)
        {
            dtp.Resources.MergedDictionaries.Add(Tools.PropertyGird.ClassPropertyGirdFactory._mahAppsResources[0]);
            dtp.Resources.MergedDictionaries.Add(Tools.PropertyGird.ClassPropertyGirdFactory._mahAppsResources[1]);
            dtp.Resources.MergedDictionaries.Add(Tools.PropertyGird.ClassPropertyGirdFactory._mahAppsResources[2]);

            dtp.IsClockVisible = false;
            dtp.SelectedDateFormat = DatePickerFormat.Long;
            dtp.PickerVisibility = MahApps.Metro.Controls.TimePartVisibility.All;
            dtp.HandVisibility = MahApps.Metro.Controls.TimePartVisibility.All;
            dtp.SelectedTimeFormat = MahApps.Metro.Controls.TimePickerFormat.Long;
            dtp.Culture = new System.Globalization.CultureInfo("zh-CN");
            dtp.DisplayDate = DateTime.Now;
        }
        #region UI事件 
        #region TestData
        private void SearchTestData(object sender, RoutedEventArgs e)
        {
            if (Data.DtFunc == null)
            {
                return;
            }
            var startTime = StartTestTimeDP.SelectedDateTime?.ToString("yyyy-MM-dd HH:mm:ss");
            var endTime = EndTestTimeDP.SelectedDateTime?.ToString("yyyy-MM-dd HH:mm:ss");
            Data.Dt = Data.DtFunc(TrayCodeTb.Text, BattCodeTb.Text, startTime, endTime);
             
        }
        private void ReUpLoadTestData(object sender, RoutedEventArgs e)
        {
            if (Data.Dt == null)
            {
                GlobalPara.ShowSnackbar("提示", "请先查询数据", false);
                return;
            }
            if (Data.Dt.Select("IsSelected = 1").Count() > 36)
            {
                GlobalPara.ShowSnackbar("提示", "一次最多上传36条数据", false);
            }
            else if (Data.Dt.Select("IsSelected = 1").Count() == 0)
            {
                GlobalPara.ShowSnackbar("提示", "勾选复选框上传数据", false);
            }
            else
            {
                ReUpLoad(Data.Dt.Select("IsSelected=1").ToList());
            }
        }

        private void CheckBox_Checked(object sender, RoutedEventArgs e)
        {
            var s = sender as CheckBox;
            DataRowView dr = s.DataContext as DataRowView;
            foreach (DataRow item in data.Dt.Rows)
            {
                if (item.ItemArray[0].ToString() == dr.Row.ItemArray[0].ToString())
                {
                    item["IsSelected"] = 1;
                }
            }
        }

        private void CheckBox_Unchecked(object sender, RoutedEventArgs e)
        {
            var s = sender as CheckBox;
            DataRowView dr = s.DataContext as DataRowView;
            foreach (DataRow item in data.Dt.Rows)
            {
                if (item.ItemArray[0].ToString() == dr.Row.ItemArray[0].ToString())
                {
                    item["IsSelected"] = 0;
                }
            }
        }
        private void ExportTestDataClick(object sender, RoutedEventArgs e)
        {
            if (Data.Dt == null)
            {
                GlobalPara.ShowSnackbar("提示", "请先查询数据", false);
                return;
            }
            if (Data.Dt.Select("IsSelected = 1").Count() == 0)
            {
                GlobalPara.ShowSnackbar("提示", "勾选复选框导出数据", false);
            }
            else
            {
                ExportToExcel(Data.Dt, Data.Dt.Select("IsSelected = 1").ToList());
            }
        }
        private void AllSelect_Click(object sender, RoutedEventArgs e)
        {
            foreach (DataRow item in Data.Dt.Rows)
            {
                if (isallselect == 0)
                {
                    item["IsSelected"] = 1;
                }
                else
                {
                    item["IsSelected"] = 0;
                }
            }
            if (isallselect == 1)
                isallselect = 0;
            else
                isallselect = 1;
        }

        #endregion

        #region MasterData
        private void SearchMasterData(object sender, RoutedEventArgs e)
        {
            Data.Dt2 = Data.DtFunc2(StartMasterTimeDP.Text, EndMasterTimeDP.Text);
        }
        private void MasterCheckBox_Checked(object sender, RoutedEventArgs e)
        {
            var s = sender as CheckBox;
            DataRowView dr = s.DataContext as DataRowView;
            foreach (DataRow item in data.Dt2.Rows)
            {
                if (item.ItemArray[0].ToString() == dr.Row.ItemArray[0].ToString())
                {
                    item["IsSelected"] = 1;
                }
            }
        }
        private void MasterCheckBox_Unchecked(object sender, RoutedEventArgs e)
        {
            var s = sender as CheckBox;
            DataRowView dr = s.DataContext as DataRowView;
            foreach (DataRow item in data.Dt2.Rows)
            {
                if (item.ItemArray[0].ToString() == dr.Row.ItemArray[0].ToString())
                {
                    item["IsSelected"] = 0;
                }
            }
        }
        private void ExportMasterDataClick(object sender, RoutedEventArgs e)
        {
            if (Data.Dt2 == null)
            {
                GlobalPara.ShowSnackbar("提示", "请先查询数据", false);
                return;
            }
            if (Data.Dt2.Select("IsSelected = 1").Count() == 0)
            {
                GlobalPara.ShowSnackbar("提示", "勾选复选框导出数据", false);
            }
            else
            {
                ExportToExcel(Data.Dt2, Data.Dt2.Select("IsSelected = 1").ToList());
            }
        }

        #endregion

        #region AlarmData
        private void SearchAlarmData(object sender, RoutedEventArgs e)
        {
            
            Data.Dt3 = Data.DtFunc3(Data.DeviceId, AlarmTb.Text, StartAlarmTimeDP.Text, EndAlarmTimeDP.Text);
        }
        private void AlarmCheckBox_Checked(object sender, RoutedEventArgs e)
        {
            var s = sender as CheckBox;
            DataRowView dr = s.DataContext as DataRowView;
            foreach (DataRow item in data.Dt3.Rows)
            {
                if (item.ItemArray[0].ToString() == dr.Row.ItemArray[0].ToString())
                {
                    item["IsSelected"] = 1;
                }
            }
        }
        private void AlarmCheckBox_Unchecked(object sender, RoutedEventArgs e)
        {
            var s = sender as CheckBox;
            DataRowView dr = s.DataContext as DataRowView;
            foreach (DataRow item in data.Dt3.Rows)
            {
                if (item.ItemArray[0].ToString() == dr.Row.ItemArray[0].ToString())
                {
                    item["IsSelected"] = 0;
                }
            }
        }
        private void ExportAlarmDataClick(object sender, RoutedEventArgs e)
        {
            if (Data.Dt3 == null)
            {
                GlobalPara.ShowSnackbar("提示", "请先查询数据", false);
                return;
            }
            if (Data.Dt3.Select("IsSelected = 1").Count() == 0)
            {
                GlobalPara.ShowSnackbar("提示", "勾选复选框导出数据", false);
            }
            else
            {
                ExportToExcel(Data.Dt3, Data.Dt3.Select("IsSelected = 1").ToList());
            }
        }
        private void AllAlarmSelect_Click(object sender, RoutedEventArgs e)
        {
            foreach (DataRow item in Data.Dt.Rows)
            {
                if (isallAlarmselect == 0)
                {
                    item["IsSelected"] = 1;
                }
                else
                {
                    item["IsSelected"] = 0;
                }
            }
            if (isallAlarmselect == 1)
                isallAlarmselect = 0;
            else
                isallAlarmselect = 1;
        }

        #endregion

        #region ClearData
        private void SearchClearData(object sender, RoutedEventArgs e)
        {
             
            Data.Dt4 = data.DtFunc4(StartClearTimeDP.Text, EndClearTimeDP.Text);
        }
        private void ClearCheckBox_Checked(object sender, RoutedEventArgs e)
        {
            var s = sender as CheckBox;
            DataRowView dr = s.DataContext as DataRowView;
            foreach (DataRow item in data.Dt4.Rows)
            {
                if (item.ItemArray[0].ToString() == dr.Row.ItemArray[0].ToString())
                {
                    item["IsSelected"] = 1;
                }
            }
        }
        private void ClearCheckBox_Unchecked(object sender, RoutedEventArgs e)
        {
            var s = sender as CheckBox;
            DataRowView dr = s.DataContext as DataRowView;
            foreach (DataRow item in data.Dt4.Rows)
            {
                if (item.ItemArray[0].ToString() == dr.Row.ItemArray[0].ToString())
                {
                    item["IsSelected"] = 0;
                }
            }
        }
        private void ExportClearDataClick(object sender, RoutedEventArgs e)
        {
            if (Data.Dt4 == null)
            {
                GlobalPara.ShowSnackbar("提示", "请先查询数据", false);
                return;
            }
            if (Data.Dt4.Select("IsSelected = 1").Count() == 0)
            {
                GlobalPara.ShowSnackbar("提示", "勾选复选框导出数据", false);
            }
            else
            {
                ExportToExcel(Data.Dt4, Data.Dt4.Select("IsSelected = 1").ToList());
            }
        }

        #endregion

        #region MSAData
        private void AllMSASelect_Click(object sender, RoutedEventArgs e)
        {
            foreach (DataRow item in Data.Dt5.Rows)
            {
                if (isallselect == 0)
                {
                    item["IsSelected"] = 1;
                }
                else
                {
                    item["IsSelected"] = 0;
                }
            }
            if (isallselect == 1)
                isallselect = 0;
            else
                isallselect = 1;
        }
        private void SearchMSAData(object sender, RoutedEventArgs e)
        {
             
            Data.Dt5 = Data.DtFunc5(StartClearTimeDP.Text, EndClearTimeDP.Text); ;
        }
        private void ReUpLoadMSA(object sender, RoutedEventArgs e)
        {
            if (Data.Dt5 == null)
            {
                GlobalPara.ShowSnackbar("提示", "请先查询数据", false);
                return;
            }
            if (Data.Dt5.Select("IsSelected = 1").Count() > 36)
            {
                GlobalPara.ShowSnackbar("提示", "一次最多上传36条数据", false);
            }
            else if (Data.Dt5.Select("IsSelected = 1").Count() == 0)
            {
                GlobalPara.ShowSnackbar("提示", "勾选复选框上传数据", false);
            }
            else
            {
                ReUpLoadMSA(Data.Dt5.Select("IsSelected=1").ToList());
            }
        }
        private void MSACheckBox_Checked(object sender, RoutedEventArgs e)
        {
            var s = sender as CheckBox;
            DataRowView dr = s.DataContext as DataRowView;
            foreach (DataRow item in data.Dt5.Rows)
            {
                if (item.ItemArray[0].ToString() == dr.Row.ItemArray[0].ToString())
                {
                    item["IsSelected"] = 1;
                }
            }
        }
        private void MSACheckBox_Unchecked(object sender, RoutedEventArgs e)
        {
            var s = sender as CheckBox;
            DataRowView dr = s.DataContext as DataRowView;
            foreach (DataRow item in data.Dt5.Rows)
            {
                if (item.ItemArray[0].ToString() == dr.Row.ItemArray[0].ToString())
                {
                    item["IsSelected"] = 0;
                }
            }
        }
        private void ExportMSADataClick(object sender, RoutedEventArgs e)
        {
            if (Data.Dt5 == null)
            {
                GlobalPara.ShowSnackbar("提示", "请先查询数据", false);
                return;
            }
            if (Data.Dt5.Select("IsSelected = 1").Count() == 0)
            {
                GlobalPara.ShowSnackbar("提示", "勾选复选框导出数据", false);
            }
            else
            {
                ExportToExcel(Data.Dt5, Data.Dt5.Select("IsSelected = 1").ToList());
            }
        }
        #endregion
        #endregion
        #region 私有方法
        private void DataGrid_AutoGeneratingColumn(object sender, DataGridAutoGeneratingColumnEventArgs e)
        {
            if (e.PropertyName == "IsSelected" || e.PropertyName == "ID")
            {
                e.Cancel = true; // 取消生成该列
            }
        }
        void ExportToExcel(DataTable dataTable, List<DataRow> rows)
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
                foreach (DataColumn column in dataTable.Columns)
                {
                    if (column.ColumnName != "IsSelected")
                        dt.Columns.Add(column.ColumnName);
                }
                foreach (var item in rows)
                {
                    DataRow row = dt.NewRow();
                    foreach (DataColumn column in dataTable.Columns)
                    {
                        if (column.ColumnName != "IsSelected")
                            row[column.ColumnName] = item[column.ColumnName];
                    }
                    dt.Rows.Add(row);
                }
                using (var workbook = new XLWorkbook())
                {
                    var worksheet = workbook.Worksheets.Add("Data");
                    worksheet.Cell(1, 1).InsertTable(dt);
                    workbook.SaveAs(filePath);
                }
                GlobalPara.ShowSnackbar("提示", "导出成功", false);
            }
        }
        void TabItemDisplay()
        {
            var s = Data.Dt5 == null ? tabItem5.Visibility = Visibility.Collapsed : tabItem5.Visibility = Visibility.Visible;
            s = Data.Dt4 == null ? tabItem4.Visibility = Visibility.Collapsed : tabItem4.Visibility = Visibility.Visible;
            s = Data.Dt3 == null ? tabItem3.Visibility = Visibility.Collapsed : tabItem3.Visibility = Visibility.Visible;
            s = Data.Dt2 == null ? tabItem2.Visibility = Visibility.Collapsed : tabItem2.Visibility = Visibility.Visible;
            s = Data.Dt == null ? tabItem1.Visibility = Visibility.Collapsed : tabItem1.Visibility = Visibility.Visible;
            if (Data.Dt2 == null) Reload.Visibility = Visibility.Collapsed;
        }
        void ReUpLoad(List<DataRow> dataRows)
        {
             
            //try
            //{
            //    var mesReuslt = "";
            //    if (Data.DeviceId == 1)
            //    {

            //    }
            //    else
            //    {

            //    }
            //    GlobalPara.ShowSnackbar("提示", "上传MES结果：" + mesReuslt, false);
            //    ShowError("上传MES结果：" + mesReuslt);
            //}
            //catch (Exception ex)
            //{
            //    GlobalPara.ShowSnackbar("提示", "上传MES失败：" + ex.Message, false);
            //    ShowError("上传MES失败：" + ex.Message);
            //}
        }
        void ReUpLoadMSA(List<DataRow> dataRows)
        {
            
        }
        #endregion

    }
}
