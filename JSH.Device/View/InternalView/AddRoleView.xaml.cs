using DataBase.Entity;
using System;
using System.Collections.Generic;
using System.Linq;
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
        }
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
    }
}
