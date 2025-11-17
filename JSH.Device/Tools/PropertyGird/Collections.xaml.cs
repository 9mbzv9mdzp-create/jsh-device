using JSH.Device.Controls;
using PropertyTools.Wpf;
using System;
using System.Collections;
using System.Collections.Generic;
using System.Linq;
using System.Reflection;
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
using static Utility.Utility;

namespace JSH.Device.Tools.PropertyGird
{
    /// <summary>
    /// Collections.xaml 的交互逻辑
    /// </summary>
    public partial class Collections : VMControl
    {
        private List<FrameworkElement> generics = new List<FrameworkElement>();
        private Type orginType;
        private Type genericArgument;
        private FrameworkElement selectedControl;
        private object selectedItemTemp;
        private string headName;
        private string propertyName;
        public string HeadName { get => headName; set => SetProperty(ref headName, value); } 
        public Collections()
        {
            InitializeComponent();
        }

        public Collections(IList data, string properptName, PropertyItem pi)
        {
            InitializeComponent();
            Data = data ?? throw new ArgumentNullException("data");

            orginType = data.GetType();

            if (orginType.GenericTypeArguments.Length != 1)
            {
                throw new Exception("目前只对单个泛型集合进行处理");
            }
      
            this.MouseDown += (s, e) =>
            {

                if (!(s is PropertyGrid) && selectedControl is PropertyGrid p)
                { 
                    selectedItemTemp =  null;
                    p.Background = Brushes.MediumAquamarine;
                }
            };
            Loaded += (s, e) =>
            {
                this.IsEnabled = true;
                if (!string.IsNullOrWhiteSpace(pi.RoleCode))
                {
                    var role = RoleHelper.roleHash.FirstOrDefault(a=> a.RoleCode == pi.RoleCode);
                    if (role != null && Content is Expander exp && exp.Content is Grid GridData)
                    {
                         GridData.IsEnabled = role.IsRole;
                    }
                }
                DataContext = this;
                genericArgument = orginType.GenericTypeArguments[0];
                propertyName = properptName;
                HeadName = propertyName + $"[{Data.Count}]";
            };
         
            this.IsEnabledChanged += (s, e) =>
            {
                IsEnabled = true;
            }; 
           
            CreateListData(Data);
        }
    

        private IList Data { get; }


        private void CreateListData(IList lists)
        {
            foreach (object obj in lists)
            {
                var propertyGrid = CreatePG(obj);
                generics.Add(propertyGrid);
                spCollections.Children.Add(propertyGrid);
            }
           
        } 
        private FrameworkElement CreatePG( object obj)
        {
            var propertyGrid = new PropertyGrid
            {
                SelectedObject = obj,
                ControlFactory = (ClassPropertyGirdFactory)this.FindResource("ClassFactory"),
            };
            var contextMenu = new ContextMenu();
            var deleteMenuItem = new MenuItem
            {
                Header = "删除" 
            };
            deleteMenuItem.Click += (s, e) =>
            { 
                selectedControl = propertyGrid;
                selectedItemTemp = propertyGrid.SelectedObject;
                Btn_Sub(null, null); 
            };
            contextMenu.Items.Add(deleteMenuItem); 
            propertyGrid.ContextMenu = contextMenu; 
            return propertyGrid;
        }
        private void Btn_Add(object sender, RoutedEventArgs e)
        {
            var obj = Activator.CreateInstance(genericArgument);
            var propertyGrid = CreatePG(obj);
            Data.Add(obj);
            generics.Add(propertyGrid); 
            spCollections.Children.Add(propertyGrid);
            HeadName = propertyName + $"[{Data.Count}]";
            ClaerSelectItem();
        }

        private void Btn_Sub(object sender, RoutedEventArgs e)
        {
            if (generics.Count <= 0) return;
            //当没有选择时 默认选择第一个
            if (selectedItemTemp == null)
            {
                selectedControl = generics[0];
                if (selectedControl is PropertyGrid dc)
                {
                    selectedItemTemp = dc.SelectedObject;
                }
                else
                {
                    selectedItemTemp = (Data)[0];
                }
            } 
            Data.Remove(selectedItemTemp); 
            generics.Remove(selectedControl);
            spCollections.Children.Remove(selectedControl);
            ClaerSelectItem();
            HeadName = propertyName + $"[{Data.Count}]"; 
        }
        private void ClaerSelectItem()
        {
            selectedItemTemp = null;
            selectedControl = null;
            lblSelectedInfo.Text = string.Empty;
        }
    }
}
