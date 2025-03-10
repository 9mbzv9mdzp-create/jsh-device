using System;
using System.Collections;
using System.Collections.Generic;
using System.ComponentModel;
using System.Globalization;
using System.IO.Ports;
using System.Linq;
using System.Reflection;
using System.Text;
using System.Threading.Tasks;
using System.Windows;
using System.Windows.Controls;
using System.Windows.Controls.Primitives;
using System.Windows.Data; 
using System.Windows.Input;
using System.Windows.Markup;
using System.Windows.Media;
using Communication;
using Communication.DataAnnotations; 
using PropertyTools.Wpf;
using Utility;
using static Utility.Utility;
using ColumnDefinition = System.Windows.Controls.ColumnDefinition;
using PropertyGrid = PropertyTools.Wpf.PropertyGrid;

namespace JSH.FireAlarm.Tools.PropertyGird
{
    public class ClassPropertyGirdFactory : PropertyGridControlFactory
    {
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
            var serial = pi.PropertyInfo.GetCustomAttribute<SerialAttribute>();
            var combBinds = pi.PropertyInfo.GetCustomAttribute<CombBindsAttribute>();
            var bindId = pi.PropertyInfo.GetCustomAttribute<BindIDAttribute>();
            var ba = pi.PropertyInfo.GetCustomAttribute<ButtonAttribute>();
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
            else if(combBinds != null)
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
                    t1.Text = rf.minValue.ToString();
                    t2.Text = rf.maxValue.ToString();
                }


                t1.LostFocus += (s, e) =>
                {
                    float.TryParse(t1.Text, out float v1);
                    float.TryParse(t2.Text, out float v2);
                    if(v1 >= v2)
                    {
                        v1= v2-0.1f;
                    }
                    rf.minValue = v1;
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
                    rf.maxValue = v2;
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
            else if(ba != null)
            { 
                if (ba.TargetType == null || string.IsNullOrWhiteSpace(ba.MethodName) || !(ba.TargetType.IsAbstract && ba.TargetType.IsSealed)  )
                {
                    return base.CreateControl(pi, options);
                }
                Button btn = new Button(); 
                MethodInfo mif = null; 
             
                foreach (MethodInfo method in ba.TargetType.GetMethods())
                {
                    if (method.Name == ba.MethodName)
                    {
                        mif = method;
                    }
                }
           
                btn.Content = ba.Name;
                btn.Click += (s, e) =>
                {
                    if (mif == null)
                    {
                        MessageBox.Show($"未能找到对应的方法调用'{ba.TargetType}'.'{ba.MethodName}'");
                        return;
                    }
                    Task.Run(() =>
                    {
                        try
                        { 
                            Application.Current.Dispatcher.BeginInvoke(new Action(() =>
                            {
                                btn.IsEnabled = false;
                            }));

                            var result = mif.Invoke(null, null);
                            if (result.GetType() == typeof(bool))
                            {
                                MessageBox.Show($"调用结果:{((bool)result ? "成功" : "失败")}");
                            }
                            else
                            {
                                MessageBox.Show($"目前只对布尔类型进行赋值,目标类型'{result}'");
                            }
                            Application.Current.Dispatcher.BeginInvoke(new Action(() =>
                            {
                                btn.IsEnabled = true;
                            }));
                        }
                        catch (Exception ex)
                        {
                            MessageBox.Show($"错误:{ex.GetExceptionString()}");
                        }
                      
                    });
                };
                Grid sp = new Grid();
                sp.ColumnDefinitions.Add(new System.Windows.Controls.ColumnDefinition());
                sp.ColumnDefinitions.Add(new System.Windows.Controls.ColumnDefinition());
                
                var c = base.CreateControl(pi, options);
                c.SetValue(Grid.ColumnProperty, 0);
                btn.SetValue(Grid.ColumnProperty, 1);
                btn.HorizontalAlignment = HorizontalAlignment.Center;
                sp.Children.Add(c); 
                sp.Children.Add(btn);
                return sp;
            }
            return base.CreateControl(pi, options);
        }


        private FrameworkElement CreateComboBox(PropertyItem pi , object[] items)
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
                if(value == null)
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
    [System.Serializable]
    public class RangedFloat
    {
        public float minValue;
        public float maxValue;
        public RangedFloat()
        {
            this.minValue = 0;
            this.maxValue = 0;
        }
        public RangedFloat(float minValue, float maxValue)
        {
            this.minValue = minValue;
            this.maxValue = maxValue;
        }

        /// <summary> 判断进入的值是否在区间内 </summary>
        public bool IsInRange(float value) => value >= minValue && value <= maxValue;
    }
    public static class PropertyItemExtension
    {
        public static object GetValue(this PropertyItem pi)
        {
            return pi.BaseValue.GetType().GetProperty(pi.PropertyInfo.Name).GetValue(pi.BaseValue);
        }
        public static object GetValueInstance(this PropertyItem pi)
        {
            return pi.GetValue()?? Activator.CreateInstance(pi.ActualPropertyType);
        }
        public static void SetValue(this PropertyItem pi, object value)
        {
            pi.BaseValue.GetType().GetProperty(pi.PropertyInfo.Name).SetValue(pi.BaseValue, value);
        }

    }
}
