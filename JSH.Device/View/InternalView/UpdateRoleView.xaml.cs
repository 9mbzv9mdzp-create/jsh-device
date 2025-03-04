using DataBase.Entity;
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
using static System.Windows.Forms.VisualStyles.VisualStyleElement.StartPanel;

namespace JSH.Device.View.InternalView
{
    /// <summary>
    /// UpdateRoleView.xaml 的交互逻辑
    /// </summary>
    public partial class UpdateRoleView : Window 
    {
        private sys_role role {  set; get; }
        public sys_role Role
        {
            get => role;
            set
            {

                role = value;
                OnPropertyChanged();
            }
        }
        public event PropertyChangedEventHandler PropertyChanged;
        protected void OnPropertyChanged([CallerMemberName] string propertyName = null)
        {
            PropertyChanged?.Invoke(this, new PropertyChangedEventArgs(propertyName));
        }
        public UpdateRoleView()
        {
            InitializeComponent();
        }
        public UpdateRoleView(sys_role role)
        {
            InitializeComponent();
            txtsrName.Text = role.srName;
            txtsrBriefIntroduction.Text = role.srBriefIntroduction;
            ComsrJurisdiction.SelectedIndex = int.Parse(role.srJurisdiction) - 1;
        }
        private void UpdateButton_Click(object sender, RoutedEventArgs e)
        {
            if (string.IsNullOrEmpty(txtsrName.Text))
            {
                GlobalPara.ShowSnackbar("提示", "角色名称不能为空", false);
                return;
            }
            if (string.IsNullOrEmpty(txtsrBriefIntroduction.Text))
            {
                GlobalPara.ShowSnackbar("提示", "角色简介不能为空", false);
                return;
            } 
            if (GlobalPara.BaseDA.UpdateRole(new sys_role
            {
                ID=role.ID,
                srName = txtsrName.Text,
                srBriefIntroduction = txtsrBriefIntroduction.Text,
                srJurisdiction = ComsrJurisdiction.SelectionBoxItem.ToString() 
            }))
            {
                GlobalPara.ShowSnackbar("提示", "修改成功", false);
                this.Close();
            }else
                GlobalPara.ShowSnackbar("提示", "修改失败", false);
        }
        private void CancelButton_Click(object sender, RoutedEventArgs e)
        {
            this.Close();
        }
    }
}
