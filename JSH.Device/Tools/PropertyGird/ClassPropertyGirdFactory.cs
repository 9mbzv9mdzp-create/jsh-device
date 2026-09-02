using Communication.DataAnnotations;
using DocumentFormat.OpenXml.Spreadsheet;
using MahApps.Metro.Controls;
using PropertyTools.Wpf;
using Sygole.RfidReader;
using System;
using System.Collections;
using System.Collections.Generic;
using System.ComponentModel;
using System.Globalization;
using System.IO.Ports;
using System.Linq;
using System.Reflection;
using System.Threading.Tasks;
using System.Windows;
using System.Windows.Controls;
using System.Windows.Data;
using Utility.Extensions;
using static Utility.Utility;
using ColumnDefinition = System.Windows.Controls.ColumnDefinition;
using PropertyGrid = PropertyTools.Wpf.PropertyGrid;

namespace JSH.Device.Tools.PropertyGird
{
    public class ClassPropertyGirdFactory : PropertyGridControlFactory
    {
        public static ResourceDictionary[] _mahAppsResources = new[]
        {

             new ResourceDictionary{Source =new Uri("pack://application:,,,/MahApps.Metro;component/Styles/Controls.xaml")},
             new ResourceDictionary{Source = new Uri("pack://application:,,,/MahApps.Metro;component/Styles/Fonts.xaml") },
             new ResourceDictionary{Source =new Uri("pack://application:,,,/MahApps.Metro;component/Styles/Themes/Light.Blue.xaml") }


        };
        public static bool IsCustomClass(Type type)
        {
            // 判断是否为类，并且不是内置的基元类型、字符串、枚举或委托
            return type.IsClass                    // 是类
            && !type.IsArray                // 排除数组类型
            && type != typeof(string)        // 排除 string 类型
            && !typeof(IEnumerable).IsAssignableFrom(type)  // 排除集合类型
            && type.Namespace != null        // 确保命名空间不为空
            && !type.Namespace.StartsWith("System"); // 排除系统命名空间
        }
        public override FrameworkElement CreateControl(PropertyItem pi, PropertyControlFactoryOptions options)
        {
            var fe = InternalCreateControl(pi, options);

            return fe;// base.CreateControl(pi, options);
        }
        private FrameworkElement InternalCreateControl(PropertyItem pi, PropertyControlFactoryOptions options)
        {
            #region Code

            var serial = pi.PropertyInfo.GetCustomAttribute<SerialAttribute>();
            var combBinds = pi.PropertyInfo.GetCustomAttribute<CombBindsAttribute>();
            var bindId = pi.PropertyInfo.GetCustomAttribute<BindIDAttribute>();
            var btnAttr = pi.PropertyInfo.GetCustomAttribute<ButtonAttribute>();
            var cmbSp = pi.PropertyInfo.GetCustomAttribute<ComboBoxBySPAttribute>();
            var dcAttr = pi.PropertyInfo.GetCustomAttribute<DoubleCheckAttribute>();
            if (pi.ActualPropertyType.IsAbstract)
            {
                ComboBox ci = new ComboBox();
                StackPanel sp = new StackPanel
                {
                    Orientation = Orientation.Vertical
                };
                sp.Children.Add(ci);
                ci.IsReadOnly = true;

                var targetType = pi.ActualPropertyType;
                foreach (var item in Reflection.GetClassDataFullName(targetType).ToArray())
                {
                    ci.Items.Add(item);
                }
                var value = pi.GetValue();
                if (value != null)
                {
                    int index = 0;
                    //获取已经选择值的索引
                    for (int j = 0; j < ci.Items.Count; j++)
                    {
                        var item = ci.Items[j];
                        if (item.ToString() == value.ToString())
                        {
                            index = j;
                            break;
                        }
                    }
                    ci.SelectedIndex = index;
                    //创建目前实现的超类控件
                    CreateSuperClass(sp, value);
                }
                ci.SelectionChanged += (s, e) =>
                {
                    if (s is ComboBox comboI)
                    {
                        try
                        {
                            var obj = Reflection.CreateObject(targetType, comboI.SelectedItem.ToString());
                            if (obj != null)
                            {
                                pi.SetValue(obj);
                                CreateSuperClass(sp, obj);
                            }
                        }
                        catch (Exception ex)
                        {
                            MessageBox.Show($"创建对象失败!目前只支持无参构造.\n\r错误信息:'{ex.Message}'");
                        }
                    }
                };
                void CreateSuperClass(StackPanel internalSp, object obj)
                {
                    for (int k = 0; k < internalSp.Children.Count; k++)
                    {
                        var child = internalSp.Children[k];
                        if (child is PropertyGrid clc)
                        {
                            internalSp.Children.Remove(child);
                        }
                    }
                    var newDc = new PropertyGrid
                    {
                        SelectedObject = obj,
                        ControlFactory = (ClassPropertyGirdFactory)internalSp.FindResource("ClassFactory"),
                    };
                    newDc.LostFocus += (s, e) =>
                    {
                        pi.SetValue(newDc.SelectedObject);
                    };
                    internalSp.Children.Add(newDc);
                }
                return sp;
            }
            else if (pi.Is(typeof(DateTime)) || pi.Is(typeof(TimeSpan)))
            {
                TimePickerBase dp = null;
                if (pi.Is(typeof(DateTime)))
                {
                    dp = new DateTimePicker()
                    {
                        PickerVisibility = TimePartVisibility.All
                    };
                    dp.SetValue(TextBoxHelper.WatermarkProperty, "日期");
                    dp.SetBinding(DateTimePicker.SelectedDateTimeProperty, new Binding(pi.PropertyInfo.Name));
                }
                else if (pi.Is(typeof(TimeSpan)))
                {
                    dp = new TimePicker()
                    {
                        PickerVisibility = TimePartVisibility.HourMinute,
                        SelectedTimeFormat = TimePickerFormat.Short
                    };

                    dp.SetValue(TextBoxHelper.WatermarkProperty, "时间");

                    dp.SelectedDateTime = DateTime.Parse(pi.GetValue().ToString());
                    dp.SelectedDateTimeChanged += (ds, de) =>
                    {
                        try
                        {
                            pi.SetValue(TimeSpan.Parse(dp.SelectedDateTime?.ToString("HH:mm")));
                        }
                        catch (Exception)
                        {
                            pi.SetValue(TimeSpan.Parse(DateTime.Parse("1991-01-12 00:00:00").ToString("HH:mm")));
                            MessageBox.Show("请勿手动输入，点击右边钟表按钮进行选择时间");
                        }

                    };
                }
                dp.Culture = CultureInfo.CurrentCulture;
                dp.IsReadOnly = pi.IsReadOnly;

                dp.SetValue(TextBoxHelper.UseFloatingWatermarkProperty, true);

                //dp.Resources.MergedDictionaries.Add(new ResourceDictionary() { Source = new Uri("pack://application:,,,/MahApps.Metro;component/Styles/Controls.xaml") });
                //dp.Resources.MergedDictionaries.Add(new ResourceDictionary() { Source = new Uri("pack://application:,,,/MahApps.Metro;component/Styles/Fonts.xaml") });
                //dp.Resources.MergedDictionaries.Add(new ResourceDictionary() { Source = new Uri("pack://application:,,,/MahApps.Metro;component/Styles/Themes/Light.Blue.xaml") });
                dp.Resources.MergedDictionaries.Add(_mahAppsResources[0]);
                dp.Resources.MergedDictionaries.Add(_mahAppsResources[1]);
                dp.Resources.MergedDictionaries.Add(_mahAppsResources[2]);
                return dp;
            }
            else if (btnAttr != null)
            {
                Button btnClick = new Button();
                if (btnAttr != null && btnAttr is ButtonAttribute ba)
                {
                    MethodInfo mif = null;
                    var baseType = pi.BaseValue.GetType();
                    if (string.IsNullOrWhiteSpace(ba.MethodName))
                    {
                        return base.CreateControl(pi, options);
                    }
                    foreach (MethodInfo method in baseType.GetMethods())
                    {
                        if (method.Name == ba.MethodName)
                        {
                            mif = method;
                        }
                    }
                    dynamic member = null;
                    if (!string.IsNullOrWhiteSpace(ba.MemberName))
                    {
                        //获取属性
                        foreach (var prop in baseType.GetProperties())
                        {
                            if (prop.Name == ba.MemberName)
                            {
                                member = prop;
                            }
                        }

                    }
                    btnClick.Content = ba.Name;
                    btnClick.Click += (s, e) =>
                    {
                        if (mif == null)
                        {
                            MessageBox.Show($"未能找到对应的方法调用'{baseType}'.'{ba.MethodName}'");
                            return;
                        }
                        Task.Run(() =>
                        {
                            Application.Current.Dispatcher.BeginInvoke(new Action(() =>
                            {
                                btnClick.IsEnabled = false;
                            }));
                            var result = mif.Invoke(pi.BaseValue, btnAttr.TargetType == null ? null : new object[] { btnAttr.TargetType });
                            if (result == null)
                            {

                            }
                            else if (result.GetType() == typeof(bool))
                            {
                                MessageBox.Show($"调用结果:{((bool)result ? "成功" : "失败")}");
                            }
                            else
                            {
                                if (member == null)
                                {
                                    MessageBox.Show($"不支持的结果:'{result}'");
                                }
                                else
                                {
                                    if (result.GetType() == typeof(string))
                                    {
                                        if (member is PropertyInfo pi2)
                                        {
                                            pi2.SetValue(pi.BaseValue, result);
                                        }
                                        else if (member is FieldInfo fi3)
                                        {
                                            fi3.SetValue(pi.BaseValue, result);

                                        }
                                    }
                                    else
                                    {
                                        MessageBox.Show($"目前只对字符串类型进行赋值,目标类型'{result}'");
                                    }
                                }

                            }
                            Application.Current.Dispatcher.BeginInvoke(new Action(() =>
                            {
                                btnClick.IsEnabled = true;
                            }));
                        });
                    };

                    return btnClick;

                }
            }
            else if (cmbSp != null)
            {
                var names = AppDomain.CurrentDomain.GetAssemblies().Where(a => a.FullName.StartsWith("JSH.Device"))
                    .SelectMany(a => {
                        try
                        {
                            return a.GetTypes();
                        }
                        catch
                        {
                            return Array.Empty<Type>();
                        }
                    })
                .Where(t => cmbSp.TargetType.IsAssignableFrom(t) && t != cmbSp.TargetType)
                .Select(t => t.FullName ?? t.Name)
                .Distinct()
                .ToList();
                string[] items = new string[names.Count];

                for (int i = 0; i < names.Count; i++)
                {
                    var item = names[i];
                    var type = Type.GetType(item);
                    var disName = type.GetAttribute<DisplayNameAttribute>();
                    //var fullName = $"{(disName == null? item : disName.DisplayName)  }_{item }";
                    var fullName = $"{(disName == null ? item : disName.DisplayName)}";
                    items[i] = fullName;
                }

                return CreateComboBox(pi, items);
            }
            else if (combBinds != null)
            {
                var method = pi.BaseValue.GetType().GetMethod(combBinds.FuncName);
                string[] items;
                try
                {
                    items = method.Invoke(pi.BaseValue, null) as string[];
                }
                catch (Exception ex)
                {
                    items = new string[] { $"异常信息'{ex.Message}'" };
                }
                if (items == null)
                {
                    items = new string[] { "获取信息失败" };
                }
                return CreateComboBox(pi, items);
            }
            else if (pi.Is(typeof(RangedFloat)))
            {
                var grid = new Grid();
                grid.ColumnDefinitions.Add(new ColumnDefinition());
                grid.ColumnDefinitions.Add(new ColumnDefinition { Width = GridLength.Auto });
                grid.ColumnDefinitions.Add(new ColumnDefinition());
                TextBoxEx t1 = new TextBoxEx();
                TextBoxEx t2 = new TextBoxEx();
                var label = new Label { Content = "——" };
                Grid.SetColumn(t1, 0);
                Grid.SetColumn(label, 1);
                Grid.SetColumn(t2, 2);
                RangedFloat rf = (RangedFloat)pi.PropertyInfo.GetValue(pi.BaseValue);
                if (rf == null)
                {
                    rf = Activator.CreateInstance<RangedFloat>();
                }
                else
                {
                    t1.Text = rf.MinValue.ToString();
                    t2.Text = rf.MaxValue.ToString();
                }


                t1.LostFocus += (s, e) =>
                {
                    float.TryParse(t1.Text, out float v1);
                    float.TryParse(t2.Text, out float v2);
                    if (v1 >= v2)
                    {
                        v1 = v2 - 0.1f;
                    }
                    rf.MinValue = v1;
                    t1.Text = v1.ToString();
                    pi.PropertyInfo.SetValue(pi.BaseValue, rf);
                };
                t2.LostFocus += (s, e) =>
                {
                    float.TryParse(t1.Text, out float v1);
                    float.TryParse(t2.Text, out float v2);
                    if (v2 <= v1)
                    {
                        v2 = v1 + 0.1f;
                    }
                    rf.MaxValue = v2;
                    t2.Text = v2.ToString();
                    pi.PropertyInfo.SetValue(pi.BaseValue, rf);
                };
                grid.Children.Add(t1);
                grid.Children.Add(label);
                grid.Children.Add(t2);

                return grid;
            }
            else if (serial != null)
            {
                return CreateComboBox(pi, SerialPort.GetPortNames());
            }
            else if (pi.ActualPropertyType.IsClass && IsCustomClass(pi.PropertyInfo.PropertyType))
            {
                #region 窗体方式

                /* 
                var button = new Button
                {
                    Content = "编辑",
                    Margin = new Thickness(5)
                };
                button.Click += (s, e) =>
                {
                    var window = new Window
                    {
                        Title = pi.DisplayName,
                        WindowStartupLocation = WindowStartupLocation.CenterScreen,
                        Width = 800,
                        Height = 600
                    };
                    var value = pi.BaseValue.GetType().GetProperty(pi.PropertyInfo.Name).GetValue(pi.BaseValue)
                    ?? Activator.CreateInstance(pi.ActualPropertyType);

                    var propertyGrid = new PropertyGrid
                    {
                        SelectedObject = value,
                        ControlFactory = (ClassPropertyGirdFactory)button.FindResource("ClassFactory"),
                    };
                    window.PreviewKeyDown += (sender, we) =>
                    {
                        if (we.Key == Key.Escape)
                        {
                            window.Close();
                            we.Handled = true;
                        }
                    };
                    window.Closing += (ws, we) =>
                    {
                        pi.BaseValue.GetType().GetProperty(pi.PropertyInfo.Name).SetValue(pi.BaseValue, propertyGrid.SelectedObject);
                    };

                    window.Content = propertyGrid;
                    window.ShowDialog();

                };  */
                #endregion 

                Expander expander = new Expander()
                {
                    Header = pi.DisplayName,
                };

                var value = pi.GetValueInstance();

                var propertyGrid = new PropertyGrid
                {
                    SelectedObject = value,
                    ControlFactory = (ClassPropertyGirdFactory)expander.FindResource("ClassFactory"),
                };
                expander.LostFocus += (s, e) =>
                {
                    pi.SetValue(propertyGrid.SelectedObject);
                };
                expander.Content = propertyGrid;

                return expander;
            }
            else if (bindId != null)
            {
                var wcsUrl = GlobalPara.Config.WCSURL;
                if (string.IsNullOrWhiteSpace(wcsUrl))
                {
                    return new TextBlock() { Text = $"WCS地址为空！" };
                }

                var deviceDetails = GlobalPara.WCSApi.GetDeviceDetailConfigs();
                if (!deviceDetails.IsSuccess)
                {
                    return new TextBlock() { Text = $"获取WCS设备详细配置失败！{deviceDetails.Message}" };
                }

                var combo = new ComboBox
                {
                    IsReadOnly = true,

                };

                combo.ItemsSource = deviceDetails.Result.Select(de => de.Id + "_" + de.Description + "_" + de.ConfigType);

                var value = pi.PropertyInfo.GetValue(pi.BaseValue)?.ToString();

                if (!string.IsNullOrWhiteSpace(value))
                {
                    int index = 0;
                    for (int j = 0; j < combo.Items.Count; j++)
                    {
                        var item = combo.Items[j];
                        if (item.ToString().Split('_')[0] == value)
                        {
                            index = j;
                            break;
                        }
                    }
                    combo.SelectedIndex = index;
                }
                else
                {
                    combo.SelectedIndex = 0;
                    if (value == null)
                    {
                        pi.PropertyInfo.SetValue(pi.BaseValue, Convert.ChangeType(combo.SelectedItem.ToString().Split('_')[0], pi.ActualPropertyType));
                    }
                }
                combo.SelectionChanged += (s, e) =>
                {
                    pi.PropertyInfo.SetValue(pi.BaseValue, Convert.ChangeType(combo.SelectedItem.ToString().Split('_')[0], pi.ActualPropertyType));
                };
                return combo;
            }
            else if (pi.Is(typeof(ICollection)) || pi.Is(typeof(ICollection<>)))
            {
                var value = pi.GetValueInstance();

                // 确保值是IList类型（数组也实现了IList）
                if (value is IList list)
                {
                    Collections collections = new Collections(list, pi.DisplayName, pi, (newData) =>
                    {
                        // 更新原始属性
                        pi.SetValue(newData);
                    });

                    return collections;
                }
                else
                {
                    // 如果值为null，创建一个空数组或List
                    var elementType = pi.ActualPropertyType.IsArray
                        ? pi.ActualPropertyType.GetElementType()
                        : pi.ActualPropertyType.GetGenericArguments()[0];

                    IList newList;
                    if (pi.ActualPropertyType.IsArray)
                    {
                        newList = Array.CreateInstance(elementType, 0);
                    }
                    else
                    {
                        var listType = typeof(List<>).MakeGenericType(elementType);
                        newList = (IList)Activator.CreateInstance(listType);
                    }

                    pi.SetValue(newList);

                    Collections collections = new Collections(newList, pi.DisplayName, pi, (newData) =>
                    {
                        pi.SetValue(newData);
                    });

                    return collections;
                }
            }
            else if (pi.Is(typeof(Enum)))
            {
                var enumType = pi.ActualPropertyType;
                var values = Enum.GetValues(enumType);
                var currentValue = pi.PropertyInfo.GetValue(pi.BaseValue);

                var combo = new ComboBox
                {
                    IsReadOnly = pi.IsReadOnly,
                };

                int selectedIndex = -1;
                int i = 0;
                foreach (var value in values)
                {
                    var enumName = Enum.GetName(enumType, value);
                    var displayText = GlobalPara.LanguageManager[$"{enumName}"] ?? enumName;
                    var item = new ComboBoxItem
                    {
                        Content = displayText,
                        Tag = value
                    };
                    combo.Items.Add(item);
                    if (Equals(value, currentValue))
                        selectedIndex = i;
                    i++;
                }

                if (selectedIndex >= 0 && selectedIndex < combo.Items.Count)
                    combo.SelectedIndex = selectedIndex;

                combo.SelectionChanged += (s, e) =>
                {
                    if (combo.SelectedItem is ComboBoxItem ci)
                    {
                        pi.PropertyInfo.SetValue(pi.BaseValue, ci.Tag);
                    }
                };
                combo.Resources.MergedDictionaries.Add(_mahAppsResources[0]);
                combo.Resources.MergedDictionaries.Add(_mahAppsResources[1]);
                combo.Resources.MergedDictionaries.Add(_mahAppsResources[2]);
                return combo;
            }
            var resultControl = base.CreateControl(pi, options);
            if (dcAttr != null)
            {
                if (resultControl is CheckBox cb)
                {

                    cb.Click += (s, e) =>
                    {
                        var cbIsChecked = cb.IsChecked ?? false;
                        var boxMsg = cbIsChecked ? "确定启动补偿值" : "取消启动补偿值";
                        var cbMsgbxResult = MessageBox.Show(boxMsg, "提示", MessageBoxButton.OKCancel);
                        if (cbMsgbxResult == MessageBoxResult.OK)
                        {
                            cb.IsChecked = cbIsChecked;
                        }
                        else
                        {
                            cb.IsChecked = !cbIsChecked;
                        }

                    };
                }

            }
            return resultControl;
            #endregion
        }

        private FrameworkElement CreateComboBox(PropertyItem pi, object[] items)
        {
            var combo = new ComboBox
            {
                IsReadOnly = true,

            };
            combo.ItemsSource = items;// ;
            var value = pi.PropertyInfo.GetValue(pi.BaseValue)?.ToString();

            if (!string.IsNullOrWhiteSpace(value))
            {
                int index = 0;
                for (int j = 0; j < combo.Items.Count; j++)
                {
                    var item = combo.Items[j];
                    if (item.ToString() == value)
                    {
                        index = j;
                        break;
                    }
                }
                combo.SelectedIndex = index;
            }
            else
            {
                combo.SelectedIndex = 0;
                if (value == null)
                {
                    pi.PropertyInfo.SetValue(pi.BaseValue, combo.SelectedItem);
                }
            }
            combo.SelectionChanged += (s, e) =>
            {
                pi.PropertyInfo.SetValue(pi.BaseValue, combo.SelectedItem);
            };

            return combo;
        }



    }

    public static class PropertyItemExtension
    {
        public static object GetValue(this PropertyItem pi)
        {
            return pi.BaseValue.GetType().GetProperty(pi.PropertyInfo.Name).GetValue(pi.BaseValue);
        }
        public static object GetValueInstance(this PropertyItem pi)
        {
            var value = pi.GetValue();
            if(value == null)
            {
                if (pi.ActualPropertyType.IsArray)
                {
                    // 获取数组元素类型
                    var elementType = pi.ActualPropertyType.GetElementType();
                    // 创建空数组（长度为0）
                    value = Array.CreateInstance(elementType, 0);
                }
                else
            {
                value = Activator.CreateInstance(pi.ActualPropertyType);
                }
                SetValue(pi,value); 
            }
            return value;
        }
        public static void SetValue(this PropertyItem pi, object value)
        {
            pi.BaseValue.GetType().GetProperty(pi.PropertyInfo.Name).SetValue(pi.BaseValue, value);
        }

    }
}
