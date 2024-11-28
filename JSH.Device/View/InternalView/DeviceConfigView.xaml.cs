using JSH.Device.Configs;
using JSH.Device.Controls;
using JSH.Device.Properties;
using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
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
using Path = System.IO.Path;

namespace JSH.Device.View.InternalView
{
    public class DeviceConfigData
    {
        public ConfigBase Config { get; set; }
        public string FilePath { get; set; }
    }
    /// <summary>
    /// DeviceConfigView.xaml 的交互逻辑
    /// </summary>
    public partial class DeviceConfigView : VMControl,IAutoInjectTransient
    {
        private DeviceConfigData data; 
        public DeviceConfigData Data { get => data; set => SetProperty(ref data,value); }
        public DeviceConfigView()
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
                Data = data; 

            };
            Unloaded += (s, e) =>
            {
                try
                { 
                    if (JsonHelper.CheckSameObject(Data.Config,Data.FilePath))
                    {
                        GlobalPara.ShowSnackbar("提示", "参数未做更改");
                        return;
                    }
                    BackConfig(Data.FilePath); 
                    JsonHelper.WriteJson(Data.Config, Data.FilePath);
                    GlobalPara.ShowSnackbar("提示", "保存参数成功"); 
                }
                catch (Exception ex)
                {
                    GlobalPara.ShowSnackbar("提示", $"保存参数失败{ex.GetExceptionString()}"); 
                }
            };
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
