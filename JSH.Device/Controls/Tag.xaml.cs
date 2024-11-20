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
using Wpf.Ui.Controls;

namespace JSH.Device.Controls
{
    /// <summary>
    /// Tag.xaml 的交互逻辑
    /// </summary>
    public partial class Tag : UserControl
    {
        #region xaml属性


        public static readonly DependencyProperty TitleProperty =
        DependencyProperty.Register(
        nameof(Title),
        typeof(string),
        typeof(Tag),
        new PropertyMetadata("内容", (d, e) => { ((Tag)d).TbTitle.Text = (string)e.NewValue; }));

        public static readonly DependencyProperty ValueProperty =
        DependencyProperty.Register(
        nameof(Value),
        typeof(string),
        typeof(Tag),
        new PropertyMetadata("", (d, e) => { ((Tag)d).TbValue.Text = (string)e.NewValue; }));


        public static readonly DependencyProperty SymbolProperty = DependencyProperty.Register(
        nameof(Symbol),
        typeof(SymbolRegular),
        typeof(Tag),
        new PropertyMetadata(SymbolRegular.Add24, (d, e) => { ((Tag)d).Si.Symbol = (SymbolRegular)e.NewValue; }));

        public static readonly DependencyProperty StatusProperty =
        DependencyProperty.Register(
        nameof(Status),
        typeof(int),
        typeof(Tag),
        new PropertyMetadata(0, (d, e) =>
        { 
            ((Tag)d).BorderMain.Background = (int)e.NewValue == 1 ? new SolidColorBrush((Color)ColorConverter.ConvertFromString("#FF03FF03")) : Brushes.Gray;
        }));

        public string Title
        {
            get { return (string)GetValue(TitleProperty); }
            set { SetValue(TitleProperty, value); }
        }
        public string Value
        {
            get { return (string)GetValue(TitleProperty); }
            set { SetValue(TitleProperty, value); }
        }
        public SymbolRegular Symbol
        {
            get => (SymbolRegular)GetValue(SymbolProperty);
            set => SetValue(SymbolProperty, value);
        }
        public int Status
        {
            get => (int)GetValue(StatusProperty);
            set => SetValue(StatusProperty, value);
        }
     

        #endregion
        public Tag()
        {
            InitializeComponent();
        }
    }
}
