using Communication.Configs;
using Communication.Interface;
using Communication.SerialPortm;
using Communication.TCP;
using JSH.Device.Configs.OCVConfig;
using JSH.Device.Controls;
using JSH.Device.Tools.CodeReader;
using System;
using System.Collections.Generic;
using System.Collections.ObjectModel;
using System.IO;
using System.IO.Ports;
using System.Linq;
using System.Text;
using System.Threading;
using System.Threading.Tasks;
using System.Windows;
using System.Windows.Controls;
using System.Windows.Data;
using System.Windows.Documents;
using System.Windows.Input;
using System.Windows.Interop;
using System.Windows.Media;
using System.Windows.Media.Imaging;
using System.Windows.Navigation;
using System.Windows.Shapes;
using Utility;
using Wpf.Ui.Controls;

namespace JSH.Device.View
{
     public abstract class A
    {
        public string Name { get; set; } = "Base";
    }
    public  class B : A {

        public int Age { get; set; } = 17;
    }
    public  class C : A
    {
        public int Sex { get; set; } = 2;
    }
    public class  Data
    {
        public string 无所谓 { get; set; }
        public A AProperty { get; set; }
    }
    /// <summary>
    /// HandleOVCView.xaml 的交互逻辑
    /// </summary>
    public partial class HandleOVCView : DeviceControl
    {
        #region 字段
        private  readonly string ConfigPath = Directory.GetCurrentDirectory() + @"\JSH_HandleOVC.json";
        #endregion

        public Data Data 
        { 
            get=> JsonHelper.ReadJson<Data>(ConfigPath,true); 
            set=> JsonHelper.WriteJson(value, ConfigPath);      
        }

        #region 属性
        public float EnvTemperature { get; set; }

        public HandleOCVConfig Config 
        { 
            get;
            set;
        }  
        #endregion

        protected BarcodeReader BarcodeReader { get; set; }
  
        public HandleOVCView() : base()
        {
            InitializeComponent();
            PreviewMouseDown += (s, e) =>
            {
                if (GlobalPara.TimeoutAutoNav())
                {
                    e.Handled = true;
                }
            };
            pt.LostFocus += (s, e) =>
            {
                Data = pt.SelectedObject as Data;
            };

            //每次页面加载都会调用
            Loaded += (s, e) =>
            {
                //加载时都重写读取一次配置文件
                Config = JsonHelper.ReadJson<HandleOCVConfig>(ConfigPath, true);
            };
             
            Initialzation(); 
        }


        #region 私有方法
        private void Initialzation()
        {
            PCtoPLC = new ObservableCollection<SignalItem>()
            {
                new SignalItem { Title = "扫码完成", Symbol = SymbolRegular.BarcodeScanner24, Status = 0,SignalType =1 },
                new SignalItem { Title = "测试结果", Symbol = SymbolRegular.Resize24, Status = 1,SignalType =1 },
                new SignalItem { Title = "允许位移", Symbol = SymbolRegular.ArrowStepOver16, Status = 1,SignalType =1 },
                new SignalItem { Title = "上位机启动", Symbol = SymbolRegular.SoundWaveCircle24, Status = 1,SignalType =1 },
                new SignalItem { Title = "NG复测", Symbol = SymbolRegular.ArrowReset24, Status = 1 ,SignalType =1},
                new SignalItem { Title = "结果反馈", Symbol = SymbolRegular.PeopleSearch24, Status = 1,SignalType =1 },
            };
            PLCtoPC = new ObservableCollection<SignalItem>()
            {
                new SignalItem { Title = "自动", Symbol = SymbolRegular.Connected16, Status = 1 ,SignalType =2},
                new SignalItem { Title = "报警", Symbol = SymbolRegular.Warning12, Status = 1,SignalType =2 },
                new SignalItem { Title = "初始化", Symbol = SymbolRegular.ArrowStepOver16, Status = 1,SignalType =2 },
                new SignalItem { Title = "测试触发", Symbol = SymbolRegular.SoundWaveCircle24, Status = 1 ,SignalType =2},
                new SignalItem { Title = "扫码请求", Symbol = SymbolRegular.BarcodeScanner24, Status = 1,SignalType =2 },
                new SignalItem { Title = "请求位移", Symbol = SymbolRegular.TableMoveRight24, Status = 1,SignalType =2 },
                new SignalItem { Title = "校准开始", Symbol = SymbolRegular.Check24, Status = 1 ,SignalType =2},
                new SignalItem { Title = "初始完成", Symbol = SymbolRegular.ArrowCounterclockwise24, Status = 1,SignalType =2 }
            };
            SystemToPC = new ObservableCollection<SignalItem>()
            {
                 new SignalItem { Title = "MES", Symbol = SymbolRegular.CheckmarkCircle24, Status = 1 ,SignalType =2},
                 new SignalItem { Title = "内阻表", Symbol = SymbolRegular.CheckmarkCircle24, Status = 1 ,SignalType =2},
                 new SignalItem { Title = "电压表", Symbol = SymbolRegular.CheckmarkCircle24, Status = 1 ,SignalType =2},
                 new SignalItem { Title = "PLC", Symbol = SymbolRegular.CheckmarkCircle24, Status = 1 ,SignalType =2},
                 new SignalItem { Title = "温度仪", Symbol = SymbolRegular.CheckmarkCircle24, Status = 1 ,SignalType =2},
            };

            BtnStop.Click += BtnStop_Click;
            BtnPlay.Click += BtnStart_Click;
            BtnConfig.Click += BtnConfig_Click;
            BtnData.Click += BtnData_Click;
            BtnHandlePLC.Click += BtnHandlePLC_Click;
        }

    
        #endregion
        #region 重写
        protected override bool SelfCheck()
        {
            ShowMsg("自检成功！");
            return true;
        }

        protected override bool Stop()
        {
            ShowError("停止运行！");
            return true;
        }

        protected override void Run()
        {
            ShowMsg($"运行中{Guid.NewGuid()}");
        }
        #endregion
        #region UI 事件
        private void BtnHandlePLC_Click(object sender, RoutedEventArgs e)
        {
            GlobalPara.NavigateViewPara("10", new View.InternalView.PLCHandleData());

        }
        private void BtnData_Click(object sender, RoutedEventArgs e)
        {
            GlobalPara.NavigateViewPara("11", new View.InternalView.DeviceData()
            {
                //todo:构建显示数据
            });
        }
        private void BtnConfig_Click(object sender, RoutedEventArgs e)
        {
            GlobalPara.NavigateViewPara("12", new View.InternalView.DeviceConfigData()
            {
                Config = Config
            });
        }
        #endregion

        #region 仪表连接

        TCPClientComm tcpVoltmeter; 
        SerialPortComm serialResitanceMeter;
        private bool ConnectVoltMeter( ref TCPClientComm tcpVoltmeter)
        {
            try
            { 
                tcpVoltmeter?.Disconnect();
                tcpVoltmeter = null;
                tcpVoltmeter = new TCPClientComm( Config.VoltaMeterConfig);
                var result = tcpVoltmeter.Connect();
                Thread.Sleep(500);
                if (tcpVoltmeter.IsConnected)
                {
                    tcpVoltmeter.Write("SENS:FUNC 'VOLT:DC'" );
                    tcpVoltmeter.Write("SENS:VOLT:RANG 10" );
                    tcpVoltmeter.Write("SENS:VOLT:AVER ON" );
                    ShowMsg("电压表通信成功");
                    return tcpVoltmeter.IsConnected;
                }
                else
                {
                    ShowError($"电压表通信失败`{result.Message}`");
                    return false;
                }
            }
            catch (Exception ex)
            {
                ShowError($"与电压表通信出现未知错误,'{ex.Message}','{Config.VoltaMeterConfig.IP}','{Config.VoltaMeterConfig.Port}'" );
                return false;
            }
        } 
        /// <summary>
        /// 连接内阻表 3562
        /// </summary>
        /// <param name="serialPortComm"></param>
        /// <returns></returns>
        private bool ConnectResistanceMeter(ref SerialPortComm serialPortComm)
        {
            try
            {
                if (serialPortComm == null)
                {
                    serialPortComm = new SerialPortComm(Config.ResistanceMeterConfig);
                }
                if (serialPortComm.IsConnected)
                    serialPortComm.Disconnect();
                serialPortComm.Connect();
                serialPortComm.Write("*IDN?\r");
                Thread.Sleep(500);
                string sRtn = serialPortComm.Read() ;
                if (string.IsNullOrEmpty(sRtn))
                {
                    ShowMsg("内阻表通信失败，请检查端口或线路!");
                    return false;
                }
                else
                {
                    serialPortComm.Write(":SAMP:RATE MED\r");
                    ShowMsg("内阻表连接成功");
                    return serialPortComm.IsConnected;
                }
            }
            catch (Exception ex)
            {
                ShowError($"与电阻表通信出现未知错误,'{ex.Message}','{Config.ResistanceMeterConfig}'");
                return false;
            }
        }

        #endregion

        

       
    }
}
