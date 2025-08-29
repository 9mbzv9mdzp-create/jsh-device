using DataBase.Entity;
using Newtonsoft.Json;
using PropertyTools.Wpf;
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
    public partial class UpdateRoleView : Window ,INotifyPropertyChanged
    {
        private List<UserRole> roles;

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

        public List<UserRole> Roles { get => roles; set { roles = value; OnPropertyChanged(); } }
        public UpdateRoleView()
        {
            InitializeComponent();
        }
        public UpdateRoleView(sys_role role)
        {
            InitializeComponent();
            DataContext = this;
            txtsrName.Text = role.srName;
            txtsrBriefIntroduction.Text = role.srBriefIntroduction;
            ComsrJurisdiction.SelectedIndex = int.Parse(role.srJurisdiction) - 1;
            if (!string.IsNullOrEmpty(role.srRoleDetail))
            { 
                var rs = JsonConvert.DeserializeObject<List<UserRole>>(role.srRoleDetail);
                if (rs != null && rs.Any())
                {
                    var allRoles = AddRoleView.GetAllViewRoles();
                    if(allRoles.Count != rs.Count)
                    {
                        //筛选出，已保存权限中已经废除的权限
                        var codeTemp = allRoles.Select(a => a.RoleCode).Except(rs.Select(a=> a.RoleCode));
                        foreach (var item in codeTemp)
                        {
                            var exCode = rs.FirstOrDefault(a => a.RoleCode == item);
                            if (exCode!= null)
                            {
                                rs.Remove(exCode);
                            }
                        }
                        //添加已经保存权限中未添加的权限
                        foreach (var item in allRoles)
                        {
                            if (!rs.Any(a=> a.RoleCode == item.RoleCode))
                            {
                                rs.Add(item);
                            }
                          
                        } 
                    }
                    Roles = rs;
                }
            }
     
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
                srJurisdiction = ComsrJurisdiction.SelectionBoxItem.ToString(),
                srRoleDetail = JsonConvert.SerializeObject(Roles),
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
