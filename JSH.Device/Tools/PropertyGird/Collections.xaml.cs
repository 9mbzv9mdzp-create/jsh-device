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
using ColumnDefinition = System.Windows.Controls.ColumnDefinition;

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
        private bool isArray;
        private Action<IList> collectionChangedCallback;

        public string HeadName { get => headName; set => SetProperty(ref headName, value); }

        public Collections()
        {
            InitializeComponent();
        }

        public Collections(IList data, string properptName, PropertyItem pi, Action<IList> collectionChangedCallback = null)
        {
            InitializeComponent();
            Data = data ?? throw new ArgumentNullException("data");
            this.collectionChangedCallback = collectionChangedCallback;

            orginType = data.GetType();
            isArray = orginType.IsArray;

            if (!isArray && orginType.GenericTypeArguments.Length != 1)
            {
                throw new Exception("目前只对单个泛型集合进行处理");
            }

            // 获取元素类型
            if (isArray)
            {
                genericArgument = orginType.GetElementType();
            }
            else
            {
                genericArgument = orginType.GenericTypeArguments[0];
            }

            this.MouseDown += (s, e) =>
            {
                if (!(s is PropertyGrid) && selectedControl is PropertyGrid p)
                {
                    selectedItemTemp = null;
                    p.Background = Brushes.MediumAquamarine;
                }
            };

            Loaded += (s, e) =>
            {
                this.IsEnabled = true;
                if (!string.IsNullOrWhiteSpace(pi.RoleCode))
                {
                    var role = RoleHelper.roleHash.FirstOrDefault(a => a.RoleCode == pi.RoleCode);
                    if (role != null && Content is Expander exp && exp.Content is Grid GridData)
                    {
                        GridData.IsEnabled = role.IsRole;
                    }
                }
                DataContext = this;
                propertyName = properptName;
                HeadName = propertyName + $"[{Data.Count}]";
            };

            this.IsEnabledChanged += (s, e) =>
            {
                IsEnabled = true;
            };

            CreateListData(Data);
        }

        private IList Data { get; set; }

        private void CreateListData(IList lists)
        {
            foreach (object obj in lists)
            {
                var editor = CreateEditor(obj);
                generics.Add(editor);
                spCollections.Children.Add(editor);
            }
        }

        // 根据类型创建编辑器
        private FrameworkElement CreateEditor(object obj)
        {
            // 简单类型使用TextBox
            if (IsSimpleType(genericArgument))
            {
                return CreateSimpleEditor(obj);
            }

            // 复杂类型使用PropertyGrid
            return CreatePG(obj);
        }

        // 判断是否为简单类型
        private bool IsSimpleType(Type type)
        {
            return type.IsPrimitive ||
                   type.IsEnum ||
                   type == typeof(string) ||
                   type == typeof(decimal) ||
                   type == typeof(DateTime);
        }

        // 创建简单类型编辑器
        private FrameworkElement CreateSimpleEditor(object obj)
        {
            var grid = new Grid
            {
                Margin = new Thickness(2),
                Tag = obj
            };

            // 添加两列
            grid.ColumnDefinitions.Add(new ColumnDefinition { Width = new GridLength(1, GridUnitType.Star) });
            grid.ColumnDefinitions.Add(new ColumnDefinition { Width = GridLength.Auto });

            // 创建文本框
            var textBox = new TextBox
            {
                Text = obj?.ToString() ?? string.Empty,
                BorderThickness = new Thickness(1),
                BorderBrush = Brushes.LightGray,
                Padding = new Thickness(4),
                VerticalContentAlignment = VerticalAlignment.Center,
                Margin = new Thickness(0, 0, 4, 0)
            };

            textBox.LostFocus += (s, e) =>
            {
                UpdateCollectionItem(obj, textBox.Text);
            };

            // 创建删除按钮
            var deleteButton = new Button
            {
                Content = "X",
                Width = 30,
                Height = 30,
                Background = Brushes.Transparent,
                BorderThickness = new Thickness(0),
                Cursor = Cursors.Hand,
                ToolTip = "删除此项",
                VerticalAlignment = VerticalAlignment.Center
            };

            deleteButton.Click += (s, e) =>
            {
                selectedControl = grid;
                selectedItemTemp = obj;
                int index = generics.IndexOf(grid);
                if (index >= 0)
                {
                    DeleteItemByIndex(index);
                }
            };

            // 添加到Grid
            Grid.SetColumn(textBox, 0);
            Grid.SetColumn(deleteButton, 1);
            grid.Children.Add(textBox);
            grid.Children.Add(deleteButton);

            // 添加右键菜单
            //var contextMenu = new ContextMenu();
            //var deleteMenuItem = new MenuItem { Header = "删除" };
            //deleteMenuItem.Click += (s, e) =>
            //{
            //    selectedControl = grid;
            //    selectedItemTemp = obj;
            //    int index = generics.IndexOf(grid);
            //    if (index >= 0)
            //    {
            //        DeleteItemByIndex(index);
            //    }
            //};
            //contextMenu.Items.Add(deleteMenuItem);
            //grid.ContextMenu = contextMenu;

            // 选中效果
            grid.MouseDown += (s, e) =>
            {
                ClearSelection();
                selectedControl = grid;
                selectedItemTemp = obj;
                grid.Background = Brushes.LightBlue;
                lblSelectedInfo.Text = $"已选中: {obj}";
            };

            return grid;
        }

        // 创建复杂类型编辑器
        private FrameworkElement CreatePG(object obj)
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
                int index = generics.IndexOf(propertyGrid);
                if (index >= 0)
                {
                    DeleteItemByIndex(index);
                }
            };
            contextMenu.Items.Add(deleteMenuItem);
            propertyGrid.ContextMenu = contextMenu;

            return propertyGrid;
        }

        // 创建默认实例
        private object CreateDefaultInstance(Type type)
        {
            // 处理string类型
            if (type == typeof(string))
            {
                return string.Empty;
            }

            // 处理值类型
            if (type.IsValueType)
            {
                return Activator.CreateInstance(type);
            }

            // 检查是否有无参数构造函数
            if (type.GetConstructor(Type.EmptyTypes) != null)
            {
                return Activator.CreateInstance(type);
            }

            return null;
        }

        // 更新集合中的项
        private void UpdateCollectionItem(object oldItem, string newValue)
        {
            object convertedValue = ConvertFromString(newValue, genericArgument);

            // 找到索引
            int index = -1;
            if (Data is Array array)
            {
                for (int i = 0; i < array.Length; i++)
                {
                    if (array.GetValue(i) == oldItem)
                    {
                        index = i;
                        break;
                    }
                }

                if (index >= 0)
                {
                    array.SetValue(convertedValue, index);
                    collectionChangedCallback?.Invoke(Data);
                }
            }
            else if (Data is IList list)
            {
                index = list.IndexOf(oldItem);
                if (index >= 0)
                {
                    list[index] = convertedValue;
                    collectionChangedCallback?.Invoke(Data);
                }
            }
        }

        // 字符串转类型
        private object ConvertFromString(string value, Type targetType)
        {
            if (targetType == typeof(string))
                return value;

            if (targetType == typeof(int))
                return int.TryParse(value, out int i) ? i : 0;

            if (targetType == typeof(double))
                return double.TryParse(value, out double d) ? d : 0.0;

            if (targetType == typeof(bool))
                return bool.TryParse(value, out bool b) ? b : false;

            if (targetType == typeof(DateTime))
                return DateTime.TryParse(value, out DateTime dt) ? dt : DateTime.Now;

            try
            {
                return Convert.ChangeType(value, targetType);
            }
            catch
            {
                return CreateDefaultInstance(targetType);
            }
        }

        private void Btn_Add(object sender, RoutedEventArgs e)
        {
            var obj = CreateDefaultInstance(genericArgument);

            if (isArray)
            {
                // 数组添加
                var oldArray = Data as Array;
                var newArray = Array.CreateInstance(genericArgument, oldArray.Length + 1);
                Array.Copy(oldArray, newArray, oldArray.Length);
                newArray.SetValue(obj, oldArray.Length);
                Data = newArray;
            }
            else
            {
                // 泛型集合添加
                Data.Add(obj);
            }

            // 通知外部更新
            collectionChangedCallback?.Invoke(Data);

            var editor = CreateEditor(obj);
            generics.Add(editor);
            spCollections.Children.Add(editor);

            HeadName = propertyName + $"[{Data.Count}]";
            ClaerSelectItem();
        }

        private void Btn_Sub(object sender, RoutedEventArgs e)
        {
            if (generics.Count <= 0) return;

            int selectedIndex = -1;

            // 找到要删除的索引
            if (selectedControl != null)
            {
                selectedIndex = generics.IndexOf(selectedControl);
            }

            // 如果没有选中的控件，默认删除第一个
            if (selectedIndex == -1)
            {
                selectedIndex = 0;
                selectedControl = generics[0];
            }

            // 执行删除
            DeleteItemByIndex(selectedIndex);
        }

        private void DeleteItemByIndex(int index)
        {
            if (index < 0 || index >= generics.Count) return;

            selectedControl = generics[index];

            if (isArray)
            {
                // 数组删除 - 按索引删除
                var oldArray = Data as Array;
                var newArray = Array.CreateInstance(genericArgument, oldArray.Length - 1);

                int newIndex = 0;
                for (int i = 0; i < oldArray.Length; i++)
                {
                    if (i == index)
                    {
                        continue;
                    }

                    newArray.SetValue(oldArray.GetValue(i), newIndex);
                    newIndex++;
                }

                Data = newArray;
            }
            else
            {
                // 泛型集合删除 - 按索引删除
                if (index < Data.Count)
                {
                    Data.RemoveAt(index);
                }
            }

            // 通知外部更新
            collectionChangedCallback?.Invoke(Data);

            // 从UI中移除
            generics.RemoveAt(index);
            spCollections.Children.RemoveAt(index);

            ClaerSelectItem();
            HeadName = propertyName + $"[{Data.Count}]";
        }

        private void ClearSelection()
        {
            foreach (var item in generics)
            {
                if (item is PropertyGrid pg)
                {
                    pg.Background = Brushes.Transparent;
                }
                else if (item is Grid grid)
                {
                    grid.Background = Brushes.Transparent;
                }
            }
        }

        private void ClaerSelectItem()
        {
            selectedItemTemp = null;
            selectedControl = null;
            lblSelectedInfo.Text = string.Empty;
            ClearSelection();
        }
    }
}
