using DataBase.Entity;
using DocumentFormat.OpenXml.InkML;
using JSH.Device.ViewModel;
using Sygole.RfidReader;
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



        public static readonly DependencyProperty ColCountProperty =
       DependencyProperty.Register(
       "ColCount",
       typeof(int),
       typeof(Tray),
       new PropertyMetadata(0, OnColCountChanged));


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
        public static readonly DependencyProperty TrayCodeProperty =
        DependencyProperty.Register(
        "TrayCode",
        typeof(string),
        typeof(Tray),
        new PropertyMetadata("", TrayCodeChanged));


        public int ColCount
        {
            get { return (int)GetValue(ColCountProperty); }
            set { SetValue(ColCountProperty, value); }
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
        public string TrayCode
        {
            get { return (string)GetValue(TrayCodeProperty); }
            set { SetValue(TrayCodeProperty, value); }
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

        private static void OnColCountChanged(DependencyObject d, DependencyPropertyChangedEventArgs e)
        {

        }

        private static void OnTrayTitleChanged(DependencyObject d, DependencyPropertyChangedEventArgs e)
        {
            ((Tray)d).TbTitle.Text = (string)e.NewValue;
        }
        private static void OnTitleFontSizeChanged(DependencyObject d, DependencyPropertyChangedEventArgs e)
        {
            ((Tray)d).TbTitle.FontSize = (double)e.NewValue;
        }
        private static void TrayCodeChanged(DependencyObject d, DependencyPropertyChangedEventArgs e)
        {
            ((Tray)d).TbTrayCode.Text = (string)e.NewValue;
        }
        // 可绑定依赖属性（改成非泛型 IEnumerable，兼容 ObservableCollection 和 ICollectionView 两种来源）
        public System.Collections.IEnumerable DeviceList
        {
            get => (System.Collections.IEnumerable)GetValue(DeviceListProperty);
            set => SetValue(DeviceListProperty, value);
        }

        public static readonly DependencyProperty DeviceListProperty =
            DependencyProperty.Register(
                "DeviceList",
                typeof(System.Collections.IEnumerable),
                typeof(Tray),
                new PropertyMetadata(null, OnDeviceListChanged));

        // 可选：属性变更回调
        private static void OnDeviceListChanged(DependencyObject d, DependencyPropertyChangedEventArgs e)
        {

        }

        // 可绑定依赖属性
        public int TrayScanStatus
        {
            get => (int)GetValue(TrayScanStatusProperty);
            set => SetValue(TrayScanStatusProperty, value);
        }

        public static readonly DependencyProperty TrayScanStatusProperty =
            DependencyProperty.Register(
                "TrayScanStatus",
                typeof(int),
                typeof(Tray),
                new PropertyMetadata(0, OnTrayScanStatusChanged));

        // 可选：属性变更回调
        private static void OnTrayScanStatusChanged(DependencyObject d, DependencyPropertyChangedEventArgs e)
        {

        }
        #endregion
        private Dictionary<int, Border> dicCell = new Dictionary<int, Border>();

        public event Action<object, RoutedEventArgs> OnRescanClick;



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



        private void Button_Click(object sender, RoutedEventArgs e)
        {
            if (OnRescanClick == null)
            {
                if (TrayScanStatus > 0)
                {
                    TrayScanStatus = 0;
                }
            }
            else
            {
                OnRescanClick?.Invoke(sender, e);
            }
        }

        private void Flyout_Opened(Wpf.Ui.Controls.Flyout sender, RoutedEventArgs args)
        {
            DataGridDetail.ItemsSource = null;
            if (DeviceList == null) return;
            DataGridDetail.ItemsSource = DeviceList.Cast<CellDataModel>().Select(a => new
            {
                通道号 = a.ChannelNo,
                条码 = a.BatteryCode,
                状态 = a.Result
            }).ToList();
        }

        private void BtClear_Click(object sender, RoutedEventArgs e)
        {
            if (ComNum.SelectedItem != null)
            {
                var item = ComNum.SelectedItem as CellDataModel;
                if (item != null)
                {
                    item.BatteryCode = "";
                    item.Result = "0";
                }
            }
        }
    }
}
