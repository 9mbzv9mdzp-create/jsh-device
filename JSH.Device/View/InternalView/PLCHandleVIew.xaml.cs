using Communication;
using Communication.PLC;
using DataBase.Entity;
using JSH.Device.Controls;
using JSH.Device.ViewModel;
using System;
using System.Collections.Generic;
using System.Collections.ObjectModel;
using System.Linq;
using System.Runtime.CompilerServices;
using System.Text;
using System.Threading;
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
using Utility.Extensions;

namespace JSH.Device.View.InternalView
{
    public class PLCHandleData
    {
        public PLCBase PLC { get; set; }
        public List<wcs_screen_config> ScreenConfigs { get; set; }
       
    }
    /// <summary>
    /// PLCHandleVIew.xaml 的交互逻辑
    /// </summary>
    public partial class PLCHandleVIew : VMControl, IAutoInjectTransient
    {     
        public class HandSignalItem : ViewModelBase
        {
            public HandSignalItem(wcs_screen_config config)
            {
                Config = config;
                Name = config.ControlName;
                Description = config.ControlToolTip;
                SwitchCommand = new RelayCommand(Switch);
                PressCommand = new RelayCommand(Press);
                ReleaseCommand = new RelayCommand(Release);
                WriteCommand = new RelayCommand(Write);
            }
            private string name;
            private string description;
            private bool status;
            private wcs_screen_config config;
            private string writeData;
           
             
            public Action<object> OnSwitch;
             
            public Action<object> OnPress;
            public Action<object> OnRelease;

            public Action<object> OnWrite; 

            public wcs_screen_config Config { get => config; set => SetProperty(ref config,value); }
            public string Name { get => name; set => SetProperty(ref name,value); } 
            public string Description { get => description; set => SetProperty(ref description,value); }
            public bool Status { get => status; set => SetProperty(ref status, value); }
            public string WriteData { get => writeData; set => SetProperty(ref writeData,value); } 

            public ICommand SwitchCommand { get; set; }
            public ICommand PressCommand { get; set; }
            public ICommand ReleaseCommand { get; set; }
            public ICommand WriteCommand { get; set; }

            private void Switch(object value)
            {
                OnSwitch?.Invoke(value);
            }
            private void Press(object value)
            {
                OnPress?.Invoke(value);
            }
            private void Release(object value)
            {
                OnRelease?.Invoke(value);
            }
            private void Write(object value)
            {
                OnWrite?.Invoke(value);
            }
        }
        private PLCHandleData Data;
        private ObservableCollection<HandSignalItem> signalItems;
        private ObservableCollection<HandSignalItem> switchItems;
        private ObservableCollection<HandSignalItem> buttonItems;
        private ObservableCollection<HandSignalItem> writeItems;
        private CancellationTokenSource _cancellationTokenSource;
        public ObservableCollection<HandSignalItem> SignalItems { get => signalItems; set => SetProperty(ref signalItems, value); }
        public ObservableCollection<HandSignalItem> SwitchItems { get => switchItems; set => SetProperty(ref switchItems,value); }
        public ObservableCollection<HandSignalItem> ButtonItems { get => buttonItems; set => SetProperty(ref buttonItems,value); }
        public ObservableCollection<HandSignalItem> WriteItems { get => writeItems; set => SetProperty(ref writeItems, value); }


        public PLCHandleVIew() : base()
        {
            InitializeComponent();
            Loaded += (s, e) =>
            {
                if (!(Tag is PLCHandleData data))
                {
                    ShowError("加载失败,传入的DataContext不是 `PLCHandleData`");
                    return;
                }
                if (data.ScreenConfigs == null)
                {
                    ShowError("加载失败,传入空的配置集合");
                    return;
                }
                if (data.PLC == null)
                {
                    ShowError("加载失败,传入空的PLC对象");
                    return;
                }
                Data = data;
                SignalItems = new ObservableCollection<HandSignalItem>();
                ButtonItems = new ObservableCollection<HandSignalItem>();
                SwitchItems = new ObservableCollection<HandSignalItem>();
                WriteItems = new ObservableCollection<HandSignalItem>();
                foreach (var confg in Data.ScreenConfigs)
                {
                    var signal = new HandSignalItem(confg);

                    if (signal.Config.ControlType == 1)
                    {
                        SignalItems.Add(signal);
                    }
                    if (signal.Config.ControlType == 2)
                    {
                        SignalItems.Add(signal);
                        switchItems.Add(signal);
                        signal.OnSwitch += (dc) =>
                        {
                            if (!(dc is HandSignalItem item))
                            {
                                ShowError($"类型配置错误;{signal.Config.ID}.{signal.Config.ControlName}");
                                return;
                            }
                            var result = Data.PLC.Write(new Communication.WriteFormat() { Address = item.Config.SignalDB, Value = item.Status ? 1 : 0 });
                            ShowMsg($"切换`{signal.Config.SignalDB}`->{(item.Status ? "开启" : "关闭")}{result.IsSuccess.GetBoolString()},{result.Message}");
                        };
                    }
                    if (signal.Config.ControlType == 3)
                    {
                        buttonItems.Add(signal);
                        signal.OnPress += (dc) =>
                        {
                            if (!(dc is HandSignalItem item))
                            {
                                ShowError($"类型配置错误;{signal.Config.ID}.{signal.Config.ControlName}");
                                return;
                            }
                            var result = Data.PLC.Write(new Communication.WriteFormat() { Address = item.Config.SignalDB, Value = 1 });
                            ShowMsg($"按下`{signal.Config.SignalDB}`{result.IsSuccess.GetBoolString()},{result.Message}");
                        };
                        signal.OnRelease += (dc) =>
                        {
                            if (!(dc is HandSignalItem item))
                            {
                                ShowError($"类型配置错误;{signal.Config.ID}.{signal.Config.ControlName}");
                                return;
                            }
                            var result = Data.PLC.Write(new Communication.WriteFormat() { Address = item.Config.SignalDB, Value = 0 });
                            ShowMsg($"抬起`{signal.Config.SignalDB}`{result.IsSuccess.GetBoolString()},{result.Message}");
                        };
                    }
                    if (signal.Config.ControlType == 4)
                    {
                        writeItems.Add(signal);
                        signal.OnWrite += (dc) =>
                        {
                            if (!(dc is HandSignalItem item))
                            {
                                ShowError($"类型配置错误;{signal.Config.ID}.{signal.Config.ControlName}");
                                return;
                            }
                            int.TryParse(item.WriteData, out int value);
                            var result = Data.PLC.Write(new Communication.WriteFormat() { Address = item.Config.SignalDB, Value = value });
                            ShowMsg($"写入`{value}`->{item.Config.SignalDB}-{result.IsSuccess.GetBoolString()},{result.Message}");
                        };
                    }
                }
                _cancellationTokenSource = new CancellationTokenSource();
                var token = _cancellationTokenSource.Token;
                Task.Run(async () =>
                {
                    while (true)
                    {
                         try
                        {
                            Read(SignalItems);
                            Read(SwitchItems);
                            Read(ButtonItems);
                            Read(WriteItems);
                        }
                        catch (Exception ex)
                        {
                            ShowError($"读取PLC错误：{ex.GetExceptionString()}");
                        }

                        await Task.Delay(300);
                    }
                }, token);

                ShowMsg("加载成功");
            };
            Unloaded += (s, e) =>
            {
                _cancellationTokenSource?.Cancel();
                _cancellationTokenSource?.Dispose();
            };

            if (InDesignMode)
            {
                SignalItems = new ObservableCollection<HandSignalItem>()
            {
                new HandSignalItem(new wcs_screen_config(){ControlName="类型1" ,ControlType =1} ) { Description="这是急停按钮", Status = true },
            };
                SwitchItems = new ObservableCollection<HandSignalItem>()
            {
                new HandSignalItem(new wcs_screen_config(){ControlName="类型2",ControlType =2}) { Description="这是急停按钮", Status = false },
                new HandSignalItem(new wcs_screen_config(){ControlName="类型2", ControlType = 2}) { Description="这是急停按钮", Status = true },
            };
                ButtonItems = new ObservableCollection<HandSignalItem>()
            {

                new HandSignalItem(new wcs_screen_config(){ControlName="类型3",ControlType =3}) { Description="这是急停按钮", Status = false },
                new HandSignalItem(new wcs_screen_config(){ControlName="类型3", ControlType = 3}) { Description="这是急停按钮", Status = true },
                new HandSignalItem(new wcs_screen_config(){ControlName="类型3", ControlType = 3}) { Description="这是急停按钮", Status = true },
                new HandSignalItem(new wcs_screen_config(){ControlName="类型3", ControlType = 3}) { Description="这是急停按钮", Status = true },
            };
                WriteItems = new ObservableCollection<HandSignalItem>()
            {
                new HandSignalItem(new wcs_screen_config(){ControlName="类型4",ControlType =4}) { Description="这是急停按钮", Status = false },
                new HandSignalItem(new wcs_screen_config(){ControlName="类型4", ControlType = 4}) { Description="这是急停按钮", Status = true },
            };
            }
        }
        
  
 
        
        private void Read(ObservableCollection<HandSignalItem> signalItems)
        {
            if (Data.PLC == null)
            {
                ShowError("PLC对象为空！");
                return;
            }
            foreach (var item in signalItems)
            {
                AddressType at = AddressType.Byte;
                if (item.Config.DataType.ToLower().Contains("byte"))
                {
                    at = AddressType.Byte;
                }
                else if (item.Config.DataType.ToLower().Contains("short"))
                {
                    at = AddressType.Int16;
                }
                else if (item.Config.DataType.ToLower().Contains("float"))
                {
                    at = AddressType.Single;
                }
                else if (item.Config.DataType.ToLower().Contains("bool"))
                {
                    at = AddressType.Boolean;
                }
                else
                {
                    at = AddressType.Byte;
                }

                if (item.Config.ControlType == 1)
                {
                    if (Data.PLC == null) continue;
                    var read = Data.PLC.Read(new ReadFormat() { Address = item.Config.SignalDB, TypeCode = at });
                    if (!read.IsSuccess) continue;
                    if (at == AddressType.Boolean)
                    {
                        item.Status = (bool)read.Result;
                    }
                    else
                    {
                        item.Status = Convert.ToBoolean(read.Result);
                    }
                }

                else if (item.Config.ControlType == 2 )
                {
                    if (Data.PLC == null) continue;
                    var read = Data.PLC.Read(new ReadFormat() { Address = item.Config.SignalDB, TypeCode = at });
                    if (!read.IsSuccess) continue;
                    item.WriteData = read.Result.ToString();
                    item.Status = item.WriteData == "1";
                } 
                else if (item.Config.ControlType == 4 && string.IsNullOrWhiteSpace(item.WriteData))
                {
                    if (Data.PLC == null) continue;
                    var read = Data.PLC.Read(new ReadFormat() { Address = item.Config.SignalDB, TypeCode = at });
                    if (!read.IsSuccess) continue;
                    item.WriteData = read.Result.ToString();
                }
            }
        }
    }
}
