using Controls;
using DataBase.Entity;
using JSH.Device.Configs;
using Newtonsoft.Json;
using PropertyTools.DataAnnotations;
using PropertyTools.Wpf;
using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Linq;
using System.Reflection;
using System.Security.Cryptography;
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
using Utility.Extensions;
using Wpf.Ui.Controls;

namespace JSH.Device.View.InternalView
{
    /// <summary>
    /// AddRoleView.xaml 的交互逻辑
    /// </summary>
    public partial class AddRoleView : Window
    {
        public AddRoleView()
        {
            InitializeComponent();
            Loaded += (s, e) =>
            {
                Roles = GetAllViewRoles();
                DataContext = this;
            };
            
        }


        public List<UserRole> Roles { get; set; } = new List<UserRole>()
        {
            new UserRole()
            {
                RoleCode ="添加用户",
                IsRole = true,
            },
            new UserRole()
            {
                RoleCode = "系统配置",
                IsRole= true,
            }
        };
        private void AddButton_Click(object sender, RoutedEventArgs e)
        {
            if (txtsrName.Text == "" || txtsrBriefIntroduction.Text == "")
            {
                GlobalPara.ShowSnackbar("提示", "请输入完整信息",false);
                return;
            }  
            if (GlobalPara.BaseDA.GetRole(txtsrName.Text) != null)
            {
                GlobalPara.ShowSnackbar("提示", "已存在此角色", false);
                return;
            }  
            ComboBoxItem selectedItem = (ComboBoxItem)ComsrJurisdiction.SelectedItem;
            if (GlobalPara.BaseDA.AddRole(new sys_role()
            { 
                srJurisdiction = selectedItem.Content.ToString(), 
                srName= txtsrName.Text,
                srBriefIntroduction = txtsrBriefIntroduction.Text,
                srRoleDetail = JsonConvert.SerializeObject(Roles),
            }))
            {
                GlobalPara.ShowSnackbar("提示", $"添加成功[{txtsrName.Text}]", true);
                this.Close();
            }
            else
            {
                GlobalPara.ShowSnackbar("提示", "添加失败", false);
            }
        }
        private void CancelButton_Click(object sender, RoutedEventArgs e)
        {
            this.Close();
        }

        public static List<UserRole> GetAllViewRoles()
        {
            if (!(Application.Current.MainWindow is MainWindow main))
            {
                return new List<UserRole>();
            }
            List<UserRole> allRole = new List<UserRole>();
            List<Type> loseViewTypes = new List<Type>();
            foreach (var item in main.Nv.MenuItems)
            {
                if (!(item is NavigationViewItem nvi))
                    continue;
                if (nvi.Visibility == Visibility.Collapsed)
                {
                    loseViewTypes.Add(nvi.TargetPageType);
                    continue;
                }
                var target = GlobalPara.Config.MenuList.Split(',').Where(a => a == nvi.TargetPageTag).FirstOrDefault();
                if (target == null)
                    continue;
                var type = nvi.TargetPageType;
                var instace = App.Resolve(type); 
                if (instace is FrameworkElement fe)
                { 
                    CollectRecursive(fe, allRole); 
                }
            }
            //手动执行不在菜单里面的类
            if (App.Resolve(typeof(SettingsView)) is SettingsView sv)
                CollectRecursive(sv, allRole);

            GetRoleProperties<ConfigBase>(allRole, loseViewTypes);

            return allRole;
        }
        public static List<UserRole> GetRoleProperties<TBase>(List<UserRole> result, List<Type> loseViewTypes)
        {
            var baseType = typeof(TBase);
            var assembly = baseType.Assembly;

            var derivedTypes = assembly
                .GetTypes()
                .Where(t =>  baseType.IsAssignableFrom(t));

      

            foreach (var type in derivedTypes)
            {
                if (!type.IsAbstract)
                {
                    var instance = Activator.CreateInstance(type);
                    var vt = type.GetProperty(nameof(ConfigBase.ViewType)).GetValue(instance); 
                    if (loseViewTypes.Contains(vt))
                        continue;
                }
                foreach (var prop in type.GetProperties(BindingFlags.Public | BindingFlags.Instance))
                {
                    var roleAttr = prop.GetCustomAttribute<RoleAttribute>();
                    if (roleAttr != null)
                    {
                        if (!result.Any(a => a.RoleCode == roleAttr.RoleCode))
                            result.Add(new UserRole
                            {
                                RoleCode = roleAttr.RoleCode,
                                IsRole = false
                            });
                    }
                }
            }

            return result;
        }
        private static void CollectRecursive(FrameworkElement fe, List<UserRole> result)
        {
            if (fe == null) return;
            fe.ApplyTemplate();
            fe.UpdateLayout();
            var code = RoleHelper.GetRoleCode(fe);
            if (!string.IsNullOrEmpty(code))
            {
                if(!result.Any(a=> a.RoleCode == code))  
                    result.Add(new UserRole
                    { 
                        RoleCode = code,
                        IsRole = false
                    });
            }
            foreach (var child in LogicalTreeHelper.GetChildren(fe).OfType<FrameworkElement>())
            {
                CollectRecursive(child, result);
            }
        } 
    }
 
}
