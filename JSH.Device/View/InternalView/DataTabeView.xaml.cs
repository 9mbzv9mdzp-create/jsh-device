using ClosedXML.Excel;
using JSH.Device.Controls;
using Microsoft.Win32;
using System;
using System.Collections;
using System.Collections.Generic;
using System.Collections.ObjectModel;
using System.ComponentModel;
using System.IO;
using System.Linq;
using System.Reflection;
using System.Text;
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

namespace JSH.Device.View.InternalView
{
    /// <summary>
    /// DataTabeView.xaml 的交互逻辑
    /// </summary>
    public partial class DataTabeView :IAutoInjectTransient
    {
        private Type targetType;
        private object dataGridItemSource;
        public object SelectedItem { get; set; }
        public object DataGridItemSource
        {
            get => dataGridItemSource; set
            {
                dataGridItemSource = value;

                OnPropertyChanged();
            }
        }
        public DataTabeView()
        {
            InitializeComponent(); 
        } 
        public DataTabeView(Type data) : base()
        {
            InitializeComponent();
            targetType = data;
            Loaded += DataTabeView_Loaded;
            Unloaded += DataTabeView_Unloaded;
            DG.AutoGeneratingColumn += DG_AutoGeneratingColumn;
        }

        private void DG_AutoGeneratingColumn(object sender, DataGridAutoGeneratingColumnEventArgs e)
        {
            var prop = e.PropertyDescriptor as PropertyDescriptor;
            var displayNameAttr = prop.Attributes
                .OfType<DisplayNameAttribute>()
                .FirstOrDefault();

            if (displayNameAttr != null)
            {
                e.Column.Header = displayNameAttr.DisplayName;
            }
            else
            {
                e.Column.Header = prop.Name;
            }
        }

        private void DataTabeView_Unloaded(object sender, RoutedEventArgs e)
        {
            Application.Current.MainWindow.Show();
        }

        private void DataTabeView_Loaded(object sender, RoutedEventArgs e)
        {
            Application.Current.MainWindow.Hide(); 
            LoadData();
        }

        private void LoadData()
        {
            DataGridItemSource = Activator.CreateInstance(typeof(ObservableCollection<>).MakeGenericType(new Type[] { targetType }), GlobalPara.BaseDA.GetListByType(targetType));
        }

        private void Refresh_Click(object sender, RoutedEventArgs e)
        {
            LoadData();
        }

        private void Save_Click(object sender, RoutedEventArgs e)
        {
            
            if (DG.ItemsSource is IList entities)
            { 
                var count = GlobalPara.BaseDA.DeletaAndInster(targetType, entities);
                LoadData();
                object[] objects = new object[entities.Count];
                for (int i = 0; i < entities.Count; i++)
                {
                    objects[i] = entities[i].ToString();
                } 
                GlobalPara.ShowSnackbar("提示", $"保存成功{count}，\r\n Data:${string.Join(",", objects)}", true);
                MessageBox.Show($"保存成功{count}");
            }
        }

        private void Import_Click(object sender, RoutedEventArgs e)
        {
            OpenFileDialog openFileDialog = new OpenFileDialog
            {
                Filter = "Excel文件 (*.xlsx)|*.xlsx",
                Title = "选择Excel文件",
                FileName = $"{targetType.Name}_{DateTime.Now:yyyy-MM-dd}"
            };

            if (openFileDialog.ShowDialog() == true)
            {
                string filePath = openFileDialog.FileName;

                var list = ImportFromExcel(targetType, filePath);
                if (list.Count == 0)
                    return;
                DataGridItemSource = Activator.CreateInstance(typeof(ObservableCollection<>).MakeGenericType(new Type[] { targetType }), list); 
                MessageBox.Show("导入成功","提示");
            }
         
        }

        private void Export_Click(object sender, RoutedEventArgs e)
        {
            SaveFileDialog saveFileDialog = new SaveFileDialog
            {
                Filter = "Excel文件 (*.xlsx)|*.xlsx",
                Title = "保存Excel文件",
                FileName = $"{targetType.Name}_{DateTime.Now:yyyy-MM-dd}"
            };
            if (saveFileDialog.ShowDialog() == true)
            {
                string filePath = saveFileDialog.FileName;
                if (!(DG.ItemsSource is IEnumerable items)) return;
                try
                {
                     
                    using (var workbook = new XLWorkbook())
                    {
                        var worksheet = workbook.Worksheets.Add(targetType.Name);
                        var enumerator = items.GetEnumerator();
                        if (!enumerator.MoveNext()) return;
                        var type = enumerator.Current.GetType();
                        var props = type.GetProperties();

                        // 写表头
                        for (int c = 0; c < props.Length; c++)
                            worksheet.Cell(1, c + 1).Value = props[c].Name;

                        // 写数据
                        int row = 2;
                        foreach (var item in items)
                        {
                            for (int c = 0; c < props.Length; c++)
                                worksheet.Cell(row, c + 1).Value = props[c].GetValue(item)?.ToString();
                            row++;
                        }

                        worksheet.Columns().AdjustToContents();
                        workbook.SaveAs(filePath);
                    }
                }
                catch (IOException ex)
                {
                    MessageBox.Show($"文件正在被访问，请关闭Excel,或者重命名再尝试导出,\r\n{ex.Message}");
                    return;
                }
                catch (Exception ex)
                {
                    MessageBox.Show($"未知异常:{ex.Message}");
                    return;
                }
                MessageBox.Show("导出成功","提示" );
            }
        }

        private IList ImportFromExcel(Type type, string filePath)
        {
            var listType = typeof(List<>).MakeGenericType(type);
            var list = (IList)Activator.CreateInstance(listType); 
            var props = type.GetProperties(); 
            try
            {
                using (var workbook = new XLWorkbook(filePath))
                {
                    var ws = workbook.Worksheet(1);
                    var header = ws.Row(1).Cells().Select(c => c.GetString()).ToList();

                    // 属性映射
                    var map = new Dictionary<int, PropertyInfo>();
                    for (int i = 0; i < header.Count; i++)
                    {
                        var prop = props.FirstOrDefault(p =>
                            p.Name.Equals(header[i], StringComparison.OrdinalIgnoreCase));
                        if (prop != null) map[i + 1] = prop;
                    }

                    // 数据行
                    foreach (var row in ws.RowsUsed().Skip(1))
                    {
                        var obj = Activator.CreateInstance(type);
                        foreach (var kv in map)
                        {
                            var cellValue = row.Cell(kv.Key).GetString();
                            if (!string.IsNullOrWhiteSpace(cellValue))
                            { 
                                object value = Convert.ChangeType(cellValue, Nullable.GetUnderlyingType(kv.Value.PropertyType)?? kv.Value.PropertyType);
                                kv.Value.SetValue(obj, value);
                            }
                        }
                        list.Add(obj);
                    }
                }
            }
            catch (IOException ex)
            {
                MessageBox.Show($"文件正在被访问，请关闭Excel,再尝试导入,\r\n{ex.Message}");
                return list;
            }
            catch (Exception ex)
            {
                MessageBox.Show($"未知异常:{ex.Message}");
                return list;
            }
            return list;
        }

 

        private void Delete_Click(object sender, RoutedEventArgs e)
        {
            if (SelectedItem == null) return;
            if (DataGridItemSource is IList list)
            {
                list.Remove(SelectedItem);
            }
        }
    }
}
