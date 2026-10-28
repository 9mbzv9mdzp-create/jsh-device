using JSH.Device.Configs;
using JSH.Device.Configs.OCVConfig;
using JSH.Device.Controls;
using JSH.Device.Properties;
using JSH.Device.SysEventArgs;
using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.IO;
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
using Utility;
using static System.Windows.Forms.VisualStyles.VisualStyleElement.StartPanel;
using Path = System.IO.Path;

namespace JSH.Device.View.InternalView
{
    public class DeviceConfigData
    {
        public ConfigBase Config { get; set; } = new HandleOCVConfig()
        {
             BatteryCodeLength = 10,
        };
        public string FilePath { get; set; }
    }
    /// <summary>
    /// DeviceConfigView.xaml 的交互逻辑
    /// </summary>
    public partial class DeviceConfigView : VMControl,IAutoInjectTransient
    {
        private DeviceConfigData data =new DeviceConfigData(); 
        public DeviceConfigData Data { get => data; set => SetProperty(ref data,value); }
        public DeviceConfigView() : base()
        {
            InitializeComponent();
            Loaded += (s, e) =>
            {
                if (!(Tag is DeviceConfigData data))
                {
                    ShowError("加载失败,传入的DataContext不是 `DeviceConfigData`");
                    return;
                }
                if (data.Config == null)
                {
                    ShowError("加载失败,传入空的配置对象");
                    return;
                }
          
                data.Config = JsonHelper.ReadJson<ConfigBase>(data.FilePath);
                Data = data; 

            };

            BackCommand = new JSH.Device.ViewModel.RelayCommand(Back);
            OnPropertyChanged("BackCommand");
        }
        private  void Back(object obj)
        {
            try
            {
                if (JsonHelper.CheckSameObject(Data.Config, Data.FilePath))
                {
                    GlobalPara.ShowSnackbar("提示", "参数未做更改", false);
                    return;
                }
                var dialog = MessageBox.Show("请确认保存", "提示", MessageBoxButton.YesNo, MessageBoxImage.Warning);
                if (dialog == MessageBoxResult.Yes)
                {
                    string userInfo = string.Empty;
                    var old = JsonHelper.ReadJson<ConfigBase>(Data.FilePath);
                    var diffs = Utility.Extensions.ObjectComparer.CompareObjects(old, Data.Config);

                    StringBuilder sb = new StringBuilder();
                    foreach (var difference in diffs)
                    {
                        sb.AppendLine($"操作内容：修改了[{difference.PropertyName}]--修改前:[{difference.OldValue}] 修改后:[{difference.NewValue}]");
                    }
                    BackConfig(Data.FilePath);
                    JsonHelper.WriteJson(Data.Config, Data.FilePath);
                    GlobalPara.ShowSnackbar("提示", $"保存参数成功\r\n{sb}", true);
                    //当配置文件保存成功后，通知所有的订阅者
                    GlobalPara.EventManager.Fire(this, OnConfigChangedEventArgs.Create(Data.Config));
                }
            }
            catch (Exception ex)
            {
                GlobalPara.ShowSnackbar("提示", $"保存参数失败{ex.GetExceptionString()}", false);
            }
            finally
            {
                GlobalPara.NagigateBack?.Invoke();
            }
            
        }

        private void BackConfig(string filePath)
        {
            string directory = Path.GetDirectoryName(filePath);
            string fileName = Path.GetFileNameWithoutExtension(filePath);

            // 创建备份文件夹
            string backupFolder = Path.Combine(directory, fileName+"_Back");
            if (!Directory.Exists(backupFolder))
            {
                Directory.CreateDirectory(backupFolder);
            }

            // 创建备份文件路径
            string timestamp = DateTime.Now.ToString("yyyyMMddHHmmss");
            string backupFilePath = Path.Combine(backupFolder, $"{fileName}_{timestamp}.json");

            // 直接复制当前文件到备份文件
            if (File.Exists(filePath))
            {
                File.Copy(filePath, backupFilePath, overwrite: true);
            }

        }
    } 
}
