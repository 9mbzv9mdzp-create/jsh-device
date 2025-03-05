using DataBase.Entity;
using JSH.Device.Controls;
using System;
using System.Collections.Generic;
using System.ComponentModel;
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

namespace JSH.Device.View.InternalView
{
    /// <summary>
    /// AddUserView.xaml 的交互逻辑
    /// </summary>
    public partial class AddUserView : Window
    { 
        public AddUserView()
        {
            InitializeComponent();
            BingRoleData();
        }
         
        void BingRoleData()
        {
            var roles = GlobalPara.BaseDA.GetRoles();
            roles.ForEach(role =>
            {
                txtSuSRID.Items.Add(new ComboBoxItem() { Content = role.srName, Tag = role.ID });
            });
        }
        private void AddButton_Click(object sender, RoutedEventArgs e)
        {
            if (txtSuCardNum.Text == "" || txtSuName.Text == "" || txtSuAccountNum.Text == "" || txtSuPwd.Password == "" || txtSuCmPwd.Password=="")
            {
                GlobalPara.ShowSnackbar("提示", "请输入完整信息", false);
                return;
            }
            if (txtSuPwd.Password!= txtSuCmPwd.Password)
            {
                GlobalPara.ShowSnackbar("提示", "两次密码不一致", false);
                return;
            }
            if (txtSuPwd.Password.Length < 6)
            {
                GlobalPara.ShowSnackbar("提示", "密码长度不能小于6位", false);
                return;
            }
            if (GlobalPara.BaseDA.GetUser_AccountNum(txtSuAccountNum.Text)!=null)
            {
                GlobalPara.ShowSnackbar("提示", "已存在此账号", false);
                return;
            }
            if (GlobalPara.BaseDA.GetUser_suCardNum(txtSuCardNum.Text) != null)
            {
                GlobalPara.ShowSnackbar("提示", "已存在此卡号", false);
                return;
            }
            MD5 md5 = MD5.Create();
            string pwdmd5= BitConverter.ToString(md5.ComputeHash(Encoding.UTF8.GetBytes(txtSuCardNum.Text + txtSuAccountNum.Text + txtSuPwd.Password))).Replace("-", null).ToLower();
            ComboBoxItem selectedItem = (ComboBoxItem)txtSuSRID.SelectedItem;
            if (GlobalPara.BaseDA.AddUser(new sys_user()
            {
                suCardNum= txtSuCardNum.Text,
                suName= txtSuName.Text,
                suSRID=int.Parse( selectedItem.Tag.ToString()),
                suAccountNum= txtSuAccountNum.Text,
                suPwd= pwdmd5,
                suBriefIntroduction= txtSuBriefIntroduction.Text 
            }))
            {
                 GlobalPara.ShowSnackbar("提示", $"添加[{txtSuName.Text}]成功", true);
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
