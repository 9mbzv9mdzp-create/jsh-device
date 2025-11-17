using ClosedXML.Excel;
using Controls;
using DataBase.Entity;
using JSH.Device.Controls;
using JSH.Device.Properties;
using JSH.Device.View.InternalView;
using Microsoft.Win32;
using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Data;
using System.Globalization;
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
            if (InDesignMode) return;
            AddHandler(UIElement.LostFocusEvent, new RoutedEventHandler(OnLostFocus), true);
            PreviewMouseDown += (s, e) =>
            {
                if (GlobalPara.TimeoutAutoNav())
                {
                    e.Handled = true;
                }
            };
            IsVisibleChanged += SettingsView_IsVisibleChanged;
            if (InDesignMode)
            {
                systemConfig = new SystemConfig();
            }
            BindUserdata();
            BindRoledata(); 
            foreach (var item in CmbLang.Items)
            {
                if (item is ComboBoxItem cmbi && cmbi.Tag?.ToString() == systemConfig.LangSelected)
                {
                    CmbLang.SelectedItem = cmbi;
                }
            }
            CmbLang.SelectionChanged += CmbLang_SelectionChanged;
          
        }

        private void CmbLang_SelectionChanged(object sender, SelectionChangedEventArgs e)
        {
            if(!(sender is ComboBox cmb)) return;
            if (!(cmb.SelectedItem is ComboBoxItem cmbi)) return;
            systemConfig.LangSelected = cmbi.Tag.ToString();
            var temp = ptDB.SelectedObject;
            ptDB.SelectedObject = null;
            GlobalPara.LanguageManager.ChangeLanguage(new CultureInfo(cmbi.Tag.ToString())); 
            ptDB.SelectedObject = temp;
        }

        private void SettingsView_IsVisibleChanged(object sender, DependencyPropertyChangedEventArgs e)
        {
            if (!IsVisible)
            {
                ((MainWindow)Application.Current.MainWindow).TitleBar.Title = systemConfig.SystemName;
                GlobalPara.ShowSnackbar("提示", "保存成功，重启生效！", false);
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
            userList = GlobalPara.BaseDA.GetUsers();
            UserListDataGrid.ItemsSource = userList;
        }
        void BindRoledata()
        {
            roleList = GlobalPara.BaseDA.GetRoles();
            RoleListDataGrid.ItemsSource = roleList;
        }

        private void AddUserButton_Click(object sender, RoutedEventArgs e)
        { 
            if (MainWindow.Jurisdiction > 2)
            {
                GlobalPara.ShowSnackbar("提示", "非管理员无法添加用户！", false);
                return;
            }
            AddUserView addUser = new AddUserView();
            addUser.Owner = Application.Current.MainWindow;
            bool? result = addUser.ShowDialog();
            if (result == false)
            {
                BindUserdata();
            }
        }
        private void DeleteUserButton_Click(object sender, RoutedEventArgs e)
        { 
            if (MainWindow.Jurisdiction > 2)
            {
                GlobalPara.ShowSnackbar("提示", "非管理员无法删除用户！", false);
                return;
            }
            if (MessageBox.Show("是否删除该用户？", "提示", MessageBoxButton.YesNo) == MessageBoxResult.No)
            {
                return;
            }
            Button clickedButton = sender as Button;
            sys_user user = clickedButton.DataContext as sys_user;
            if (GlobalPara.BaseDA.DeleteUser(user.suAccountNum))
            {
                GlobalPara.ShowSnackbar("提示", "删除成功！", false);
            }
            else
                GlobalPara.ShowSnackbar("提示", "删除失败！", false);
            BindUserdata();
        }
        private void EditUserButton_Click(object sender, RoutedEventArgs e)
        {
            Button clickedButton = sender as Button;
            sys_user user = clickedButton.DataContext as sys_user; 
            MainWindow mainWindow = (MainWindow)Application.Current.MainWindow; 
            if (user.suName == mainWindow.UserName)
            {
                user.suSRID = GlobalPara.BaseDA.GetUser_AccountNum(user.suAccountNum).suSRID;
                UpdateUserView updateUserView = new UpdateUserView(user);
                updateUserView.Owner = Application.Current.MainWindow;
                updateUserView.User = user;
                bool? result = updateUserView.ShowDialog();
                if (result == false)
                {
                    BindUserdata();
                }
            }
            else
            { 
                if (MainWindow.Jurisdiction > 2)
                {
                    GlobalPara.ShowSnackbar("提示", "非管理员无法编辑其他用户！", false);
                    return;
                }
                user.suSRID = GlobalPara.BaseDA.GetUser_AccountNum(user.suAccountNum).suSRID;
                UpdateUserView updateUserView = new UpdateUserView(user);
                updateUserView.Owner = Application.Current.MainWindow;
                updateUserView.User = user;
                bool? result = updateUserView.ShowDialog();
                if (result == false)
                {
                    BindUserdata();
                }
            }
        }
        private void AddRoleButton_Click(object sender, RoutedEventArgs e)
        { 
            if (MainWindow.Jurisdiction > 2)
            {
                GlobalPara.ShowSnackbar("提示", "非管理员无法添加角色！", false);
                return;
            }
            AddRoleView addRole = new AddRoleView();
            addRole.Owner = Application.Current.MainWindow;
            bool? result = addRole.ShowDialog();
            if (result == false)
            {
                BindRoledata();
            }
        }
        private void DeleteRoleButton_Click(object sender, RoutedEventArgs e)
        {
            if (MainWindow.Jurisdiction > 2)
            {
                GlobalPara.ShowSnackbar("提示", "非管理员无法删除角色！", false);
                return;
            }
            if (MessageBox.Show("是否删除该角色？", "提示", MessageBoxButton.YesNo) == MessageBoxResult.No)
            {
                return;
            }
            Button clickedButton = sender as Button;
            sys_role role = clickedButton.DataContext as sys_role;
            if (GlobalPara.BaseDA.DeleteRole(role.ID))
            {
                GlobalPara.ShowSnackbar("提示", "删除成功！", false);
            }
            else
                GlobalPara.ShowSnackbar("提示", "删除失败！", false);
            BindRoledata();
        }
        private void EditRoleButton_Click(object sender, RoutedEventArgs e)
        {
            if (MainWindow.Jurisdiction > 2)
            {
                GlobalPara.ShowSnackbar("提示", "非管理员无法编辑角色！", false);
                return;
            }
            Button clickedButton = sender as Button;
            sys_role role = clickedButton.DataContext as sys_role;
            UpdateRoleView updateRoleView = new UpdateRoleView(role);
            updateRoleView.Owner = Application.Current.MainWindow;
            updateRoleView.Role = role;
            bool? result = updateRoleView.ShowDialog();
            if (result == false)
            {
                BindRoledata();
            }
        }
        /// <summary>
        /// 导出用户权限
        /// </summary>
        /// <param name="sender"></param>
        /// <param name="e"></param>
        private void btnExport_Click(object sender, RoutedEventArgs e)
        {
            if (MainWindow.Jurisdiction > 2)
            {
                GlobalPara.ShowSnackbar("提示", "非管理员无法导出！", false);
                return;
            }
            var dt = GetUsers();
            var saveDialog = new SaveFileDialog
            {
                Filter = "Excel文件 (*.xlsx)|*.xlsx",
                Title = "保存Excel文件"
            };

            if (saveDialog.ShowDialog() == true)
            {
                ExportToExcel(dt, saveDialog.FileName);
                GlobalPara.ShowSnackbar("提示", "导出成功！", true);
            }
        }
        private DataTable GetUsers()
        {
            return GlobalPara.BaseDA.getUsers();
        }
        public void ExportToExcel(DataTable data, string filePath)
        {
            using (var workbook = new XLWorkbook())
            {
                var worksheet = workbook.Worksheets.Add("Data");
                worksheet.Cell(1, 1).InsertTable(data);
                workbook.SaveAs(filePath);
            }
            GlobalPara.ShowSnackbar("提示", "导出成功", false);
        }

        private void btnImport_Click(object sender, RoutedEventArgs e)
        {
            // 权限检查（根据实际需求调整权限等级）
            if (MainWindow.Jurisdiction > 2)
            {
                GlobalPara.ShowSnackbar("提示", "非管理员无法导入！", false);
                return;
            }

            var openDialog = new OpenFileDialog
            {
                Filter = "Excel文件 (*.xlsx;*.xls)|*.xlsx;*.xls",
                Title = "选择要导入的Excel文件"
            };

            if (openDialog.ShowDialog() == true)
            {
                try
                {
                    var importedData = ImportFromExcel(openDialog.FileName);
                    int successCount = SaveToDatabase(importedData);
                    if (successCount > 0)
                    {
                        BindUserdata();
                        GlobalPara.ShowSnackbar("提示", $"成功导入 {successCount} 条数据", false);
                    }
                    else
                        GlobalPara.ShowSnackbar("错误", $"导入失败,导入数据为0,请检查数据来源", false);
                }
                catch (Exception ex)
                {
                    GlobalPara.ShowSnackbar("错误", $"导入失败：{ex.Message}", false);
                }
            }
        }

        private DataTable ImportFromExcel(string filePath)
        {
            using (var workbook = new XLWorkbook(filePath))
            {
                var worksheet = workbook.Worksheet(1);
                var dataTable = new DataTable();

                // 读取表头
                foreach (var cell in worksheet.Row(1).Cells())
                {
                    dataTable.Columns.Add(cell.Value.ToString());
                }

                // 读取数据行
                foreach (var row in worksheet.RowsUsed().Skip(1))
                {
                    var dataRow = dataTable.NewRow();
                    for (int i = 0; i < dataTable.Columns.Count; i++)
                    {
                        dataRow[i] = row.Cell(i + 1).Value;
                    }
                    dataTable.Rows.Add(dataRow);
                }

                return dataTable;
            }
        }
        private int SaveToDatabase(DataTable data)
        {
            int successCount = 0;
            try
            {
                List<sys_user> UserToInsert = new List<sys_user>();
                List<string> ExistCardNum = new List<string>();
                List<string> CardNumsAll = new List<string>();

                foreach (DataRow item in data.Rows)
                {
                    CardNumsAll.Add(item["suCardNum"].ToString());
                }

                ExistCardNum = GlobalPara.BaseDA.GetUser_suCardNum(CardNumsAll);

                foreach (DataRow row in data.Rows)
                {
                    string CardNums = row["suCardNum"].ToString();
                    if (ExistCardNum.Contains(CardNums))
                    {
                        continue;
                    }
                    var user = new sys_user
                    {
                        ID = Convert.ToInt32(row["ID"]),
                        suCardNum = row["suCardNum"].ToString(),
                        suSRID = Convert.ToInt32(row["suSRID"]),
                        suAccountNum = row["suAccountNum"].ToString(),
                        suName = row["suName"].ToString(),
                        suPwd = row["suPwd"].ToString(),
                        suBriefIntroduction = row.IsNull("suBriefIntroduction") ? string.Empty : row["suBriefIntroduction"].ToString()
                    };
                    UserToInsert.Add(user);
                }
                if (UserToInsert.Count > 0)
                {
                    successCount = GlobalPara.BaseDA.InsertUser(UserToInsert);
                }

            }
            catch (Exception ex)
            {
                GlobalPara.ShowSnackbar("错误", $"导入失败：{ex.Message}", false);
                return 0;

            }

            return successCount;
        }
    }
}
