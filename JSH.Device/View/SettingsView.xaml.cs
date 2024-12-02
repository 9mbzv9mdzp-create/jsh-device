using Controls;
using DataBase.Entity;
using JSH.Device.Controls;
using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Linq;
using System.Runtime.CompilerServices;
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

namespace JSH.Device.View
{
    /// <summary>
    /// SettingsView.xaml 的交互逻辑
    /// </summary>
    public partial class SettingsView : Controls.VMControl,IAutoInjectInstance
    {

        private SystemConfig systemConfig;
        public bool changed;
        public List<UserInfo> userList;
        public List<sys_role> roleList;
        public SystemConfig SystemConfig
        {
            get => InDesignMode ? systemConfig : systemConfig = GlobalPara.Config; set
            {
                SetProperty(ref systemConfig, value);
            }
        }

        public SettingsView() : base()
        {
            InitializeComponent();

            AddHandler(UIElement.LostFocusEvent, new RoutedEventHandler(OnLostFocus), true);

            IsVisibleChanged += SettingsView_IsVisibleChanged;
            if (InDesignMode)
            {
                systemConfig = new SystemConfig();
            }
            BindUserdata();
            BindRoledata();

        }

        private void SettingsView_IsVisibleChanged(object sender, DependencyPropertyChangedEventArgs e)
        {
            if (!IsVisible)
            {
                GlobalPara.ShowSnackbar("提示", "保存成功！");
                changed = false;
            }
        }

        void OnLostFocus(object sender, RoutedEventArgs e)
        {
            if (!IsVisible) return;
            GlobalPara.Config = systemConfig;
            changed = true;
        }
        void BindUserdata()
        {
            userList = GlobalPara.SysDA.GetUsers();
            UserListDataGrid.ItemsSource = userList;
        }
        void BindRoledata()
        {
            roleList = GlobalPara.SysDA.GetRoles();
            RoleListDataGrid.ItemsSource = roleList;
        }

        private void AddUserButton_Click(object sender, RoutedEventArgs e)
        {
            MessageBox.Show("添加用户");
        }
        private void DeleteUserButton_Click(object sender, RoutedEventArgs e)
        {
            MessageBox.Show("删除用户");
        }
        private void EditUserButton_Click(object sender, RoutedEventArgs e)
        {
            MessageBox.Show("编辑用户");
        }
        private void AddRoleButton_Click(object sender, RoutedEventArgs e)
        {
            MessageBox.Show("添加角色");
        }
        private void DeleteRoleButton_Click(object sender, RoutedEventArgs e)
        {
            MessageBox.Show("删除角色");
        }
        private void EditRoleButton_Click(object sender, RoutedEventArgs e)
        {
            MessageBox.Show("编辑角色");
        }
    }
}
