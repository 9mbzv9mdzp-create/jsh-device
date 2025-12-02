using DataBase.Entity; 
using System;
using System.Collections.Generic;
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
using System.Windows.Navigation;
using System.Windows.Shapes;

namespace JSH.Device.Controls
{
    /// <summary>
    /// Tray.xaml 的交互逻辑
    /// </summary>
    public partial class Tray : UserControl
    {
        public Tray()
        {
            InitializeComponent();
        }
        #region xaml属性


        public static readonly DependencyProperty MaxRowProperty =
        DependencyProperty.Register(
        "MaxRow",
        typeof(int),
        typeof(Tray),
        new PropertyMetadata(0, OnMaxRowChanged));

        public static readonly DependencyProperty CellCountProperty =
        DependencyProperty.Register(
        "CellCount",
        typeof(int),
        typeof(Tray),
        new PropertyMetadata(0, OnCellCountChanged));

        public static readonly DependencyProperty TrayTitleProperty =
        DependencyProperty.Register(
        "TrayTitle",
        typeof(string),
        typeof(Tray),
        new PropertyMetadata("托盘", OnTrayTitleChanged));

        public static readonly DependencyProperty TitleFontSizeProperty =
        DependencyProperty.Register(
        "TitleFontSize",
        typeof(double),
        typeof(Tray),
        new PropertyMetadata(18d, OnTitleFontSizeChanged));

        public static readonly DependencyProperty IsTrayProperty =
        DependencyProperty.Register(
        "IsTray",
        typeof(bool),
        typeof(Tray),
        new PropertyMetadata(true, OnIsTrayChanged));

        public static readonly DependencyProperty IsClearProperty =
        DependencyProperty.Register(
        "IsClear",
        typeof(bool),
        typeof(Tray),
        new PropertyMetadata(true, OnIsClearChanged));

        public static readonly DependencyProperty ClearItemCountProperty =
        DependencyProperty.Register(
        "ClearItemCount",
        typeof(int),
        typeof(Tray),
        new PropertyMetadata(0, OnClearItemCountChanged));


        public int MaxRow
        {
            get { return (int)GetValue(MaxRowProperty); }
            set { SetValue(MaxRowProperty, value); }
        }
        public int CellCount
        {
            get { return (int)GetValue(CellCountProperty); }
            set { SetValue(CellCountProperty, value); }
        }
        public string TrayTitle
        {
            get { return (string)GetValue(TrayTitleProperty); }
            set { SetValue(TrayTitleProperty, value); }
        }
        public double TitleFontSize
        {
            get { return (double)GetValue(TitleFontSizeProperty); }
            set { SetValue(TitleFontSizeProperty, value); }
        }
        public bool IsTray
        {
            get { return (bool)GetValue(IsTrayProperty); }
            set { SetValue(IsTrayProperty, value); }
        }
        public bool IsClear
        {
            get { return (bool)GetValue(IsClearProperty); }
            set { SetValue(IsClearProperty, value); }
        }
        public int ClearItemCount
        {
            get { return (int)GetValue(ClearItemCountProperty); }
            set { SetValue(ClearItemCountProperty, value); }
        }

        private static void OnClearItemCountChanged(DependencyObject d, DependencyPropertyChangedEventArgs e)
        {
            ((Tray)d).UpdateComBox();
        }

        private static void OnIsClearChanged(DependencyObject d, DependencyPropertyChangedEventArgs e)
        {
            ((Tray)d).BorderClear.Visibility = (bool)e.NewValue ? Visibility.Visible : Visibility.Collapsed;
        }
        private static void OnIsTrayChanged(DependencyObject d, DependencyPropertyChangedEventArgs e)
        {
            ((Tray)d).BorderTray.Visibility = (bool)e.NewValue ? Visibility.Visible : Visibility.Collapsed;
        }
        private static void OnMaxRowChanged(DependencyObject d, DependencyPropertyChangedEventArgs e)
        {
            ((Tray)d).UpdateUI();
        }
        private static void OnCellCountChanged(DependencyObject d, DependencyPropertyChangedEventArgs e)
        {
            ((Tray)d).UpdateUI();
        }
        private static void OnTrayTitleChanged(DependencyObject d, DependencyPropertyChangedEventArgs e)
        {
            ((Tray)d).TbTitle.Text = (string)e.NewValue;
        }
        private static void OnTitleFontSizeChanged(DependencyObject d, DependencyPropertyChangedEventArgs e)
        {
            ((Tray)d).TbTitle.FontSize = (double)e.NewValue;
        }
        #endregion
        private Dictionary<int, Border> dicCell = new Dictionary<int, Border>();

        public event Action<object, RoutedEventArgs> OnRescanClick;


        /// <summary>
        /// 设置格子状态(线程安全)
        /// </summary>
        /// <param name="channelNo">电池通道号</param>
        /// <param name="status">0:空(gray) 1:正常(lime) 其他异常 </param>
        public void SetCell(int channelNo, string code, int status)
        {
            Application.Current.Dispatcher.BeginInvoke(new Action(() =>
            {
                if (!dicCell.TryGetValue(channelNo, out Border border))
                    return;
                border.Background = GetColor(status);
                border.Tag = code + "_" + status;
                if (border.Child is StackPanel stackPanel && stackPanel.Children[1] is TextBlock textBlock)
                {
                    textBlock.Text = status == 0 ? string.Empty : code;
                    border.ToolTip = status == 0 ? channelNo.ToString() : channelNo + "\r\n" + code;
                }
            }));

        }

        public void SetCell(List<wcs_stacking_test> StackingTests)
        {
            Application.Current.Dispatcher.BeginInvoke(new Action(() =>
            {
                if (StackingTests == null || StackingTests.Count == 0) return;
                for (int i = 0; i < StackingTests.Count; i++)
                {
                    dicCell.TryGetValue(i + 1, out Border border);
                    StackingTests[i].BatteryCode = StackingTests[i].BatteryCode == null ? "" : StackingTests[i].BatteryCode;
                    int status = int.Parse(StackingTests[i].Result);
                    border.Background = GetColor(status);
                    border.Tag = StackingTests[i].BatteryCode + "_" + status;
                    if (border.Child is StackPanel stackPanel && stackPanel.Children[1] is TextBlock textBlock)
                    {
                        textBlock.Text = status == 0 ? string.Empty : StackingTests[i].BatteryCode;
                        border.ToolTip = status == 0 ? (i + 1).ToString() : (i + 1) + "\r\n" + StackingTests[i].BatteryCode;
                    }
                }
            }));

        }
        public void SetCell(List<wcs_capacitystacking_test> StackingTests)
        {
            Application.Current.Dispatcher.BeginInvoke(new Action(() =>
            {
                if (StackingTests == null || StackingTests.Count == 0) return;
                for (int i = 0; i < StackingTests.Count; i++)
                {
                    dicCell.TryGetValue(i + 1, out Border border);
                    StackingTests[i].BatteryCode = StackingTests[i].BatteryCode == null ? "" : StackingTests[i].BatteryCode;
                    int status = int.Parse(StackingTests[i].Result);
                    border.Background = GetColor(status);
                    border.Tag = StackingTests[i].BatteryCode + "_" + status;
                    if (border.Child is StackPanel stackPanel && stackPanel.Children[1] is TextBlock textBlock)
                    {
                        textBlock.Text = status == 0 ? string.Empty : StackingTests[i].BatteryCode;
                        border.ToolTip = status == 0 ? (i + 1).ToString() : (i + 1) + "\r\n" + StackingTests[i].BatteryCode;
                    }
                }
            }));

        }
        public void SetCell(List<wcs_break_test> StackingTests)
        {
            Application.Current.Dispatcher.BeginInvoke(new Action(() =>
            {
                if (StackingTests == null || StackingTests.Count == 0) return;
                for (int i = 0; i < StackingTests.Count; i++)
                {
                    dicCell.TryGetValue(i + 1, out Border border);
                    StackingTests[i].BatteryCode = StackingTests[i].BatteryCode == null ? "" : StackingTests[i].BatteryCode;
                    int status = int.Parse(StackingTests[i].Result);
                    border.Background = GetColor(status);
                    border.Tag = StackingTests[i].BatteryCode + "_" + status;
                    if (border.Child is StackPanel stackPanel && stackPanel.Children[1] is TextBlock textBlock)
                    {
                        textBlock.Text = status == 0 ? string.Empty : StackingTests[i].BatteryCode;
                        border.ToolTip = status == 0 ? (i + 1).ToString() : (i + 1) + "\r\n" + StackingTests[i].BatteryCode;
                    }
                }
            }));

        }
        public void SetCell(List<wcs_capacitybreak_test> StackingTests)
        {
            Application.Current.Dispatcher.BeginInvoke(new Action(() =>
            {
                if (StackingTests == null || StackingTests.Count == 0) return;
                for (int i = 0; i < StackingTests.Count; i++)
                {
                    dicCell.TryGetValue(i + 1, out Border border);
                    StackingTests[i].BatteryCode = StackingTests[i].BatteryCode == null ? "" : StackingTests[i].BatteryCode;
                    int status = int.Parse(StackingTests[i].Result);
                    border.Background = GetColor(status);
                    border.Tag = StackingTests[i].BatteryCode + "_" + status;
                    if (border.Child is StackPanel stackPanel && stackPanel.Children[1] is TextBlock textBlock)
                    {
                        textBlock.Text = status == 0 ? string.Empty : StackingTests[i].BatteryCode;
                        border.ToolTip = status == 0 ? (i + 1).ToString() : (i + 1) + "\r\n" + StackingTests[i].BatteryCode;
                    }
                }
            }));

        }

        public void SetCell(List<wcs_sort_test> StackingTests)
        {
            Application.Current.Dispatcher.BeginInvoke(new Action(() =>
            {
                if (StackingTests == null || StackingTests.Count == 0) return;
                for (int i = 0; i < StackingTests.Count; i++)
                {
                    dicCell.TryGetValue(i + 1, out Border border);
                    StackingTests[i].BatteryCode = StackingTests[i].BatteryCode == null ? "" : StackingTests[i].BatteryCode;
                    int status = int.Parse(StackingTests[i].Result);
                    border.Background = GetColor(status);
                    border.Tag = StackingTests[i].BatteryCode + "_" + status;
                    if (border.Child is StackPanel stackPanel && stackPanel.Children[1] is TextBlock textBlock)
                    {
                        textBlock.Text = status == 0 ? string.Empty : StackingTests[i].BatteryCode;
                        border.ToolTip = status == 0 ? (i + 1).ToString() : (i + 1) + "\r\n" + StackingTests[i].BatteryCode;
                    }
                }
            }));

        }
        public void SetCell(List<wcs_ocvsort_test> StackingTests)
        {
            Application.Current.Dispatcher.BeginInvoke(new Action(() =>
            {
                if (StackingTests == null || StackingTests.Count == 0) return;
                for (int i = 0; i < StackingTests.Count; i++)
                {
                    dicCell.TryGetValue(i + 1, out Border border);
                    StackingTests[i].BatteryCode = StackingTests[i].BatteryCode == null ? "" : StackingTests[i].BatteryCode;
                    int status = int.Parse(StackingTests[i].Result);
                    border.Background = GetColor(status);
                    border.Tag = StackingTests[i].BatteryCode + "_" + status;
                    if (border.Child is StackPanel stackPanel && stackPanel.Children[1] is TextBlock textBlock)
                    {
                        textBlock.Text = status == 0 ? string.Empty : StackingTests[i].BatteryCode;
                        border.ToolTip = status == 0 ? (i + 1).ToString() : (i + 1) + "\r\n" + StackingTests[i].BatteryCode;
                    }
                }
            })); 
        }
        public void SetCell(List<wcs_pnnailalrestrict_test> StackingTests)
        {
            Application.Current.Dispatcher.BeginInvoke(new Action(() =>
            {
                if (StackingTests == null || StackingTests.Count == 0) return;
                for (int i = 0; i < StackingTests.Count; i++)
                {
                    dicCell.TryGetValue(i + 1, out Border border);
                    StackingTests[i].BatteryCode = StackingTests[i].BatteryCode == null ? "" : StackingTests[i].BatteryCode;
                    int status = int.Parse(StackingTests[i].Result);
                    border.Background = GetColor(status);
                    border.Tag = StackingTests[i].BatteryCode + "_" + status;
                    if (border.Child is StackPanel stackPanel && stackPanel.Children[1] is TextBlock textBlock)
                    {
                        textBlock.Text = status == 0 ? string.Empty : StackingTests[i].BatteryCode;
                        border.ToolTip = status == 0 ? (i + 1).ToString() : (i + 1) + "\r\n" + StackingTests[i].BatteryCode;
                    }
                }
            }));
        }
        public void ResetCell()
        {
            foreach (var cell in dicCell.Keys)
            {
                SetCell(cell, string.Empty, 0);
            }
            SetTrayCode(string.Empty);
        }


        /// <summary>
        /// 设置托盘条码是否启用(线程安全)
        /// </summary>
        /// <param name="enable"></param>
        public void SetTrayCodeEnable(bool enable)
        {
            Application.Current.Dispatcher.BeginInvoke(new Action(() =>
            {
                TbTrayCode.IsReadOnly = enable;
            }));
        }
        /// <summary>
        /// 设置托盘条码(线程按钮)
        /// </summary>
        /// <param name="trayCode"></param>
        public void SetTrayCode(string trayCode)
        {
            Application.Current.Dispatcher.BeginInvoke(new Action(() =>
            {
                TbTrayCode.Text = trayCode;
            }));
        }
        /// <summary>
        /// 更改条码显示(isreadonly)
        /// </summary>
        /// <param name="tray"></param>
        /// <param name="isreadonly"></param>
        public void SetReadOnly(bool isreadonly)
        {
            Application.Current.Dispatcher.Invoke(new Action(() =>
            {
                TbTrayCode.IsReadOnly = isreadonly;
            }));
        }
        public string GetTrayCode()
        {
            string trayCode = Application.Current.Dispatcher.Invoke(new Func<string>(() =>
            {
                return TbTrayCode.Text;
            }));
            return trayCode;
        }
        public int GetCellNum()
        {
            int cellNum = Application.Current.Dispatcher.Invoke(new Func<int>(() =>
            {
                return ComNum.SelectedItem == null ? 0 : int.Parse(((ComboBoxItem)ComNum.SelectedItem).Content.ToString());
            }));
            return cellNum;
        }

        SolidColorBrush GetColor(int status)
        {
            switch (status)
            {
                case 0:
                    return Brushes.White;
                case 1:
                    return Brushes.Lime;
                case 2:
                    return Brushes.Orange;
                case 3:
                    return Brushes.Red;
                case 4:
                    return Brushes.Red;
                case 5:
                    return Brushes.Purple;
                case 6:
                    return Brushes.Red;
                default:
                    return Brushes.Black;
            }
        }

        private void UpdateComBox()
        {
            if (ClearItemCount == 0) return;
            for (int i = 1; i <= ClearItemCount; i++)
            {
                ComboBoxItem item = new ComboBoxItem();
                item.Content = i;
                ComNum.Items.Add(item);
            }
        }

        private void UpdateUI()
        {
            if (MaxRow == 0 || CellCount == 0) return;
            var grid = new Grid();

            // 设置行数  
            for (int i = 0; i < MaxRow; i++)
            {
                grid.RowDefinitions.Add(new RowDefinition());
            }
            dicCell.Clear();

            // 设置列数和单元格  
            int colsPerRow = (int)Math.Ceiling(CellCount / (double)MaxRow);
            for (int i = 0; i < CellCount; i++)
            {
                int row = i / colsPerRow;
                int col = i % colsPerRow;
                int id = (col + 1) + row * colsPerRow;
                var border = new Border
                {
                    BorderBrush = Brushes.Black,
                    BorderThickness = new Thickness(1),
                    Background = Brushes.Lime,
                    Margin = new Thickness(2)
                };
                StackPanel stackPanel = new StackPanel
                {
                    Orientation = Orientation.Vertical,
                    HorizontalAlignment = HorizontalAlignment.Center,
                    VerticalAlignment = VerticalAlignment.Center,
                };
                TextBlock tb = new TextBlock
                {
                    HorizontalAlignment = HorizontalAlignment.Center,
                    VerticalAlignment = VerticalAlignment.Center,
                    FontSize = 11,
                    Text = $"{id}"
                };
                TextBlock tbCell = new TextBlock
                {
                    HorizontalAlignment = HorizontalAlignment.Center,
                    VerticalAlignment = VerticalAlignment.Top,
                    FontSize = 9,
                    Visibility = Visibility.Collapsed,
                    TextWrapping = TextWrapping.Wrap,
                    Text = $"default00{Guid.NewGuid()}"
                };
                border.Tag = tbCell.Text + "_" + 1;
                stackPanel.Children.Add(tb);
                stackPanel.Children.Add(tbCell);
                border.ToolTip = id + "\r\n" + tbCell.Text;
                border.Child = stackPanel;
                dicCell.Add((col + 1) + row * colsPerRow, border);
                Grid.SetRow(border, row);
                Grid.SetColumn(border, col);

                // 添加列定义（根据需要动态添加，或者预定义足够的列）  
                if (col >= grid.ColumnDefinitions.Count)
                {
                    grid.ColumnDefinitions.Add(new ColumnDefinition());
                }

                grid.Children.Add(border);
            }
            GirdMain.Children.Clear();
            GirdMain.Children.Add(grid);
        }

        private void Button_Click(object sender, RoutedEventArgs e)
        {
            OnRescanClick?.Invoke(sender, e);
        }

        private void Flyout_Opened(Wpf.Ui.Controls.Flyout sender, RoutedEventArgs args)
        {
            DataGridDetail.ItemsSource = null;
            DataGridDetail.ItemsSource = dicCell.Select(a => new
            {
                通道号 = a.Key,
                条码 = a.Value.Tag.ToString().Split('_')[0],
                状态 = a.Value.Tag.ToString().Split('_')[1]
            }).ToList();
        }

        private void DataGridDetail_AutoGeneratedColumns(object sender, EventArgs e)
        {

        }
    }
}
