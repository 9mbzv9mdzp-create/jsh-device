using ApiHandle;
using ApiHandle.MiDataCollectForProcessLotForEachService;
using ClosedXML.Excel;
using Communication;
using Communication.Base;
using Communication.Configs;
using Communication.PLC;
using Communication.TCP;
using ControlzEx.Standard;
using DataBase.Entity;
using DocumentFormat.OpenXml.InkML;
using DocumentFormat.OpenXml.Spreadsheet;
using DocumentFormat.OpenXml.Wordprocessing;
using JSH.Device.Configs.OCVConfig;
using JSH.Device.Controls;
using JSH.Device.Tools;
using JSH.Device.Tools.Helper.Models;
using JSH.Device.Tools.Kafka;
using JSH.Device.Tools.MQTT;
using JSH.Device.Tools.PropertyGird;
using JSH.Device.Tools.ScannerBase;
using Microsoft.Extensions.Logging;
using MySqlX.XDevAPI.Common;
using Newtonsoft.Json;
using Newtonsoft.Json.Linq;
using SqlSugar;
using System;
using System.Collections.Generic;
using System.Collections.ObjectModel;
using System.Data;
using System.IO;
using System.Linq;
using System.Net.NetworkInformation;
using System.Net.Sockets;
using System.Reflection;
using System.Runtime.Remoting.Channels;
using System.Security.Cryptography.X509Certificates;
using System.Text;
using System.Threading;
using System.Threading.Tasks;
using System.Web.UI.WebControls;
using System.Windows;
using System.Windows.Controls;
using System.Windows.Input;
using System.Windows.Threading;
using Utility;
using Utility.Extensions;
using Wpf.Ui.Controls;
using static JSH.Device.Configs.OCVConfig.AutoOCVConfig;
using static JSH.Device.Configs.OCVConfig.OCVConfigBase;
using static System.Runtime.CompilerServices.RuntimeHelpers;
using static System.Windows.Forms.AxHost;
using static System.Windows.Forms.VisualStyles.VisualStyleElement.TaskbarClock;

namespace JSH.Device.View
{
    /// <summary>
    /// OCVTestView.xaml 的交互逻辑 
    /// </summary>
    public partial class OCVTestView : DeviceControl
    {
        public override string ConfigPath => Directory.GetCurrentDirectory() + @"\JSH_AutoOCV.json";
        #region 字段

        public static CMES mes;
        /// <summary>
        /// PLC
        /// </summary>
        CommunicationBase commPLC;
        /// <summary>
        /// 电压表
        /// </summary>
        CommunicationBase commVMeter;
        /// <summary>
        /// 负极壳压
        /// </summary>
        CommunicationBase commNVMeter;
        /// <summary>
        /// 正极壳压
        /// </summary>
        CommunicationBase commPVMeter;
        /// <summary>
        /// 内阻表
        /// </summary>
        CommunicationBase commRMeter;
        /// <summary>
        /// 电池温度表
        /// </summary>
        CommunicationBase commCellTMeter;
        /// <summary>
        /// 环境温度表
        /// </summary>
        CommunicationBase commEnvTMeter;
        /// <summary>
        /// 托盘扫码枪
        /// </summary>
        RFIDTCPReader commTrayScan;
        /// <summary>
        /// 切换板1
        /// </summary>
        CommunicationBase commSwitchboardOne;
        /// <summary>
        /// 切换板2
        /// </summary>
        CommunicationBase commSwitchboardTwo;
        //private CancellationTokenSource ctsBattYield = null;

        private AutoOCVConfig config;
        private float envTemperature;
        private int needleCount;
        private int switchboardCount;
        private bool pLCAuto;
        private bool isManual;
        private List<wcs_alarm_dic> Alarms;
        private int trayType = 1;
        private string testType = "电池测试";
        private string testMode = "本地测试";
        private string FmsDeviceType = "OCV1";
        private string MesInterFaceName = "";
        private bool needMaster;
        private string sTate;
        /// <summary>
        /// 托盘条码
        /// </summary>
        private string trayCode;
        /// <summary>
        /// 手动通道
        /// </summary>
        private int handlechannel;
        /// <summary>
        /// 电芯条码
        /// </summary>
        private ObservableCollection<wcs_autoocv_test> ocvdata;
        private ObservableCollection<wcs_autoocv_master> masterData;
        private ObservableCollection<wcs_autoocv_clear> clearData;
        private List<FormulaConfig> FormulaConfig;

        private List<FMSAndMESConfig> fmsandmesConfig;


        /// <summary>
        /// master后第一盘电池自检数据
        /// </summary>
        private List<wcs_autoocv_test> CheckData;
        private bool backMaster = false;
        private int RetestCount = 0;

        int vNg = 0;int rNg = 0;

        //电池参数
        private CellFloat cellFloat;

        /// <summary>
        /// 手动补偿值
        /// </summary>
        private List<float> Offsets;
        /// <summary>
        /// 电池温度报文
        /// </summary>
        private string strT;
        /// <summary>
        /// 环境温度报文
        /// </summary>
        private string strEnvT;

        private bool openClass = false;
        /// <summary>
        /// 记录测试通道
        /// </summary>
        private int TestChannel;
        /// <summary>
        /// 扫码流程步 1:扫码 2：类型判断（电池、校准、清零） 3：校验
        /// </summary>
        private int ScanStep;
        /// <summary>
        /// 测试流程步 1:电池测试  99:上传 100：测试完成 101:测试失败
        /// </summary>
        private int StartTestStep;
        /// <summary>
        /// 校准流程步
        /// </summary>
        private int StartMasterStep;
        /// <summary>
        /// 清零流程步
        /// </summary>
        private int StartClearStep;
        /// <summary>
        /// 出盘流程步
        /// </summary>
        private int EndTestStep;
        /// <summary>
        /// NG电池重测次数
        /// </summary>
        private int NGCellReTest = 0;
        /// <summary>
        /// NG电池数量
        /// </summary>
        private int NGCellCount = 0;
        /// <summary>
        /// 通道累计NG次数
        /// </summary>
        private int[] ChannelNGCount = new int[48];
        /// <summary>
        /// 通道累计电压NG次数
        /// </summary>
        private int[] ChannelNGCountV = new int[48];
        /// <summary>
        /// 通道累计内阻NG次数
        /// </summary>
        private int[] ChannelNGCountR = new int[48];
        /// <summary>
        /// 通道累计正极壳压NG次数
        /// </summary>
        private int[] ChannelNGCountPV = new int[48];
        /// <summary>
        /// 通道累计负极壳压NG次数
        /// </summary>
        private int[] ChannelNGCountNV = new int[48];

        /// <summary>
        /// 单盘电压NG次数
        /// </summary>
        private int sigelChannelNGCountV = 0;
        /// <summary>
        /// 单盘内阻NG次数
        /// </summary>
        private int sigelChannelNGCountR = 0;
        /// <summary>
        /// 单盘正极壳压NG次数
        /// </summary>
        private int sigelChannelNGCountPV = 0;
        /// <summary>
        /// 单盘负极壳压NG次数
        /// </summary>
        private int sigelChannelNGCountNV = 0;
        /// <summary>
        /// 整盘重测
        /// </summary>
        private bool TrayReTest = false;
        /// <summary>
        /// 首次测试
        /// </summary>
        private bool OneTest = true;

        public float keya;

        private MQTTDeviceAlarm mQTTDeviceAlarm = new MQTTDeviceAlarm();
        #endregion
        #region 属性
        /// <summary>
        /// 环境温度
        /// </summary>
        public float EnvTemperature { get => envTemperature; set => SetProperty(ref envTemperature, value); }
        /// <summary>
        /// 探针使用次数
        /// </summary>
        public int NeedleCount { get => needleCount; set => SetProperty(ref needleCount, value); }
        /// <summary>
        /// 切换板使用次数
        /// </summary>
        public int SwitchboardCount { get => switchboardCount; set => SetProperty(ref switchboardCount, value); }
        /// <summary>
        /// 是否PLC手动
        /// </summary>
        public bool IsManual { get => isManual; set => SetProperty(ref isManual, value); }
        public AutoOCVConfig Config
        {
            get => config;
            set => SetProperty(ref config, value);
        }
        /// <summary>
        /// 托盘条码
        /// </summary>
        public string TrayCode
        {
            get => trayCode;
            set => SetProperty(ref trayCode, value);
        }
        public int Handlechannel
        {
            get => handlechannel;
            set => SetProperty(ref handlechannel,value);
        }
        /// <summary>
        /// 测试数据
        /// </summary>
        public ObservableCollection<wcs_autoocv_test> OCVData { get => ocvdata; set => SetProperty(ref ocvdata, value); }
        /// <summary>
        /// 校准数据
        /// </summary>
        public ObservableCollection<wcs_autoocv_master> MasterData { get => masterData; set => SetProperty(ref masterData, value); }
        /// <summary>
        /// 清零数据
        /// </summary>
        public ObservableCollection<wcs_autoocv_clear> ClearData { get => clearData; set => SetProperty(ref clearData, value); }
        /// <summary>
        /// 测试类型 1:电池测试 2:校准测试 3:清零测试
        /// </summary>
        public int TrayType
        {
            get => trayType; set
            {
                SetProperty(ref trayType, value);
                if (value == 1)
                    TestType = "电池测试";
                else if (value == 2)
                    TestType = "校准测试";
                else if (value == 3)
                    TestType = "清零测试";
            }
        }
        /// <summary>
        /// 测试模式 (联机，本地)
        /// </summary>
        public string TestMode { get => testMode; set => SetProperty(ref testMode, value); }
        /// <summary>
        /// 测试类型(电池测试，校准测试，清零测试)
        /// </summary>
        public string TestType { get => testType; set => SetProperty(ref testType, value); } 
        /// <summary>
        /// 需要校准
        /// </summary>
        public bool NeedMaster { get => needMaster; set => SetProperty(ref needMaster, value); }

        public bool NeedClear = false;

        #region PLC信号
        /// <summary>
        /// PLC自动
        /// </summary>
        public bool PLCAuto { get => pLCAuto; set => SetProperty(ref pLCAuto, value); }
        /// <summary>
        /// PLC报警
        /// </summary>
        public bool PLCAlarm { get; set; }
        /// <summary>
        /// PLC心跳
        /// </summary>
        public bool PLCHeart { get; set; }
        /// <summary>
        /// PLC探针使用次数
        /// </summary>
        public int PLCNeedleCount { get; set; }
        /// <summary>
        /// PLC初始化
        /// </summary>
        public bool PLCInitialization { get; set; }
        /// <summary>
        /// 请求测试
        /// </summary>
        public bool PLCReqTest { get; set; }
        /// <summary>
        /// 请求扫码
        /// </summary>
        public bool PLCReqScan { get; set; }
        /// <summary>
        /// 请求电池测温
        /// </summary>
        public bool PLCReqCellTemp { get; set; }
        /// <summary>
        /// 请求出盘
        /// </summary>
        public bool PLCReqOutTray { get; set; }
        /// <summary>
        /// 异常出盘
        /// </summary>
        public bool PLCReqErrorOutTray { get; set; }
        /// <summary>
        /// 初始化完成
        /// </summary>
        public bool PLCIniStart { get; set; }
        /// <summary>
        /// 请求清零
        /// </summary>
        public bool PLCReqClear { get; set; }
        /// <summary>
        /// 请求校准
        /// </summary>
        public bool PLCReqMaster { get; set; }

        private int AlarmCount = 0;

        /// <summary>
        /// 上传的调度FMS状态
        /// </summary>
        public int  PlcStatus { get; set; }
        /// <summary>
        /// 从调度FMS获取工序
        /// </summary>
        public string FmsProcessCode { get; set; }

        private string checkConfigPath = @"\\10.121.172.53\gx\ocvconfig.json";

        public class ocvcheckConfig 
        {
            public string SwitchboardOneCOM { get; set; }
            public string SwitchboardTwoCOM { get; set; }
            public string CellTemperatureCOM { get; set; }
            public string VoltaPMeterConfig { get; set; }
            public string VoltaNMeterConfig { get; set; }
            public string ResistanceMeterConfig { get; set; }
        }
        #endregion

        #endregion
        public OCVTestView()
        {
            InitializeComponent();
            if (InDesignMode)
            {
                Config = new AutoOCVConfig();
            }

            Loaded += (s, e) =>
            {
                
                Config = JsonHelper.ReadJson<AutoOCVConfig>(ConfigPath, true);
                Config.CurrentShift = CurrentShift;
                DeviceId = Config.DeviceId;
                LoadUploadStatus(config.CStatusUploadConfigs);
            };

            PreviewMouseDown += (s, e) =>
            {
                if (GlobalPara.TimeoutAutoNav())
                {
                    e.Handled = true;
                }
            };
            Initialzation();
        }

        #region 重写
        protected override void Run()
        {
            if (!ReadPLC())
            {
                return;
            }
            commPLC.Write(new WriteFormat() { Address = "DB151.14", Value = 0 });
            ReadAlarm(Alarms, commPLC);
            if (!PLCAuto)
            {
                ShowMsg("PLC不在自动状态！");
                if (PLCAlarm)
                {
                    sTate = "3";
                    if (AlarmCount == 0)
                    {
                        var result = GlobalPara.FMSApi.deviceError(new ZD_DeviceError
                        {
                            systemCode = Config.DeviceType,
                            houseCode = Config.LineCode,
                            locationCode = Config.DeviceType,
                            errorCode = sTate,
                            errorMessage = string.Join(":", AlarmStr.Select(a => a.AlarmTime + ":" + a.AlarmInfo).ToArray())
                        });
                        AlarmCount++;
                    }
                    ShowError("PLC报警中");
                    return;
                }
                return;
            }
            sTate = "0";
            if (AlarmCount > 0)
            {
                var result = GlobalPara.FMSApi.deviceError(new ZD_DeviceError
                {
                    systemCode = Config.DeviceType,
                    houseCode = Config.LineCode,
                    locationCode = Config.DeviceType,
                    errorCode = sTate,
                    errorMessage = string.Join(":", AlarmStr.Select(a => a .AlarmTime + ":" + a.AlarmInfo).ToArray())
                });
                AlarmCount = 0;
            }
            if (!PLCReqClear&&!PLCReqMaster&&!PLCReqOutTray&&!PLCReqScan&&!PLCReqTest&&!PLCReqCellTemp)
            {
                TemperaturesSelfCheck();
            }
            //if (Config.EnableMSA)
            //{
            //    ShowMsg($"进入MSA测试模式，测试次数[{config.MSACount}]");
            //    TestMode = "MSA测试模式";
            //    MSALocalTest();

            //}
            Main();
        }
        protected override void UploadWCS()
        {
            if (!GlobalPara.Config.MenuList.Split(',').Contains("16")) return;
            if (Config == null || Config.PLCConfig == null) return;
            var result =  GlobalPara.FMSApi.postDeviceStatus(new Tools.Helper.Models.ZD_DeviceStatus()
            {
                systemCode = Config.DeviceType,
                houseCode = Config.LineCode,
                locationCode = Config.DeviceType,
                deviceStatus =PlcStatus.ToString(),
                statusType = "0",
                parameters = new ZD_StatusBody()
                {
                    containerCode = PlcStatus ==2 ? "" : TrayCode,
                    processCode = PlcStatus == 2 ? "" : FmsProcessCode,
                }
            });
            if(result.statusCode != 0)
            {
                ShowError($"与调度FMS链接失败，请检查与FMS的连接");
                BtnStop_Click(BtnStop, null);
            }
        }
        protected override bool SelfCheck()
        {
            //var aa = GlobalPara.FMSApi.catlProcessFinishedByDevice(new ZD_catIProcessFinishedByDevice { systemCode = "OCV1", houseCode = "L37ARL", processCode = "OCV1", locationCode = "OCV1", resource = "AVFSA027", resourceTier = 1, containerCode = "LY07L037AA30158" });
            //var codelist1 = GetMESCellList();
            //var result = GlobalPara.FMSApi.queryAssembleInfo(new ZD_queryAssembleInfo { systemCode = "11", houseCode = "L37ARL", containerCode = "LY07L037AA30082" });
            //var list = JsonConvert.DeserializeObject<List<ZD_Materials>>(result.materials?.ToString());
            if (!checkIp()) return false;

            if (!ConnectDevice<SiemensPLC>(ref commPLC, Config.PLCConfig)) return false;
            if (!ConnectRFIDScan(ref commTrayScan, Config.TraycodeReaderConfig)) return false; 
            if (!ConnectDevice<TCPClientComm>(ref commNVMeter, Config.VoltaNMeterConfig)) return false;
            if (!ConnectDevice<TCPClientComm>(ref commPVMeter, Config.VoltaPMeterConfig)) return false;
            if (!ConnectDevice<TCPClientComm>(ref commRMeter, Config.ResistanceMeterConfig)) return false;
            if (!ConnectDevice<TCPClientComm>(ref commCellTMeter, Config.CellTemperatureCOM)) return false; 
            if (!ConnectDevice<TCPClientComm>(ref commSwitchboardOne, Config.SwitchboardOneCOM)) return false;
            if (!ConnectDevice<TCPClientComm>(ref commSwitchboardTwo, Config.SwitchboardTwoCOM)) return false; 
            if (!ConnectMeter(commRMeter, 2, "*IDN?")) return false;
            commRMeter.Write(":FUNC RV\r\n");
            commRMeter.Write(":RES:RANG 3m\r\n");
            commRMeter.Write(":RES:CURR HIGH\r\n");
            commRMeter.Write(":RES:DIG 6\r\n");
            commRMeter.Write(":VOLT:RANG 10V");
            commRMeter.Write(":SAMP:RATE MEDIUM2");
            commRMeter.Write(":RES:MIR:STAT ON\r\n");
            commRMeter.Write(":TRIG:SOUR INT\r\n");
            commRMeter.Write(":TRIG:DEL:STAT OFF\r\n");
            commRMeter.Write(":INIT:CONT OFF\r\n");
            //commRMeter.Write(":CALC:AVER:STAT ON\r\n");
            commRMeter.Write(":CALC:AVER:STAT OFF\r\n");
            commRMeter.Write(":CALC:AVER:COUN 3\r\n");
            commRMeter.Write(":ADJ:TYPE ZERO\r\n");
            commRMeter.Write(":ADJ:ZERO:MODE MULT\r\n");
            commRMeter.Write($":ADJ:ZERO:MULT:LIST 1,{Config.ChannelCount}\r\n");
            commNVMeter.Write($":VOLT:DC:NULL OFF\r\n");
            commPVMeter.Write($":VOLT:DC:NULL OFF\r\n");

            //ShowMsg("调零功能关闭下发指令成功！");
            if (!ConnectMeter(commPVMeter, 4, $":READ?")) return false;
            if (!ConnectMeter(commNVMeter, 5, $":READ?")) return false; 
            commPLC.Write(new WriteFormat() { Address = "DB151.12", Value = 1 });
            commPLC.Write(new WriteFormat() { Address = "DB151.54", Value = Config.NeedleCountLife, TypeCode = AddressType.Int32 });
            TestMode = Config.EnableMes && Config.EnableFMS ? "联机模式" : !Config.EnableMes && Config.EnableFMS ? "联机手动模式" : !Config.EnableMes && !Config.EnableFMS ? "本地模式" : "未知模式";
            if (TestMode.Contains("未知模式"))
            {
                ShowError($"当前模式勾选错误，自检失败！请到【配置】-【参数设置】查看");
                return false; 
            }
            if(Config.EnableMes)
            {
                SystemToPC.SetSignalStatus(1, 1);
            }
            else
            {
                SystemToPC.SetSignalStatus(1, 0);
            }
            SystemToPC.SetSignalStatus(6, 1);
            SystemToPC.SetSignalStatus(8, 1);
            SystemToPC.SetSignalStatus(9, 1);
            SwitchboardCount = Config.SwitchboardCount;
            SetPage(TrayType);
            GetOffsets();
            _ = mQTTDeviceAlarm.StartClient(Config.QTTConfig);
            ShowMsg("自检成功！");
            return true;
        }
 
         
        private bool checkIp()
        {
            var check = JsonHelper.ReadJson<ocvcheckConfig>(checkConfigPath, false);
            if (Config.SwitchboardOneCOM.IP != check.SwitchboardOneCOM)
            {
                ShowError($"切换版1与共享路径IP不一致！本地ip[{Config.SwitchboardOneCOM.IP}],指定位置ip[{check.SwitchboardOneCOM}]");
                return false;
            }
            if (Config.SwitchboardTwoCOM.IP != check.SwitchboardTwoCOM)
            {
                ShowError($"切换版2与共享路径IP不一致！本地ip[{Config.SwitchboardTwoCOM.IP}],指定位置ip[{check.SwitchboardTwoCOM}]");
                return false;
            }
            if (Config.CellTemperatureCOM.IP != check.CellTemperatureCOM)
            {
                ShowError($"温度表与共享路径IP不一致！本地ip[{Config.CellTemperatureCOM.IP}],指定位置ip[{check.CellTemperatureCOM}]");
                return false;
            }
            if (Config.VoltaPMeterConfig.IP != check.VoltaPMeterConfig)
            {
                ShowError($"电压表与共享路径IP不一致！本地ip[{Config.VoltaPMeterConfig.IP}],指定位置ip[{check.VoltaPMeterConfig}]");
                return false;
            }
            if (Config.VoltaNMeterConfig.IP != check.VoltaNMeterConfig)
            {
                ShowError($"负极壳压与共享路径IP不一致！本地ip[{Config.VoltaNMeterConfig.IP}],指定位置ip[{check.VoltaNMeterConfig}]");
                return false;
            }
            if (Config.ResistanceMeterConfig.IP != check.ResistanceMeterConfig)
            {
                ShowError($"内阻表与共享路径IP不一致！本地ip[{Config.ResistanceMeterConfig.IP}],指定位置ip[{check.ResistanceMeterConfig}]");
                return false;
            }
            return true;
        }

        protected override bool Stop()
        { 
            //ctsBattYield?.Cancel();
            //ctsBattYield?.Dispose();
            //ctsBattYield = null;

            commPLC?.Write(new WriteFormat() { Address = "DB151.12", Value = 0 });
            commPLC?.Disconnect();
            commTrayScan?.Disconnection();
            commVMeter?.Disconnect();
            commNVMeter?.Disconnect();
            commPVMeter?.Disconnect();
            commRMeter?.Disconnect();
            commCellTMeter?.Disconnect();
            commEnvTMeter?.Disconnect();

            SystemToPC.SetAllStatus(0);
            PLCtoPC.SetAllStatus(0);
            PCtoPLC.SetAllStatus(0);
            IsManual = false;
            cahceMsg.Clear();
            mQTTDeviceAlarm.StopClient();
            ShowError("停止运行！");
            return true;
        }

        protected override CcsData Up_GetUploadData(CStatusUploadConfig type)
        {
            var cd  = base.Up_GetUploadData(type);
            dynamic deviceData = null;
            switch (type.TopicType)
            {
                case KafkaTopicType.ccs_production_data_topic:
                    deviceData = new
                    {
                        //下面根据协议自己去添加 字段 
                        deviceStatus = 0,//状态code：0-手动、1-运行、2-报警、3-待堵料
                        VoltageOptimalRate = 0, 
                    };
                    break;
                case KafkaTopicType.ccs_setting_data_topic:
                    //配置保存后触发 就不在这里组装 在 OnEvnet 进行组装数据

                    break;
                case KafkaTopicType.ccs_running_data_topic:

                    //deviceData = OCVData.ToDictionary(key => key.ChannelNo.ToString(), value => value).ToDeviceDataByDic();
                    break;
                case KafkaTopicType.ccs_alarm_data_topic:
                    deviceData = new
                    List<dynamic>()
                    {
                        new
                        {
                            code ="MesDisconnectionAlarm",
                            message ="MES掉线报警"
                        },
                        new
                        {
                              code ="WCSDisconnectionAlarm",
                            message ="调度掉线报警"
                        }
                        //根据实际情况去组装报警信息
                    }.ToDeviceDataByList();
                    break;
            }
            cd.deviceData = deviceData;
            return cd;
        }
        #endregion
        #region 私有方法  
        #region 界面
        /// <summary>
        /// 修改显示界面
        /// </summary>
        /// <param name="type">0 or 1:电池界面 2:校准界面 3:清零界面</param>
        private void SetPage(int type)
        {
            System.Windows.Application.Current.Dispatcher.Invoke(() =>
            {
                GirdContent.Visibility = type == 0 ? Visibility.Visible : type == 1 ? Visibility.Visible : Visibility.Collapsed;
                GirdMasterContent.Visibility = type == 2 ? Visibility.Visible : Visibility.Collapsed;
                GirdClearContent.Visibility = type == 3 ? Visibility.Visible : Visibility.Collapsed;
            });
        }
        #endregion
        private void Initialzation()
        {
            PCtoPLC = new ObservableCollection<SignalItem>()
            {
                new SignalItem {Id = 7,Title = "上位机启动", Symbol = SymbolRegular.SoundWaveCircle24, Status = 0,SignalType =1 },
                new SignalItem {Id = 1,Title = "扫码完成", Symbol = SymbolRegular.BarcodeScanner24, Status = 0,SignalType =1 },
                new SignalItem {Id = 2,Title = "允许出盘", Symbol = SymbolRegular.SoundWaveCircle24, Status = 0,SignalType =1 },
                new SignalItem {Id = 3,Title = "测温完成", Symbol = SymbolRegular.SoundWaveCircle24, Status = 0,SignalType =1 },
                new SignalItem {Id = 5,Title = "测试完成", Symbol = SymbolRegular.SoundWaveCircle24, Status = 0,SignalType =1 },
            };
            PLCtoPC = new ObservableCollection<SignalItem>()
            {
                new SignalItem {Id = 5,  Title = "自动", Symbol = SymbolRegular.Connected16, Status = 0 ,SignalType =2},
                new SignalItem {Id = 7,  Title = "心跳", Symbol = SymbolRegular.CheckmarkCircle16, Status = 0,SignalType =2 },
                new SignalItem {Id = 12,  Title = "报警", Symbol = SymbolRegular.Warning12, Status = 0,SignalType =2 },
                new SignalItem {Id = 6, Title = "初始化完成", Symbol = SymbolRegular.ArrowStepOver16, Status = 0,SignalType =2 },
                new SignalItem {Id =4, Title = "测试触发", Symbol = SymbolRegular.SoundWaveCircle24, Status = 0 ,SignalType =2},
                new SignalItem {Id =1, Title = "扫码请求", Symbol = SymbolRegular.BarcodeScanner24, Status = 0,SignalType =2 },
                new SignalItem {Id =10, Title = "请求校准", Symbol = SymbolRegular.Check24, Status = 0 ,SignalType =2},
                new SignalItem {Id =9, Title = "请求清零", Symbol = SymbolRegular.Check24, Status = 0 ,SignalType =2},
                new SignalItem {Id =2, Title = "请求测温", Symbol = SymbolRegular.Check24, Status = 0 ,SignalType =2},
                new SignalItem {Id = 3, Title="请求出盘",Symbol=SymbolRegular.CheckmarkCircle16,Status = 0,SignalType=2},
                new SignalItem {Id =11, Title = "有无料", Symbol = SymbolRegular.Check24, Status = 0 ,SignalType =2},
            };
            SystemToPC = new ObservableCollection<SignalItem>()
            {
                 new SignalItem { Id =1, Title = "MES", Symbol = SymbolRegular.CheckmarkCircle24, Status = 0 ,SignalType =2},
                 new SignalItem { Id =2, Title = "内阻表", Symbol = SymbolRegular.CheckmarkCircle24, Status = 0 ,SignalType =2}, 
                 new SignalItem { Id =4, Title = "正极壳压", Symbol = SymbolRegular.CheckmarkCircle24, Status = 0 ,SignalType =2},
                 new SignalItem { Id =5, Title = "负极壳压", Symbol = SymbolRegular.CheckmarkCircle24, Status = 0 ,SignalType =2},
                 new SignalItem { Id =6, Title = "PLC", Symbol = SymbolRegular.CheckmarkCircle24, Status = 0 ,SignalType =2}, 
                 new SignalItem { Id =8, Title = "电池温度仪", Symbol = SymbolRegular.CheckmarkCircle24, Status = 0 ,SignalType =2},
                 new SignalItem { Id =9, Title = "切换板", Symbol = SymbolRegular.CheckmarkCircle24, Status = 0 ,SignalType =2},
            };
            BtnStop.Click += BtnStop_Click;
            BtnPlay.Click += BtnStart_Click;
            BtnConfig.Click += BtnConfig_Click;
            BtnData.Click += BtnData_Click;
            BtnSetChan.Click += BtnSetChan_Click;
            BtnLog.Click += BtnLog_Click;
            BtnRescan.Click += TrayReScan;
            TbTrayCode.KeyDown += TrayReScanKeyDown;
            if (InDesignMode) return;
            Config = JsonHelper.ReadJson<AutoOCVConfig>(ConfigPath, true);
            fmsandmesConfig = Config.fmsandmesConfig;
            FormulaConfig = Config.OCVConfigs;
            var data = FormulaConfig.First();
            cellFloat = new CellFloat()
            {
                VMinMax = data.VMinMaxOCV,
                NVMinMax = data.NVMinMaxOCV,
                PVMinMax = data.PVMinMaxOCV,
                IMinMax = data.IMinMaxOCV,
                EnvCellTMinMax = data.EnvCellTMinMaxOCV,
                CellTMinMax = data.CellTMinMaxOCV
            };

            Alarms = GlobalPara.BaseDA.GetAlarms(Config.DeviceId);
            GlobalPara.BaseDA.AlarmEndFromStart();
            LogName = "OCV日志";
            GlobalPara.BaseDA.AddMasterAllowErrorSet(Config.HandErrorSet);
            GlobalPara.BaseDA.AddClearNormValue(Config.ClearNormValue);
            OCVData = GlobalPara.BaseDA.GetOcvTest(Config.ChannelCount);
            MasterData = GlobalPara.BaseDA.GetOcvMaster(Config.ChannelCount);
            ClearData = GlobalPara.BaseDA.GetOcvClear(Config.ChannelCount);
            GetChannelNgData();
            //GetChannelNgOneData();

            var timeTick = new DispatcherTimer()
            {
                Interval = TimeSpan.FromDays(1),
            };
            timeTick.Tick += async (ts, te) =>
            {
                await Task.Run(() =>
                { 
                    GlobalPara.BaseDA.ClearOCVH();
                });
            };
            timeTick.Start();

            SwitchboardCount = Config.SwitchboardCount;
            TrayCode = Config.Traycode;
            TestMode = Config.EnableMes && Config.EnableFMS ? "联机模式" : !Config.EnableMes && Config.EnableFMS ? "联机手动模式" : !Config.EnableMes && !Config.EnableFMS ? "本地模式" : "未知模式";
            TrayType = TrayCode == Config.MasterTrayCode ? 2 : TrayCode == Config.ClearTrayCode ? 3 : 1;
            SetPage(TrayType);
            mes = new CMES(() => GlobalPara.CATLDA.GetMesConfigDataList());
            //mes.cfparam.resource = Config.MessPara.Resource;
            //mes.cfparam.url = Config.MessPara.Url;
            //mes.cfparam.site = Config.MessPara.Site;
            //mes.cfparam.user = Config.MessPara.User;
            //mes.cfparam.psw = Config.MessPara.Pwd;
            GetOffsets();
            mQTTDeviceAlarm.Log += (s, e) =>
            {
                ShowMsg(e.Message);
            };

            //只会在初始化阶段实例化构造函数，在启用的情况下，开启定时进行同步：
            //  首次实例化自动调用一次，后面都会根据配置的间隔时间进行调用
            new GetUsersFromTom(config.EnableSyncUserRole, config.TimeToGetUserRole); 
        }
        #region 设备连接 
        private bool ConnectMeter(CommunicationBase comm, int signalId, string cmd)
        {
            try
            {
                if (comm == null)
                {
                    ShowError("通讯对象为空，连接失败!");
                    return false;
                }
                if (!comm.Config.Enanble)
                {
                    ShowError($"[{comm.Config.DeviceName}]未启用！");
                    return true;
                }
                comm.Write(cmd);
                Thread.Sleep(100);
                string result = comm.Read();
                if (string.IsNullOrEmpty(result))
                {
                    ShowError($"[{comm.Config.DeviceName}]读取表信息为空，连接失败！");
                    SystemToPC.SetSignalStatus(signalId, 0);
                    return false;
                }
                ShowMsg($"[{comm.Config.DeviceName}]读取表信息为{result}，连接成功！");
                SystemToPC.SetSignalStatus(signalId, 1);

                return true;
            }
            catch (Exception ex)
            {
                ShowError($"连接错误：{comm.Config}{ex.GetExceptionString()}");
                return false;
            }
        }

        #endregion
        #region 扫码枪
        bool ConnectRFIDScan(ref RFIDTCPReader reader, ModelbusConfig config)
        {
            reader = new RFIDTCPReader(config);
            if (!reader.Connection(out string msg))
            {
                ShowMsg($"{msg} ");
                return false;
            }
            ShowMsg($"{msg} ");
            return true;
        }
        bool ConnectScan(ref Scanner scanner, TCPClientConfig config)
        {
            scanner = new Scanner(config);
            if (!scanner.Connection(out string msg))
            {
                ShowMsg($"{msg} ");
                return false;
            }
            ShowMsg($"{msg} ");
            return true;
        }
        /// <summary>
        /// 重新扫码
        /// </summary>
        /// <param name="sender"></param>
        /// <param name="e"></param>
        public void TrayReScan(object sender, RoutedEventArgs e)
        {
            if (ScanStep == 5)
            {
                ScanStep = 0;
            }
            else
                ShowMsg("非扫码失败状态!");
        }
        /// <summary>
        /// 回车事件重新扫码
        /// </summary>
        /// <param name="sender"></param>
        /// <param name="e"></param>
        public void TrayReScanKeyDown(object sender, System.Windows.Input.KeyEventArgs e)
        {
            if (e.Key == Key.Enter)
            {
                if (ScanStep == 5)
                {
                    ScanStep = 0;
                }
                else
                    ShowMsg("非扫码失败状态!");
            }
        }
        #endregion
        #region 数据读取
        /// <summary>
        /// 读取PLC数据
        /// </summary>
        /// <returns></returns>
        private bool ReadPLC()
        {
            var readPlcToPcResult = commPLC.Read(new ReadFormat() { Address = "DB150.0", Length = 24, TypeCode = AddressType.Int16 });
            if (!readPlcToPcResult.IsSuccess)
            {
                ShowError($"读取PLC->PC失败，{readPlcToPcResult.Message}");
                return false;
            }
            var plcValues = readPlcToPcResult.Results.OfType<short>().ToArray();
            PLCReqScan = plcValues[0] == 1;
            PLCReqCellTemp = plcValues[1] == 1;
            PLCReqOutTray = plcValues[2] == 1;
            PLCReqErrorOutTray = plcValues[2] == 2;
            PLCReqTest = plcValues[3] == 1;
            PLCAuto = plcValues[4] == 1;
            PLCIniStart = plcValues[5] == 1;
            PLCHeart = plcValues[6] == 1;
            PLCAlarm = plcValues[4] == 3;
            PLCReqClear = plcValues[8] == 1;
            PLCReqMaster = plcValues[9] == 1;
            if(PLCAlarm)
            {
                PlcStatus = plcValues[4];
            }
            else
            {
                PlcStatus = plcValues[10];
            }
            IsManual = !PLCAuto;
            PLCNeedleCount = int.Parse(commPLC.Read(new ReadFormat() { Address = "DB150.80", Length = 1, TypeCode = AddressType.Int32 }).Result.ToString());
            NeedleCount = PLCNeedleCount;
            for (int i = 1; i <= plcValues.Length; i++)
            { 
                PLCtoPC.SetSignalStatus(i, plcValues[i - 1]);
                if (PLCAlarm)
                {
                    PLCtoPC.SetSignalStatus(12, 1);
                }
            }
            #region 刷卡逻辑
            string plcName = commPLC.Config.DeviceName;
            var PLCReqCrad = commPLC.Read(new ReadFormat() { Address = "DB153.0", Length = 1, TypeCode = AddressType.Int16 }).Result.CastTo(0) == 1;
            if(PLCReqCrad)
            {
                var readPlcCrad = commPLC.Read(new ReadFormat() { Address = "DB153.2", Length = 15, TypeCode = AddressType.Byte }).Results.OfType<byte>().ToArray();
                var cn = Encoding.ASCII.GetString(readPlcCrad).Replace("\0", "");
                ShowMsg($"[{plcName}]请求登录，读取卡号[{cn}]");
                var (success, workNum, level) = GetLevel(cn);
                if (success)
                {
                    short conveterLevel;
                    switch (level)
                    {
                        case 1: conveterLevel = 1; break;
                        case 2: conveterLevel = 3; break;
                        case 3: conveterLevel = 7; break;
                        case 4: conveterLevel = 15; break;
                        case 5: conveterLevel = 31; break;
                        default: conveterLevel = 31; break;
                    };
                    commPLC.Write(new WriteFormat() { Address = "DB153.50", Value = 1 });
                    commPLC.Write(new WriteFormat() { Address = "DB153.52", Value = conveterLevel });
                    var bytes = Encoding.ASCII.GetBytes(workNum);
                    commPLC.Write(new WriteFormat() { Address = "DB153.54", Values = bytes, Length = 16, TypeCode = AddressType.Byte });
                    ShowMsg($"[{plcName}]登录成功，写入权限[{level}]->[{conveterLevel}],写入工号[{workNum}]");
                }
                else
                {
                    commPLC.Write(new WriteFormat() { Address = "DB153.50", Value = 2 });
                    ShowMsg(($"[{plcName}]登录失败，未找到对应卡号[{cn}]!"));
                }
            }
            #endregion
            var readPcToPlcResult = commPLC.Read(new ReadFormat() { Address = "DB151.0", Length = 11, TypeCode = AddressType.Int32 });
            if (!readPcToPlcResult.IsSuccess)
            {
                ShowError($"读取PC-> PLC失败，{readPlcToPcResult.Message}");
                return false;
            }
            var pcValues = readPcToPlcResult.Results.OfType<short>().ToArray();
            for (int i = 1; i <= pcValues.Length; i++)
            { 
                PCtoPLC.SetSignalStatus(i, pcValues[i - 1]);
            }
            commPLC.Write(new WriteFormat() { Address = "DB151.14", Value = 1 }); 
            return true;
        } 
         private (bool success, string workNum, int level) GetLevel(string cardNum)
        {
            var user = GlobalPara.BaseDA.GetUser_suCardNum(cardNum);
            if (user != null)
            {
                var level = GlobalPara.BaseDA.GetRole(user.suSRID).srJurisdiction;
                ShowMsg($"[{cardNum}]获取成功，工号[{user.suAccountNum}] 等级[{level}]");
                return (true, user.suAccountNum,level.CastTo(0));
                
            }
            else
            {
                ShowMsg($"获取失败,不存在卡号[{cardNum}]");
                return (false, "0000", 0);
            }

        }
       
        private string ScanShowWindow()
        { 
            string cardNo = null; 
            Window window = new Window
            {
                Title = "PLC 登录刷卡",
                Width = 400,
                Height = 200,
                WindowStartupLocation = WindowStartupLocation.CenterScreen,
                WindowStyle = WindowStyle.SingleBorderWindow,
                ResizeMode = ResizeMode.NoResize,
                Topmost = true // 置顶
            };
             
            Grid grid = new Grid();
            window.Content = grid;
            grid.Margin = new Thickness(20);
             
            System.Windows.Controls.TextBox txtCard = new System.Windows.Controls.TextBox
            {
                FontSize = 16,
                IsReadOnly = true,
                HorizontalContentAlignment = HorizontalAlignment.Center,
                VerticalContentAlignment = VerticalAlignment.Center,
                Height = 45,
                Text = "请刷卡..."
            };
            grid.Children.Add(txtCard);
            window.Loaded += (s, e) => txtCard.Focus();

            DispatcherTimer timer = new DispatcherTimer();
            string inputBuffer = "";
            DispatcherTimer inputTimer = new DispatcherTimer();
            inputTimer.Interval = TimeSpan.FromMilliseconds(200);
            inputTimer.Tick += (s, e) =>
            {
                inputTimer.Stop();
                if (!string.IsNullOrWhiteSpace(inputBuffer))
                {
                    cardNo = inputBuffer.Trim();
                    txtCard.Text = $"卡号：{cardNo}";
                    timer.Stop();
                    window.DialogResult = true;
                    window.Close();
                }
            };

            txtCard.TextChanged += (s, e) =>
            {
                inputBuffer = txtCard.Text.Trim();
                inputTimer.Stop();
                inputTimer.Start();
            };
             
            int timeout = 15; 
            timer.Interval = TimeSpan.FromSeconds(1);
            timer.Tick += (s, e) =>
            {
                timeout--;
                window.Title = $"请刷卡 ({timeout}秒后自动关闭)";
                if (timeout <= 0)
                {
                    timer.Stop();
                    window.DialogResult = false;
                    window.Close();
                }
            };
            timer.Start();

            window.ShowDialog();
            return cardNo;
        }
        
        void Main()
        {
            #region 请求扫码
            if (PLCReqScan)
            {
                if (ScanStep == 0)
                {
                    if (!Config.EnableFMS)
                    {
                        TrayCode = "ClearCode";
                        Config.Traycode = TrayCode;
                        WriteConfig(Config);
                        if (Config.EnableMSA)
                        {
                            ScanStep = 10;

                        }
                        else { ScanStep = 2; }
                    }
                    else
                    {
                        if (commTrayScan.Connection(out string msg))
                        {
                            commTrayScan.Init();
                            ScanStep = 1;
                            ShowMsg($"托盘扫码枪开始扫码");
                            //commTrayScan.Run();
                        }
                        else
                            ShowMsg(msg);
                    }
                }
                if (ScanStep == 1)
                {
                    //if (commTrayScan.ReadEnd)
                    {
                        var code = commTrayScan.ReadCode();
                        if (!string.IsNullOrWhiteSpace(code) && !code.Contains("NOREAD") && !code.ToUpper().Contains("NG"))
                        {
                            ShowMsg($"获取托盘条码成功[{code}]");
                            commRMeter.Write(":CALC:AVER:STAT OFF\r\n");
                            ShowMsg("调零功能关闭下发指令成功！");

                            commPVMeter.Write($":VOLT:DC:NULL?\r\n");
                            commNVMeter.Write($":VOLT:DC:NULL?\r\n");
                            Thread.Sleep(50);
                            int.TryParse(commPVMeter.Read().Split(new[] { "\r\n"},StringSplitOptions.None)[0], out int PVisClear);
                            int.TryParse(commNVMeter.Read().Split(new[] { "\r\n" }, StringSplitOptions.None)[0], out int NVisClear);
                            if (PVisClear == 1)
                            {
                                ShowError($"正壳压表零点补偿未关闭，停机报警");
                                commPLC.Write(new WriteFormat() { Address = "DB151.16", Value = 1 });
                                ScanStep = 0;
                                return;
                            }
                            if (NVisClear == 1)
                            {
                                ShowError($"负壳压表零点补偿未关闭，停机报警");
                                commPLC.Write(new WriteFormat() { Address = "DB151.16", Value = 1 });
                                ScanStep = 0;
                                return;
                            }
                            Config.Traycode = TrayCode = code;
                            WriteConfig(Config);
                            ScanStep = 2;
                        }
                        else
                        {
                            ShowError($"获取托盘条码失败[{code}]");
                            ScanStep = 5;
                        }
                    }
                }
                if (ScanStep == 2)
                {
                    if (TrayCode == Config.MasterTrayCode)
                    {
                        TrayType = 2;
                        SetPage(TrayType);
                        for (int i=0;i<MasterData.Count;i++) 
                        {
                            var item = MasterData[i];
                            SetMasterData(new wcs_autoocv_master
                            {
                                ID = item.ID,
                                AllowErrorSet = item.AllowErrorSet,
                                ChannelNo = item.ChannelNo,
                                ErrorSet = 0,
                                NormValue = item.NormValue,
                                OffSet = 0,
                                Result = "",
                                TestTime = item.TestTime,
                                TestValue = 0
                            });
                        }
                        ScanStep = 4;
                        FmsProcessCode = "Tooling";
                        ShowMsg("扫码获取盘类型为校准盘");
                    }
                    else if (TrayCode == Config.ClearTrayCode)
                    {
                        TrayType = 3;
                        SetPage(TrayType);
                        for (int i = 0; i < Config.ChannelCount; i++)
                        {
                            SetClearData(new wcs_autoocv_clear
                            {
                                ID = ClearData[i].ID,
                                ChannelNo = ClearData[i].ChannelNo,
                                MeanValue = 0,
                                Result = "",
                                TestValue = 0,
                                TestTime = ClearData[i].TestTime,
                                NormValue = ClearData[i].NormValue,

                            });
                        }
                        ScanStep = 4;
                        FmsProcessCode = "Tooling";
                        ShowMsg("扫码获取盘类型为清零盘");
                    }
                    else
                    {
                        if (DateTime.Now.TimeOfDay >=new TimeSpan(10, 0, 0) && DateTime.Now.TimeOfDay >= new TimeSpan(22, 0, 0)) 
                        {
                            if (NeedMaster)
                            {
                                ShowError("需要校准，请校准后再进行测试");
                                return;
                            }
                        }
                        if (DateTime.Now.TimeOfDay >= new TimeSpan(22, 0, 0))
                        {
                            if (NeedMaster)
                            {
                                ShowError("需要校准，请校准后再进行测试");
                                return;
                            }
                        }
                        TrayType = 1;
                        SetPage(TrayType);
                        OneTest = true;
                        ScanStep = 3;
                        TestChannel = -1;
                        sigelChannelNGCountR = 0; sigelChannelNGCountV = 0; sigelChannelNGCountPV = 0; sigelChannelNGCountNV = 0;
                        for (int i = 0; i < Config.ChannelCount; i++)
                        {
                            SetOCVData(new wcs_autoocv_test
                            {
                                ID = OCVData[i].ID,
                                TrayCode = TrayCode,
                                ChannelNo = OCVData[i].ChannelNo,
                                BatteryCode = "",
                                Result = "0",
                                CellTemperature = 0,
                                EnvTemperature = 0,
                                NegativePoleV = 0,
                                PositivePoleV = 0,
                                Resistance = 0,
                                Voltage = 0
                            });
                        }
                        ShowMsg("扫码获取盘类型为正常盘");
                    }
                }
                if (ScanStep == 3)
                {
                    if (Config.EnableFMS)
                    {
                        //var codelist1 = GetMESCellList();

                        var result = GlobalPara.FMSApi.queryAssembleInfo(new ZD_queryAssembleInfo { systemCode = Config.DeviceType, houseCode = Config.LineCode, containerCode = TrayCode });
                        if (result.statusCode == 0)
                        {
                            if (!string.IsNullOrWhiteSpace(result.processCode))
                            {
                                FmsProcessCode = result.processCode;
                                var datas = fmsandmesConfig.Where(x => x.FMSCode == result.processCode).ToList();
                                if (datas != null && datas.Count > 0)
                                {
                                    FmsDeviceType = datas.First().FMSCode;
                                    MesInterFaceName = datas.First().MESCode;
                                    if (string.IsNullOrEmpty(MesInterFaceName))
                                    {

                                        ShowError($"获取托盘信息FMS接口失败:"+result.statusMessage);
                                        ScanStep = 6;
                                    }
                                    ShowMsg($"托盘[{TrayCode}]调度获取电芯工序编号成功,{result.processCode+"+"+ FmsDeviceType + "+" + MesInterFaceName}");
                                    //调用mes接口，校验电芯工序
                                    var cellOperation = MESGetCurrentProcessLotResult();
                                    //判断数组中的所有元素是否包含起码一个，如果有则返回true
                                    if (cellOperation.Any(s=>s.Contains(FmsDeviceType)))
                                    {
                                        ShowMsg($"托盘[{TrayCode}]MES获取电芯工序编号成功,与调度对比一致成功！,{result.processCode + "+" + FmsDeviceType + "+" + MesInterFaceName + "+" + string.Join(",", cellOperation)}");
                                    }
                                    else
                                    {
                                        ShowError($"获取托盘信息FMS和MES对比不一致报警！请人工核实！调度返回工序[{result.processCode}]，MES返回工序[{string.Join(",", cellOperation)}]");
                                        ScanStep = 6;
                                    }
                                }
                                else
                                {
                                    ShowError($"获取调度FMS组盘信息接口工序编号失败,请检查,调度工序[{result.processCode}]与本地配置不匹配");
                                    ScanStep = 6;
                                }
                            }
                            else
                            {
                                ShowError($"获取调度FMS组盘信息接口工序编号失败,请检查");
                                ScanStep = 6;
                            }

                            if (ScanStep != 6)
                            {
                                var codelist = JsonConvert.DeserializeObject<List<ZD_Materials>>(result.materials?.ToString());
                                if (codelist != null)
                                {
                                    var formulaconfig = FormulaConfig.Where(x => x.CellType == codelist[0].skuCategory && x.Operation == result.processCode).ToList();
                                    if (formulaconfig.Count > 0)
                                    {
                                        var data = formulaconfig.First();
                                        cellFloat = new CellFloat
                                        {
                                            VMinMax = data.VMinMaxOCV,
                                            NVMinMax = data.NVMinMaxOCV,
                                            PVMinMax = data.PVMinMaxOCV,
                                            IMinMax = data.IMinMaxOCV,
                                            EnvCellTMinMax = data.EnvCellTMinMaxOCV,
                                            CellTMinMax = data.CellTMinMaxOCV
                                        };
                                        if (sfcandoperation.Count == codelist.Count)
                                        {
                                            for (int i = 0; i < codelist.Count; i++)
                                            {
                                                if (!sfcandoperation[codelist[i].skuCode].Contains(FmsDeviceType))
                                                { continue; }
                                                SetOCVData(new wcs_autoocv_test
                                                {
                                                    ID = codelist[i].channel,
                                                    TrayCode = TrayCode,
                                                    ChannelNo = codelist[i].channel,
                                                    BatteryCode = codelist[i].skuCode,
                                                    Result = "0",
                                                    Operation = FmsDeviceType,
                                                });
                                            }
                                            OCVData = GlobalPara.BaseDA.AddOCVBattCodes(OCVData);
                                            ScanStep = 10;
                                            ShowMsg($"托盘[{TrayCode}]调度获取电芯列表成功");
                                        }
                                        else
                                        {
                                            ShowMsg($"调度获取电芯数量与MES不一致！");
                                            ScanStep = 6;
                                        }
                                    }
                                    else
                                    {
                                        ShowMsg($"调度获取电芯规格与本地不一致！");
                                        ScanStep = 6;
                                    }    
                                }
                            }
                        }
                        //if (codelist1 != null)
                        //{
                        //    for (int i = 0; i < Config.ChannelCount; i++)
                        //    {
                        //        SetOCVData(new wcs_autoocv_test
                        //        {
                        //            ID = i + 1,
                        //            TrayCode = TrayCode,
                        //            ChannelNo = i + 1,
                        //            BatteryCode = codelist1[i],
                        //            Result = "0"
                        //        });
                        //    }
                        //    OCVData = GlobalPara.BaseDA.AddOCVBattCodes(OCVData);
                        //    ScanStep = 10;
                        //    ShowMsg($"托盘[{TrayCode}]MES获取电芯列表成功");
                        //}
                        else
                        {
                            ShowError($"获取托盘信息FMS接口失败");
                            ScanStep = 6;
                        }

                    }
                    else
                    {
                        for (int i = 0; i < OCVData.Count; i++)
                        {
                            SetOCVData(new wcs_autoocv_test
                            {
                                ID = i + 1,
                                TrayCode = TrayCode,
                                ChannelNo = i + 1,
                                BatteryCode = "TestCode" + DateTime.Now.ToString("yyyyMMddHHmm") + (i + 1).ToString("00"),
                                Result = "0"
                            });
                        }
                        FormulaConfig = Config.OCVConfigs;
                        var data = FormulaConfig.First();
                        cellFloat = new CellFloat
                        {
                            VMinMax = data.VMinMaxOCV,
                            NVMinMax = data.NVMinMaxOCV,
                            PVMinMax = data.PVMinMaxOCV,
                            IMinMax = data.IMinMaxOCV,
                            EnvCellTMinMax = data.EnvCellTMinMaxOCV,
                            CellTMinMax = data.CellTMinMaxOCV
                        };
                        OCVData = GlobalPara.BaseDA.AddOCVBattCodes(OCVData);
                        ScanStep = 10;
                    }
                }
                if (ScanStep == 4)
                {
                    switch (TrayType)
                    {
                        case 2:
                            if (commPLC.Write(new WriteFormat() { Address = "DB151.0", Value = 4 }).IsSuccess)
                                ShowMsg($"校准盘写入盘类型至PLC成功");
                            else
                                ShowError($"校准盘写入盘类型至PLC失败");
                            break;
                        case 3:
                            if (commPLC.Write(new WriteFormat() { Address = "DB151.0", Value = 3 }).IsSuccess)
                                ShowMsg($"清零盘写入盘类型至PLC成功");
                            else
                                ShowError($"清零盘写入盘类型至PLC失败");
                            break;
                    } 
                }
                if (ScanStep == 5)
                {
                    if (commPLC.Write(new WriteFormat() { Address = "DB151.0", Value = 2 }).IsSuccess)
                        ShowMsg($"托盘扫码失败，写入PLC成功");
                    else
                        ShowError($"托盘扫码失败，写入PLC失败");

                }
                if (ScanStep == 6)
                {
                    if (commPLC.Write(new WriteFormat() { Address = "DB151.16", Value = 1 }).IsSuccess)
                        ShowMsg($"托盘扫码成功，MES校验失败，停机报警写入PLC成功");
                    else
                        ShowError($"托盘扫码成功，MES校验失败，停机报警写入PLC失败");
                }
                if (ScanStep == 10)
                {
                    if (commPLC.Write(new WriteFormat() { Address = "DB151.0", Value = 1 }).IsSuccess)
                        ShowMsg($"托盘扫码成功，写入PLC成功");
                    else
                        ShowError($"托盘扫码成功，写入PLC失败");
                }
            }
            else { ScanStep = 0; }
            #endregion
            #region 请求测试
            if (PLCReqTest)
            {
                if (Config.EnableMSA)
                {
                    ShowMsg($"进入MSA测试模式，测试次数[{config.MSACount}]");
                    TestMode = "MSA测试";
                    MSALocalTest();
                }
                else
                {
                    if (StartTestStep == 0)
                    {
                        if (PLCNeedleCount >= Config.NeedleCountLife)
                        {
                            commPLC.Write(new WriteFormat() { Address = "DB151.16", Value = 1 });
                            ShowError($"探针使用次数达到上限，设定值[{Config.NeedleCountLife}]");
                            return;
                        }
                        if (TrayType == 1)
                        {
                            StartTestStep = 1;
                        }
                    }
                    if (StartTestStep == 1)
                    {
                        if (openClass)
                        {
                            if (!OpenClassThreeTest())
                            {
                                commPLC.Write(new WriteFormat() { Address = "DB151.16", Value = 1 });
                                return;
                            }
                        }
                        ShowMsg("开始测试");
                        if (Config.CellTemperatureCOM.Enanble)
                        {
                            ShowMsg("开始读取温度");
                            if (string.IsNullOrWhiteSpace(strT))
                            {
                                Thread.Sleep(100);
                                return;
                            }
                            var CellT = GetTemperatures(strT, 1);
                            for (int i = 0; i < CellT.Count; i++)
                            {
                                OCVData[i].CellTemperature = float.Parse(CellT[i].ToString());
                            }
                        }
                        for (int i = 0; i < Config.ChannelCount; i++)
                        {
                            if (TestChannel >= 0 && TestChannel < Config.ChannelCount)
                                i = TestChannel;
                            else if (TestChannel == Config.ChannelCount)
                            {
                                TestChannel = -1;
                                continue;
                            }

                            int channel = i + 1;
                            var test = new wcs_autoocv_test()
                            {
                                ChannelNo = channel,
                                BatteryCode = OCVData[i].BatteryCode,
                                ID = OCVData[i].ID,
                                CellTemperature = OCVData[i].CellTemperature,
                                TrayCode = TrayCode,
                                Operation = FmsDeviceType,
                            };

                            //通道为空，直接跳过
                            if (string.IsNullOrWhiteSpace(test.BatteryCode))
                            {
                                continue;
                            }
                            if (SetChannelDPJ(channel))
                            {
                                ShowMsg($"电芯[{test.BatteryCode}]，开始测试！");
                                var value = ReadVI(channel);
                                if (Config.VoltaPMeterConfig.Enanble)
                                {
                                    float nv = value[0];
                                    test.PositivePoleV = nv;
                                    if (!cellFloat.PVMinMax.IsInRange(test.PositivePoleV))
                                    {
                                        test.Result = "正极壳压NG,";
                                        ShowMsg($"正极壳压NG[{nv}]，超限");
                                    }
                                    else
                                    {
                                        test.Result = "OK";
                                        ShowMsg($"正极壳压[{nv}]");
                                    }
                                }
                                if (Config.VoltaNMeterConfig.Enanble)
                                {
                                    float nv = value[1];
                                    test.NegativePoleV = nv;
                                    keya = nv;
                                    if (!cellFloat.NVMinMax.IsInRange(nv))
                                    {
                                        test.Result = test.Result == "OK" ? "负极壳压NG," : test.Result += "负极壳压NG,";
                                        ShowMsg($"负极壳压NG[{nv}],超限");
                                    }
                                    else
                                    {
                                        test.Result = test.Result == "OK" ? "OK" : test.Result;
                                        ShowMsg($"负极壳压[{nv}]");
                                    }
                                }
                                if (Config.ResistanceMeterConfig.Enanble)
                                {
                                    float r = value[2];
                                    if (Config.EnableOffset && r > 0)
                                    {
                                        ShowMsg($"启用手动补偿值[{r + Offsets[i]}]=[{r}]+[{Offsets[i]}]");
                                        r += Offsets[i];
                                    }
                                    test.Resistance = r;
                                    if (!cellFloat.IMinMax.IsInRange(r))
                                    {
                                        test.Result = test.Result == "OK" ? "内阻NG," : test.Result += "内阻NG,";
                                        ShowMsg($"内阻NG[{r}]");
                                    }
                                    else
                                    {
                                        test.Result = test.Result == "OK" ? "OK" : test.Result;
                                        ShowMsg($"内阻[{r}]");
                                    }

                                    float v = value[3];
                                    test.Voltage = v;
                                    if (v < 0)
                                    {
                                        commPLC.Write(new WriteFormat() { Address = "DB151.16", Value = 1 });
                                        ShowError($"通道[{channel}]电池放反报警，请人工处理");
                                        //Stop();
                                        //IsRunning = false;
                                        BtnStop_Click(BtnStop,null);
                                    }
                                    if (keya > v)
                                    {
                                        commPLC.Write(new WriteFormat() { Address = "DB151.26", Value = 1 });
                                        ShowError($"通道[{channel}]壳压大于电压,请人工处理!");
                                        //Stop();
                                        //IsRunning = false;
                                        BtnStop_Click(BtnStop, null);
                                    }
                                    if (!cellFloat.VMinMax.IsInRange(v))
                                    {
                                        test.Result = test.Result == "OK" ? "电压NG," : test.Result += "电压NG,";
                                        ShowMsg($"极柱电压NG[{v}]");
                                    }
                                    else
                                    {
                                        test.Result = test.Result == "OK" ? "OK" : test.Result;
                                        ShowMsg($"极柱电压[{v}]");
                                    }
                                    #region 通道同值判断
                                    if (OCVData.Where(x => x.Voltage == v && x.Voltage != 0).Count() >= Config.EqualValueNGMax)
                                    {
                                        commPLC.Write(new WriteFormat() { Address = "DB151.16", Value = 1 });
                                        ShowError($"多个电池相同电压报警[{v}]");
                                        TestChannel = i + 1;
                                        return;
                                    }
                                    if (OCVData.Where(x => x.Resistance == v && x.Resistance != 0).Count() >= Config.EqualValueNGMax)
                                    {
                                        commPLC.Write(new WriteFormat() { Address = "DB151.16", Value = 1 });
                                        ShowError($"多个电池相同内阻报警[{v}]");
                                        TestChannel = i + 1;
                                        return;
                                    }
                                    if (OCVData.Where(x => x.NegativePoleV == v && x.NegativePoleV != 0).Count() >= Config.EqualValueNGMax)
                                    {
                                        commPLC.Write(new WriteFormat() { Address = "DB151.16", Value = 1 });
                                        ShowError($"多个电池相同负极壳压报警[{v}]");
                                        TestChannel = i + 1;
                                        return;
                                    }
                                    if (OCVData.Where(x => x.PositivePoleV == v && x.PositivePoleV != 0).Count() >= Config.EqualValueNGMax)
                                    {
                                        commPLC.Write(new WriteFormat() { Address = "DB151.16", Value = 1 });
                                        ShowError($"多个电池相同正极壳压报警[{v}]");
                                        TestChannel = i + 1;
                                        return;
                                    }
                                    #endregion
                                }
                                if (Config.CellTemperatureCOM.Enanble)
                                {
                                    if (!cellFloat.CellTMinMax.IsInRange(test.CellTemperature))
                                    {
                                        test.Result = test.Result == "OK" ? "电池温度NG," : test.Result += "电池温度NG,";
                                        ShowMsg($"电池温度NG[{test.CellTemperature}]");
                                    }
                                    else
                                    {
                                        test.Result = test.Result == "OK" ? "OK" : test.Result;
                                        ShowMsg($"电池温度[{test.CellTemperature}]");
                                    }
                                }
                                if (test.Result == "OK")
                                {
                                    NGCellReTest = 0;
                                    TestChannel = -1;
                                    ShowMsg($"通道[{channel}]测试OK");
                                    commPLC.Write(new WriteFormat { Address = "DB151.6", Value = 1 });
                                }
                                else
                                {
                                    //单通道NG重测三次
                                    if (NGCellReTest < Config.CellNGRepCount)
                                    {
                                        i--;
                                        NGCellReTest++;
                                        TestChannel = i + 1;
                                        commPLC.Write(new WriteFormat() { Address = "DB151.6", Value = 2 });
                                        ShowMsg($"通道[{channel}]测试NG，重测[{NGCellReTest}]次");
                                        test.TestTime = DateTime.Now;
                                        SetOCVData(test);
                                        return;
                                    }
                                    else
                                    {
                                        NGCellCount++;
                                        NGCellReTest = 0;
                                        ChannelNGCount[channel - 1]++;
                                        TestChannel = i + 1;
                                        test.TestTime = DateTime.Now;
                                        SetOCVData(test);
                                        if (test.Result.Contains("电压"))
                                        {
                                            sigelChannelNGCountV++;
                                            //ChannelNGCountV[channel - 1]++;
                                        }
                                        else if (test.Result.Contains("内阻"))
                                        {
                                            sigelChannelNGCountR++;
                                            //ChannelNGCountR[channel - 1]++;
                                        }
                                        else if (test.Result.Contains("正极壳压"))
                                        {
                                            sigelChannelNGCountPV++;
                                            //ChannelNGCountPV[channel - 1]++;
                                        }
                                        else if (test.Result.Contains("负极壳压"))
                                        {
                                            sigelChannelNGCountNV++;
                                            //ChannelNGCountNV[channel - 1]++;
                                        }
                                        if (sigelChannelNGCountV > Config.SigelChannelNgCountV)
                                        {
                                            commPLC.Write(new WriteFormat() { Address = "DB151.16", Value = 1 });
                                            ShowError($"单盘通道电压NG累计[{ChannelNGCount[channel - 1]}]次，报警停机");
                                            return;
                                        }
                                        if (sigelChannelNGCountR > Config.SigelChannelNgCountR)
                                        {
                                            commPLC.Write(new WriteFormat() { Address = "DB151.16", Value = 1 });
                                            ShowError($"单盘通道内阻NG累计[{ChannelNGCount[channel - 1]}]次，报警停机");
                                            return;
                                        }
                                        if (sigelChannelNGCountPV > Config.SigelChannelNgCountPV)
                                        {
                                            commPLC.Write(new WriteFormat() { Address = "DB151.16", Value = 1 });
                                            ShowError($"单盘通道正极壳压NG累计[{ChannelNGCount[channel - 1]}]次，报警停机");
                                            return;
                                        }
                                        if (sigelChannelNGCountNV > Config.SigelChannelNgCountNV)
                                        {
                                            commPLC.Write(new WriteFormat() { Address = "DB151.16", Value = 1 });
                                            ShowError($"单盘通道负极壳压NG累计[{ChannelNGCount[channel - 1]}]次，报警停机");
                                            return;
                                        }
                                        if (ChannelNGCount[channel - 1] > Config.ChannelNgLjCount)
                                        {
                                            commPLC.Write(new WriteFormat() { Address = "DB151.16", Value = 1 });
                                            ShowError($"今日通道[{channel}]累计NG[{ChannelNGCount[channel - 1]}]次，报警停机");
                                            return;
                                        }
                                        //if (ChannelNGCountV[channel - 1] > Config.ChannelNgCountV)
                                        //{
                                        //    commPLC.Write(new WriteFormat() { Address = "DB151.16", Value = 1 });
                                        //    ShowError($"指定时间内通道[{channel}]累计电压NG[{ChannelNGCount[channel - 1]}]次，报警停机");
                                        //    return;
                                        //}
                                        //if (ChannelNGCountR[channel - 1] > Config.ChannelNgCountR)
                                        //{
                                        //    commPLC.Write(new WriteFormat() { Address = "DB151.16", Value = 1 });
                                        //    ShowError($"指定时间内通道[{channel}]累计内阻NG[{ChannelNGCount[channel - 1]}]次，报警停机");
                                        //    return;
                                        //}
                                        //if (ChannelNGCountPV[channel - 1] > Config.ChannelNgCountPV)
                                        //{
                                        //    commPLC.Write(new WriteFormat() { Address = "DB151.16", Value = 1 });
                                        //    ShowError($"指定时间内通道[{channel}]累计正极壳压NG[{ChannelNGCount[channel - 1]}]次，报警停机");
                                        //    return;
                                        //}
                                        //if (ChannelNGCountNV[channel - 1] > Config.ChannelNgCountNV)
                                        //{
                                        //    commPLC.Write(new WriteFormat() { Address = "DB151.16", Value = 1 });
                                        //    ShowError($"指定时间内通道[{channel}]累计负极壳压NG[{ChannelNGCount[channel - 1]}]次，报警停机");
                                        //    return;
                                        //}
                                        ShowError($"通道[{channel}]重测[{Config.CellNGRepCount}]次后NG，请人工处理");
                                       
                                        commPLC.Write(new WriteFormat() { Address = "DB151.16", Value = 1 });
                                        return;
                                    }

                                }
                                test.TestTime = DateTime.Now;
                                test.EnvTemperature = EnvTemperature;
                                GlobalPara.BaseDA.UpdateBatt(test);
                                GlobalPara.BaseDA.InserProductionLog(new wcs_device_production_log
                                {
                                    Count = 1,
                                    DeviceID = Config.DeviceId,
                                    OperationTime = DateTime.Now,
                                    OperationType = FmsDeviceType,
                                    Result = test.Result == "OK" ? 1 : 0
                                });
                                SetOCVData(test);
                            }
                            else 
                            {
                                ShowError($"通道切换失败[{channel}]");
                                BtnStop_Click(BtnStop, null);
                            }
                        }

                        if (backMaster && RetestCount < Config.MasterRetestCount && Config.EnableCheck)
                        {
                            RetestCount++;
                            foreach (var item in OCVData)
                            {
                                wcs_autoocv_test testData = new wcs_autoocv_test();
                                testData.Resistance = item.Resistance;
                                testData.Voltage = item.Voltage;
                                testData.ChannelNo = item.ChannelNo;
                                CheckData.Add(testData);
                            }
                            if (RetestCount < Config.MasterRetestCount)
                            {
                                if (commPLC.Write(new WriteFormat() { Address = "DB151.8", Value = 3 }).IsSuccess)
                                    ShowMsg($"Master后自检托盘重测写入PLC成功");
                                else
                                    ShowError($"Master后自检托盘重测写入PLC失败");
                            }
                            else
                            {

                                var data = CheckData.GroupBy(x => x.ChannelNo).OrderBy(g => g.Key);
                                foreach (var item in data)
                                {
                                    int channel = item.Key;
                                    List<float> Voltage = item.Select(t => t.Voltage).ToList();
                                    List<float> Resistance = item.Select(t => t.Resistance).ToList();
                                    if (Voltage.Max() - Voltage.Min() < Config.MasterCheckSetV)
                                    {
                                        vNg++;
                                        commPLC.Write(new WriteFormat() { Address = "DB151.16", Value = 1 });
                                        ShowError($"Master后自检通道[{channel}]电压相差超出上限-{Config.MasterCheckSetV}，请人工处理");
                                    }
                                    if (Resistance.Max() - Resistance.Min() < Config.MasterCheckSetR)
                                    {
                                        rNg++;
                                        commPLC.Write(new WriteFormat() { Address = "DB151.16", Value = 1 });
                                        ShowError($"Master后自检通道[{channel}]内阻相差超出上限-{Config.MasterCheckSetR}，请人工处理");
                                    }
                                }
                                if (vNg == 0 && rNg == 0)
                                {
                                    RetestCount = 0;
                                    CheckData.Clear();
                                    backMaster = false;
                                    ShowMsg($"Master后自检成功");
                                }
                            }
                        }

                        if (NGCellCount >= Config.CellNGMax && OneTest)
                        {
                            ShowMsg($"电池NG数达到最大值[{NGCellCount}]，整盘重测");
                            TrayReTest = true;
                            StartTestStep = 100;
                        }
                        else
                        {
                            if (Config.EnableMes)
                                StartTestStep = 99;
                            else
                                StartTestStep = 100;
                        }
                        SaveTestExcelFile(OCVData);
                        GlobalPara.BaseDA.AddOCVTestH(OCVData);
                        NGCellCount = 0;
                    }
                    if (StartTestStep == 99)
                    {
                        if (UploadTestData( ))
                        {
                            StartTestStep = 100;
                            ShowMsg($"测试结束，上传MES成功");
                            if (config.EnableFMS)
                            {
                                var result = GlobalPara.FMSApi.catlProcessFinishedByDevice(new ZD_catIProcessFinishedByDevice
                                {
                                    systemCode = Config.DeviceType,
                                    houseCode = Config.LineCode,
                                    processCode = Config.DeviceType,
                                    locationCode = Config.DeviceType,
                                    resource = Config.Resource,
                                    resourceTier = 1,
                                    containerCode = trayCode
                                });
                                if (result.statusCode == 0)
                                {
                                    ShowMsg($"测试完成上传调度成功");
                                }
                                else
                                {
                                    StartTestStep = 102;
                                    ShowMsg($"测试完成上传调度失败:" + result.stautsMessage);
                                }
                            }
                        }
                        else
                        {
                            StartTestStep = 101;
                            ShowError($"测试结束，上传MES失败");
                        }
                    }
                    if (StartTestStep == 100)
                    {
                        if (TrayReTest && OneTest)
                        {
                            if (commPLC.Write(new WriteFormat() { Address = "DB151.8", Value = 3 }).IsSuccess)
                            {
                                ShowMsg($"托盘重测写入PLC成功");
                                OneTest = false;
                                TrayReTest = false;
                                StartTestStep = 0;
                            }
                            else
                                ShowError($"托盘重测写入PLC失败");
                        }
                        else
                        {
                            if (commPLC.Write(new WriteFormat() { Address = "DB151.8", Value = 1 }).IsSuccess)
                            {
                                ShowMsg($"总测试结束写入PLC成功");
                            }
                            else
                            {
                                ShowError($"总测试结束写入PLC失败");
                            }
                        }
                    }
                    if (StartTestStep == 101)
                    {
                        if (commPLC.Write(new WriteFormat() { Address = "DB151.8", Value = 2 }).IsSuccess)
                        {
                            ShowMsg($"总测试结束，MES上传失败写入PLC成功");
                        }
                        else
                        {
                            ShowError($"总测试结束，MES上传失败写入PLC失败");
                        }
                    }
                    if (StartTestStep == 102)
                    {
                        if (commPLC.Write(new WriteFormat() { Address = "DB151.8", Value = 2 }).IsSuccess)
                        {
                            ShowMsg($"总测试结束，上传调度FMS失败写入PLC成功");
                        }
                        else
                        {
                            ShowError($"总测试结束，上传调度FMS失败写入PLC失败");
                        }
                    }
                }
            }
            else { StartTestStep = 0; }
            #endregion
            #region 请求出盘
            if (PLCReqOutTray||PLCReqErrorOutTray)
            {
                if (EndTestStep == 0)
                {
                    if (PLCReqErrorOutTray)
                    {
                        EndTestStep = 99;
                    }
                    else
                    {
                        EndTestStep = 100;
                    }
                }
                if (EndTestStep == 99)
                {
                    TrayCode = Config.Traycode = "";
                    WriteConfig(Config);
                    OCVData = GlobalPara.BaseDA.ClearOcvTest(Config.ChannelCount);
                    if (commPLC.Write(new WriteFormat() { Address = "DB151.2", Value = 1 }).IsSuccess)
                        ShowError($"PLC异常出盘回复成功");
                    else
                        ShowError($"PLC异常出盘回复失败");

                }
                if (EndTestStep == 100)
                {
                    if (commPLC.Write(new WriteFormat() { Address = "DB151.2", Value = 1 }).IsSuccess)
                    { 
                        TrayCode = Config.Traycode = "";
                        WriteConfig(Config);
                        OCVData = GlobalPara.BaseDA.ClearOcvTest(Config.ChannelCount);
                        ShowMsg($"总测试结束，允许出盘写入PLC成功");
                    }
                    else
                        ShowError($"总测试结束，允许出盘写入PLC失败");
                }
            }
            else { EndTestStep = 0; }
            #endregion
            #region 请求清零

            if (PLCReqClear)
            {
                if (StartClearStep==0)
                {
                    int ClearNGCount = 0; 
                    ShowMsg("设备开始计算清零值");
                    for (int i = 0; i < Config.ChannelCount; i++)
                    {
                        int channel = i + 1;
                        var testClear = new wcs_autoocv_clear() { ChannelNo = channel, ID = channel };
                        if (SetChannelDPJ(channel))
                        {
                            float testValue = ReadR(commRMeter, channel)[0];
                            testClear.NormValue = ClearData[i].NormValue;
                            if (testValue > testClear.NormValue || testValue == -1E12)
                            {
                                ShowError($"通道[{channel}]测试值[{testValue}]不在标准值[{testClear.NormValue}]的正负范围内");
                                testClear.Result = "NG";
                                ClearNGCount++;
                            }
                            else
                            {
                                ShowMsg($"通道[{channel}]测试值[{testValue}]");
                                testClear.Result = "OK";
                                testClear.TestValue = testValue; 
                                ShowMsg($"通道[{channel}开始清零]");
                                commRMeter.Write($":ADJ:ZERO:MULT? {channel}\r\n");
                                Thread.Sleep(1500);
                                string result = commRMeter.Read();
                                if (result.Contains("PASS"))
                                {
                                    ShowMsg($"通道[{channel}]清零成功");
                                    commRMeter.Write($":ADJust:ZERO:MULTiple:REFLect\r\n");
                                }
                                else
                                {
                                    ShowError($"通道[{channel}]清零失败");
                                    commRMeter.Write($":ADJust:ZERO:MULTiple:CLEar\r\n");
                                }
                            }
                            testClear.TestTime = DateTime.Now;
                            SetClearData(testClear);
                        }
                        else { ShowError($"通道切换失败[{channel}]"); }
                    }
                    if (ClearNGCount > 0)
                    { 
                        commPLC.Write(new WriteFormat { Address = "DB151.16", Value = 1 });
                        StartClearStep = 99;
                    }
                    else
                    {
                        //var mean = (float)Math.Round(ClearData.Average(p => p.TestValue), 5);
                        //ShowMsg($"清零平均值[{mean}]");
                        //var clearChannel = clearData.Aggregate((x, y) => Math.Abs(x.TestValue - mean) < Math.Abs(y.TestValue - mean) ? x : y);
                        //ShowMsg($"清零通道[{clearChannel.ChannelNo}]");
                        //Config.ClearChannel = clearChannel.ChannelNo;
                        //WriteConfig(Config);
                        //for (int i = 0; i < Config.ChannelCount; i++)
                        //{  
                        //    SetClearData(new wcs_autoocv_clear
                        //    {
                        //        ID = ClearData[i].ID,
                        //        ChannelNo = ClearData[i].ChannelNo,
                        //        MeanValue = mean,
                        //        Result = ClearData[i].Result,
                        //        TestValue = ClearData[i].TestValue,
                        //        TestTime = ClearData[i].TestTime,
                        //        NormValue = ClearData[i].NormValue,

                        //    });
                        //}
                        //GlobalPara.BaseDA.AddOCVClearH(ClearData);
                        //ShowMsg("设备开始清零");
                        //if (SetChannelDPJ(Config.ClearChannel))
                        //{
                        //    commRMeter.Write(":ADJ?");
                        //    Thread.Sleep(1500);
                        //    string result = commRMeter.Read();
                        //    if (result.Contains("PASS"))
                        //    {
                        //        ShowMsg("设备清零成功");
                        //        GlobalPara.BaseDA.UpdateClearData(ClearData); 
                        //        StartClearStep = 100;
                        //    }
                        //    else
                        //    {
                        //        ShowError("设备清零失败");
                        //        commPLC.Write(new WriteFormat { Address = "DB151.16", Value = 1 });
                        //        StartClearStep = 99;
                        //    }
                        //}
                        //else { ShowError($"清零通道切换失败[{Config.ClearChannel}]"); }
                        //SaveClearExcelFile(ClearData);
                        ShowMsg("清零测试成功，开始容值、阻抗自检测试！");
                        if (!TestImpAndCap())
                        { 
                            ShowError("容值/阻抗检测失败 停机报警！");
                            commPLC.Write(new WriteFormat { Address = "DB151.16", Value = 1 });
                            return;
                        }
                        else
                        {
                            ShowMsg("阻抗/容值模式检测通过！");
                            GlobalPara.BaseDA.UpdateClearData(ClearData);
                            SaveClearExcelFile(ClearData);
                            StartClearStep = 100;
                        }
                        NeedClear = false;
                    }
                }
                if (StartClearStep == 99)
                {
                    if (commPLC.Write(new WriteFormat() { Address = "DB151.8", Value = 2 }).IsSuccess)
                    {
                        ShowError($"设备清零失败发送PLC成功，请人工检修");
                    }
                    else
                    {
                        ShowError($"设备清零失败发送PLC失败，请检查");
                    }
                }
                if (StartClearStep == 100)
                {
                    var result = GlobalPara.FMSApi.noticeTakeOutByDevice(new ZD_noticeTakeOutByDevice
                    {
                        systemCode = Config.DeviceType,
                        houseCode = Config.LineCode,
                        deviceCode = Config.DeviceType+"QL",
                        moveType = 0,
                        containerCode = Config.ClearTrayCode
                    });
                    if (result.statusCode == 0)
                    {
                        ShowMsg("清零工装申请出盘成功!");
                        StartClearStep = 101;
                    }
                    else
                    {
                        ShowError($"清零工装申请出盘失败!{result.statusMessage}");
                        StartClearStep = 102;
                    }
                }
                if(StartClearStep == 101)
                {
                    if (commPLC.Write(new WriteFormat() { Address = "DB151.8", Value = 1 }).IsSuccess)
                    {
                        ShowMsg($"测试结束写入PLC成功");
                    }
                    else
                    {
                        ShowError($"测试结束写入PLC失败");
                    }
                }
                if (StartClearStep == 102)
                {
                    if (commPLC.Write(new WriteFormat() { Address = "DB151.8", Value = 2 }).IsSuccess)
                    {
                        ShowMsg($"清零之后校准工装预约失败，出盘失败写入PLC成功");
                    }
                    else
                    {
                        ShowError($"清零之后校准工装预约失败，出盘失败写入PLC失败");
                    }
                }

            }
            else { StartClearStep = 0; }
            #endregion
            #region 请求校准
            if (PLCReqMaster)
            {
                if (StartMasterStep==0)
                {
                    int MasterNGCount = 0;
                    int MasterOKCount = 0;
                    int NGMasterReTest = 0;
                    ShowMsg($"校准模式");
                    
                    for (int a = 0; a < Config.MasterCheckCount; a++)
                    {
                        MasterOKCount = 0;
                        ShowMsg($"第{(a+1)}遍Master测试开始测试。");
                        for (int i = 0; i < Config.ChannelCount; i++)
                        {
                            int channel = i + 1;
                            if (SetChannelDPJ(channel))
                            {
                                float testValue = ReadR(commRMeter, channel)[0];
                                float normValue = MasterData[i].NormValue;
                                float allowErrorSet = MasterData[i].AllowErrorSet;
                                float errorSet = Math.Abs(normValue - testValue - Offsets[i]);
                                SetMasterData(new wcs_autoocv_master
                                {
                                    ID = MasterData[i].ID,
                                    ChannelNo = MasterData[i].ChannelNo,
                                    Result = errorSet > allowErrorSet ? "NG" : "OK",
                                    TestValue = testValue,
                                    TestTime = DateTime.Now,
                                    NormValue = MasterData[i].NormValue,
                                    AllowErrorSet = MasterData[i].AllowErrorSet,
                                    OffSet = MasterData[i].OffSet,
                                    ErrorSet = errorSet
                                });
                                if (MasterData[i].Result == "OK")
                                    MasterOKCount++;
                            }
                            else { ShowError($"通道切换失败[{channel}]"); }
                        }

                        GlobalPara.BaseDA.AddOCVMasterH(MasterData);
                        
                        if (MasterOKCount == Config.ChannelCount)
                        {
                            ShowMsg("设备校准成功，允许测试");
                            GlobalPara.BaseDA.UpdateMasterData(MasterData);
                            NeedMaster = false;
                            Config.LastMasterTime = DateTime.Now;
                            OneTest = true;
                            StartMasterStep = 100;
                        }
                        else
                        {
                            commPLC.Write(new WriteFormat { Address = "DB151.16", Value = 1 });
                            StartMasterStep = 99;
                        }
                        SaveMasterExcelFile(MasterData);
                        if(a < Config.MasterCheckCount - 1) { MasterData = GlobalPara.BaseDA.ClearMasterTest(Config.ChannelCount);}
                        

                        if (StartMasterStep == 99) break;
                    }
                       
                }
                if (StartMasterStep==99)
                {
                    ShowError("设备校准失败，请人工检修");
                }
                if (StartMasterStep==100)
                {
                    if (Config.EnableMes)
                    {
                        bool isSucces = UploadMasterData();
                        if (isSucces)
                        {
                            var result = GlobalPara.FMSApi.noticeTakeOutByDevice(new ZD_noticeTakeOutByDevice
                            {
                                systemCode = Config.DeviceType,
                                houseCode = Config.LineCode,
                                deviceCode = Config.DeviceType+"JZ",
                                moveType = 0,
                                containerCode = Config.MasterTrayCode
                            });
                            if (result.statusCode==0) 
                            {
                                MasterData = GlobalPara.BaseDA.ClearMasterTest(Config.ChannelCount);
                                StartMasterStep = 101;
                                ShowMsg("校准工装出盘成功!");
                            }
                            else
                            {
                                ShowError($"校准工装出盘失败!{result.statusMessage}");
                                StartMasterStep = 102;
                            }     
                        }
                        else
                        {
                            StartMasterStep = 102;
                        }
                    }
                    else
                    {
                        MasterData = GlobalPara.BaseDA.ClearMasterTest(Config.ChannelCount);
                        StartMasterStep = 101;
                    }
                }
                if(StartMasterStep == 101)
                {
                    backMaster = true; vNg = 0; rNg = 0;
                    if (commPLC.Write(new WriteFormat() { Address = "DB151.8", Value = 1 }).IsSuccess)
                    {
                        ShowMsg($"校准结束写入PLC成功");
                    }
                    else
                    {
                        ShowError($"校准结束写入PLC失败");
                    }
                }
                if (StartMasterStep == 102)
                {
                    if (commPLC.Write(new WriteFormat() { Address = "DB151.8", Value = 2 }).IsSuccess)
                    {
                        ShowMsg($"校准失败写入PLC成功");
                    }
                    else
                    {
                        ShowError($"校准失败写入PLC失败");
                    }
                }

            }
            else { StartMasterStep = 0; }
            #endregion
        }
        #region 读取电压、内阻、正负极壳压
        float[] ReadVI(int channel)
        {
            try
            {
                if (!commRMeter.IsConnectIp)
                {
                    commPLC.Write(new WriteFormat() { Address = "DB151.16", Value = 1 });
                    ShowError($"内阻表连接失败，报警停机，请检查仪表网络");
                    BtnStop_Click(BtnStop, null);
                }
                if (!commPVMeter.IsConnectIp)
                {
                    commPLC.Write(new WriteFormat() { Address = "DB151.16", Value = 1 });
                    ShowError($"正壳压表连接失败，报警停机，请检查仪表网络");
                    BtnStop_Click(BtnStop, null);
                }
                if (!commNVMeter.IsConnectIp)
                {
                    commPLC.Write(new WriteFormat() { Address = "DB151.16", Value = 1 });
                    ShowError($"负壳压表连接失败，报警停机，请检查仪表网络");
                    BtnStop_Click(BtnStop, null);
                }

                float valuePV = 0f; float valueNV = 0f;
                float valueR = 0f; float valueV = 0f;

                for (int i = 0; i < 3; i++)
                {
                    commRMeter.Write($":ADJ:ZERO:MULT:CH {channel}");
                    //commRMeter.Write("*TRG");
                    //commRMeter.Write(":FETCH?");
                    commRMeter.Write(":Read?\r\n");
                    commPVMeter.Write(":Read?\r\n");
                    commNVMeter.Write(":Read?\r\n");
                    Thread.Sleep(150);

                    string responsePV = commPVMeter.Read();
                    string responseNV = commNVMeter.Read();
                    string responseR = commRMeter.Read();

                    float.TryParse(responsePV, out  valuePV);
                    float.TryParse(responseNV, out  valueNV);

                    var result = responseR.Split(',');
                    if(result.Length >= 2)
                    {
                        float.TryParse(result[0], out valueR);
                        float.TryParse(result[1], out valueV);
                    }
                    else
                    {
                        ShowError($"读取内阻表数据失败，解析内阻表数据长度为{result.Length}");
                        valueR = 0f; valueV = 0f;
                    }
                    
                    if(valueNV != 0f && valueR != 0f && valueV != 0f)
                    {
                        break;
                    }

                }

                return new float[]
                {
                    valuePV>9999 ? 0 : (float)Math.Round(valuePV, 5),
                    valueNV>9999 ? 0 : (float)Math.Round(valueNV, 5),
                    valueR>9999 ? 0 : (float)Math.Round(valueR*1000, 5),
                    valueV>9999 ? 0 : (float)Math.Round(valueV, 5)
                };

            }
            catch (Exception ex)
            {
                ShowError($"读取通道_{channel}电池数据异常,信息：{ex.Message}");
                return new float[] {0f,0f,0f,0f};
            }
        }

        
        private float ReadV(CommunicationBase comm)
        {
            try
            {
                comm.Write(":Read?\r\n");
                Thread.Sleep(100);
                string result = comm.Read();
                float.TryParse(result, out float value);

                float v = value * 1000;
                return v > 9999 ? 0 : (float)Math.Round(v, 4);
            }
            catch (Exception)
            {

                return 0f;
            }
        }
        private float[] ReadR(CommunicationBase comm, int channel)
        {
            try
            {
                comm.Write($":ADJ:ZERO:MULT:CH {channel}");
                //comm.Write("*TRG");
                Thread.Sleep(150);
                //comm.Write(":FETCH?");
                comm.Write(":Read?\r\n");
                string results = comm.Read();
                var result = results.Split(',');
                float.TryParse(result[0], out float valueOne);
                float.TryParse(result[1], out float valueTwo);
                return new float[] { (float)Math.Round(valueOne * 1000, 5), (float)Math.Round(valueTwo * 1000, 5) };
            }
            catch (Exception)
            {

                return new float[] { };
            }
        }
        private bool TestImpAndCap()
        {
            commPVMeter.Write("VOLT:DC:CONT:CAP:STAT ON\r\n");
            commNVMeter.Write("VOLT:DC:CONT:CAP:STAT ON\r\n");
            Thread.Sleep(200);
            commPVMeter.Write("VOLT:DC:CONT:CAP:STAT?\r\n");
            commNVMeter.Write("VOLT:DC:CONT:CAP:STAT?\r\n");
            Thread.Sleep(200);
            var resultpv = commPVMeter.Read().Replace("\r\n", "@").Split('@');
            var resultnv = commNVMeter.Read().Replace("\r\n", "@").Split('@');
            if (resultpv[0] != "1") { ShowError("正极壳压表开启容值模式失败"); return false; }
            if (resultnv[0] != "1") { ShowError("负极壳压表开启容值模式失败"); return false; }
            ShowMsg("开启阻抗、容值模式成功，开始测试！");
            commPVMeter.Write("VOLT:DC:CONT:CAP?\r\n ");
            commNVMeter.Write("VOLT:DC:CONT:CAP?\r\n ");
            //commRMeter.Write(":READ? RR\r\n");
            Thread.Sleep(200);
            var readpv = commPVMeter.Read().Split('\n');
            var readnv = commNVMeter.Read().Split('\n');
            //var readrv = commRMeter.Read().Split(',');
            SaveImpAndCapFile(float.Parse(readpv[0].ToString()), float.Parse(readnv[0].ToString()));
            commPVMeter.Write("VOLT:DC:CONT:CAP:STAT OFF\r\n");
            commNVMeter.Write("VOLT:DC:CONT:CAP:STAT OFF\r\n");
            Thread.Sleep(200);
            commPVMeter.Write("VOLT:DC:CONT:CAP:STAT?\r\n");
            commNVMeter.Write("VOLT:DC:CONT:CAP:STAT?\r\n");
            Thread.Sleep(200);
            var resultpv2 = commPVMeter.Read().Replace("\r\n", "@").Split('@');
            var resultnv2 = commNVMeter.Read().Replace("\r\n", "@").Split('@');
            if (resultpv2[0] != "0") { ShowError("正极壳压表关闭容值模式失败"); return false; }
            if (resultnv2[0] != "0") { ShowError("负极壳压表关闭容值模式失败"); return false; }
            if (float.Parse(readpv[0].ToString()) > 0 || float.Parse(readnv[0].ToString()) > 0)
            {

                return true;
            }
            else
            {
                return false;
            }
        }
        #endregion
        #region 温度仪
        /// <summary>
        /// 读取环境温度
        /// </summary>
        private async void ReadEnvTemperature()
        {
            try
            {
                if (!IsRunning)
                    return;
                byte[] dataToSend = new byte[] { 0x00, 0x00, 0x00, 0x00, 0x00, 0x06, 0x01, 0x03, 0x00, 0x00, 0x00, 0x06 };
                using (TcpClient client = new TcpClient())
                {
                    client.Connect(Config.CellTemperatureCOM.IP, Config.CellTemperatureCOM.Port);
                    using (NetworkStream stream = client.GetStream())
                    {
                        try
                        {
                            await stream.WriteAsync(dataToSend, 0, dataToSend.Length);
                            byte[] buffer = new byte[1024];
                            int byteRead = await stream.ReadAsync(buffer, 0, buffer.Length);
                            if (byteRead > 0)
                            {
                                byte[] response = new byte[byteRead];
                                Array.Copy(buffer, response, byteRead);
                                strEnvT = BitConverter.ToString(response).Replace("-", " ");
                                if (string.IsNullOrWhiteSpace(strEnvT))
                                {
                                    ReadEnvTemperature();
                                }
                                else
                                {
                                    var envt = float.Parse(GetTemperatures(strEnvT, 2)[0].ToString());
                                    if (!cellFloat.EnvCellTMinMax.IsInRange(envt))
                                    {
                                        commPLC.Write(new WriteFormat() { Address = "DB151.16", Value = 1 });
                                        ShowError($"环境温度超出范围[{envt}]");
                                    }
                                    else
                                    {
                                        EnvTemperature = envt;
                                    }
                                }
                            }
                        }
                        catch (Exception)
                        {

                        }
                    }
                }
            }
            catch (Exception ex)
            {

                ShowError($"读取环境温度异常{ex.Message}");
            }
            

        } 
        /// <summary>
        /// 读取电池温度
        /// </summary>
        async void ReadCellTemperature()
        {
            try
            {
                if (!IsRunning)
                    return;
                byte[] dataToSend = new byte[] { 0x00, 0x00, 0x00, 0x00, 0x00, 0x06, 0x01, 0x03, 0x00, 0x06, 0x00, 0x30 };
                using (TcpClient client = new TcpClient())
                {
                    client.Connect(Config.CellTemperatureCOM.IP, Config.CellTemperatureCOM.Port);
                    using (NetworkStream stream = client.GetStream())
                    {
                        try
                        {
                            await stream.WriteAsync(dataToSend, 0, dataToSend.Length);
                            byte[] buffer = new byte[1024];
                            int byteRead = await stream.ReadAsync(buffer, 0, buffer.Length);
                            if (byteRead > 0)
                            {
                                byte[] response = new byte[byteRead];
                                Array.Copy(buffer, response, byteRead);
                                strT = BitConverter.ToString(response).Replace("-", " ");
                                if (string.IsNullOrWhiteSpace(strT))
                                {
                                    ReadCellTemperature();
                                }
                            }
                        }
                        catch (Exception)
                        {

                        }
                    }
                }
            }
            catch (Exception ex)
            {
                ShowError($"读取电池温度异常{ex.Message}");
            }
          
        }
        /// <summary>
        /// 获取温度
        /// </summary>
        /// <param name="hexData"></param>
        /// <param name="type"></param>
        /// <returns></returns>
        private List<double> GetTemperatures(string hexData,int type)
        {
            string[] hexBytes = hexData.Split(new[] { ' ' }, StringSplitOptions.RemoveEmptyEntries);
            byte[] bytes = hexBytes.Select(h => Convert.ToByte(h, 16)).ToArray();
            int dataStartIndex = 9;
            List<double> temperatures = new List<double>();
            for (int i = 0; i < (type == 1 ? Config.ChannelCount : 2); i++)
            {
                ushort rawValue = (ushort)((bytes[dataStartIndex + i * 2] << 8) | bytes[dataStartIndex + i * 2 + 1]);
                temperatures.Add(rawValue > 999 ? (rawValue / 100.0) : (rawValue / 10.0));
            }
            return temperatures;
        }
        private void TemperaturesSelfCheck()
        {
            var temperatures = GetTemperatures(strT, 1);
            if (temperatures.Max()-temperatures.Min() > Config.TemperaturesNGMax)
            {
                commPLC.Write(new WriteFormat() { Address = "DB151.16", Value = 1 });
                ShowError($"温度差值[{temperatures.Max() - temperatures.Min()}]超出范围[{Config.TemperaturesNGMax}]"); 
            }
        }
        #endregion
        /// <summary>
        /// MSA测试
        /// </summary>
        private void MSALocalTest()
        {
            for (int i = 0; i < Config.MSACount; i++)
            {
                ShowMsg($"开始第{i + 1}次MSA测试");
                if (Config.CellTemperatureCOM.Enanble)
                {
                    ShowMsg("开始读取温度");
                    if (string.IsNullOrWhiteSpace(strT))
                    {
                        Thread.Sleep(100);
                        return;
                    }
                    var CellT = GetTemperatures(strT, 1);
                    for (int y = 0; y < CellT.Count; y++)
                    {
                        OCVData[y].CellTemperature = float.Parse(CellT[y].ToString());
                    }
                }
                for (int j = 0; j < Config.ChannelCount; j++)
                {
                    int channel = j + 1;
                    var test = new wcs_autoocv_test() { ChannelNo = channel, BatteryCode = OCVData[j].BatteryCode ,ID= OCVData[j].ID, CellTemperature = OCVData[j].CellTemperature, TrayCode = TrayCode };
                    if (SetChannelDPJ(channel))
                    {
                        var value = ReadVI(channel);
                        if (Config.VoltaPMeterConfig.Enanble)
                        {
                            float nv = value[0];
                            test.PositivePoleV = nv;
                            if (!cellFloat.PVMinMax.IsInRange(nv))
                            {
                                test.Result = "正极壳压NG,";
                                ShowError($"正极壳压NG[{nv}]");
                            }
                            else
                            {
                                test.Result = "OK";
                                ShowMsg($"正极壳压[{nv}]");
                            }
                        }
                        if (Config.VoltaNMeterConfig.Enanble)
                        {
                            float nv = value[1];
                            test.NegativePoleV = nv;
                            if (!cellFloat.NVMinMax.IsInRange(nv))
                            {
                                test.Result += "负极壳压NG,";
                                ShowError($"负极壳压NG[{nv}]");
                            }
                            else
                            {
                                test.Result = "OK";
                                ShowMsg($"负极壳压[{nv}]");
                            }
                        }
                        if (Config.ResistanceMeterConfig.Enanble)
                        { 
                            float r = value[2];
                            if (Config.EnableOffset && r > 0)
                            {
                                ShowMsg($"启用校准补偿值[{r + Offsets[j]}]=[{r}]+[{Offsets[j]}]");
                                r += Offsets[j];
                            }
                            test.Resistance = r;
                            if (!cellFloat.IMinMax.IsInRange(r))
                            {
                                test.Result += "内阻NG,";
                                ShowError($"内阻NG[{r}]");
                            }
                            else
                            {
                                test.Result = "OK";
                                ShowMsg($"内阻[{r}]");
                            }

                            float v = value[3];
                            test.Voltage = v;
                            if (v < 0)
                            {
                                ShowError($"电池放反报警");
                            }
                            if (!cellFloat.VMinMax.IsInRange(v))
                            {
                                test.Result += "电压NG,";
                                ShowError($"极柱电压NG[{v}]");
                            }
                            else
                            {
                                test.Result = "OK";
                                ShowMsg($"极柱电压[{v}]");
                            }
                        }
                        if (Config.CellTemperatureCOM.Enanble)
                        { 
                            if (!cellFloat.CellTMinMax.IsInRange(test.CellTemperature))
                            {
                                test.Result += "电池温度NG,";
                                ShowError($"电池温度NG[{test.CellTemperature}]");
                            }
                            else
                            {
                                test.Result = "OK";
                                ShowMsg($"电池温度[{test.CellTemperature}]");
                            }
                        }
                        test.EnvTemperature = EnvTemperature;
                        test.TestTime = DateTime.Now;
                        if (test.Result == "OK")
                            ShowMsg($"通道[{j +1}]测试OK");
                        else
                            ShowError($"通道[{j + 1}]测试NG");
                        SetOCVData(test);
                        //if (channel == 48 && i < Config.MSACount -1)
                        //{
                        //    if (commPLC.Write(new WriteFormat() { Address = "DB151.8", Value = 3 }).IsSuccess)
                        //        ShowMsg($"MSA重测{i+1}次发送PLC成功");
                        //    else
                        //        ShowError($"MSA重测{i + 1}次发送PLC失败");
                        //}
                    }
                    else { ShowError($"通道[{channel}]切换失败"); }
                }
                GlobalPara.BaseDA.AddOCVMSATestH(OCVData);
                SaveMSAExcelFile(OCVData);
                OCVData = GlobalPara.BaseDA.ClearOcvTest(Config.ChannelCount);

            }
            Config.EnableMSA = false;
            WriteConfig(Config);
        }
        /// <summary>
        /// 计算极差
        /// </summary>
        private bool OpenClassThreeTest()
        {
            float[] dataV = new float[Config.ChannelCount * 3];
            ShowMsg("软件首次启动，连续测试三次");
            for (int j = 0; j < 3; j++)
            {
                ShowMsg("开始第" + (j + 1) + "次测试");
                for (int i = 0; i < Config.ChannelCount; i++)
                {
                    int channel = i + 1;
                    var test = new wcs_autoocv_test() 
                    { 
                        ChannelNo = channel,
                        BatteryCode = OCVData[i].BatteryCode,
                        ID = OCVData[i].ID, 
                        CellTemperature = OCVData[i].CellTemperature,
                        TrayCode = TrayCode,
                    };
                    if (SetChannelDPJ(channel))
                    {
                        var value = ReadVI(channel);
                        if (Config.ResistanceMeterConfig.Enanble)
                        {
                            float v = value[3];
                            test.Voltage = v;
                            if (v < 0)
                            {
                                commPLC.Write(new WriteFormat() { Address = "DB151.16", Value = 1 });
                                ShowError($"通道[{channel}]电池放反报警，请人工处理");
                                //Stop();
                                //IsRunning = false;
                                BtnStop_Click(BtnStop, null);
                            }
                            if (!cellFloat.VMinMax.IsInRange(v))
                            {
                                test.Result = test.Result == "OK" ? "电压NG," : test.Result += "电压NG,";
                                ShowMsg($"极柱电压NG[{v}]");
                            }
                            else
                            {
                                test.Result = test.Result == "OK" ? "OK" : test.Result;
                                ShowMsg($"极柱电压[{v}]");
                            }
                        }
                        test.TestTime = DateTime.Now;
                        GlobalPara.BaseDA.UpdateBatt(test);
                        GlobalPara.BaseDA.InserProductionLog(new wcs_device_production_log
                        {
                            Count = 1,
                            DeviceID = Config.DeviceId,
                            OperationTime = DateTime.Now,
                            OperationType = "TestOCV",
                            Result = test.Result == "OK" ? 1 : 0
                        });
                        SetOCVData(test);
                    }
                    else 
                    { 
                        ShowError($"通道切换失败[{channel}]");
                        return false;
                    }

                }

                for (int i = 0; i < Config.ChannelCount; i++)
                {
                    dataV[j == 0 ? i : j == 1 ? i + Config.ChannelCount : i + Config.ChannelCount * 2] = OCVData[i].Voltage;
                }
            }
            ShowMsg("测试完毕，开始计算极差");
            if (dataV.Max() - dataV.Min() > Config.OpenCheckValue)
            {
                ShowMsg($"极差[{dataV.Max() - dataV.Min()}]超出设定范围[{Config.OpenCheckValue}]");
                return false;
            }
            else
            {
                openClass = false;
                return true;
            }
        }
        /// <summary>
        /// 获取手动补偿值
        /// </summary>
        private void GetOffsets()
        {
            Offsets = typeof(AutoOCVConfig).GetProperties(BindingFlags.Public | BindingFlags.Instance)
                .Where(p => p.Name.StartsWith("Offset") && p.PropertyType == typeof(float))
                .Where(p => int.Parse(p.Name.Substring(6)) <= Config.ChannelCount)
                .OrderBy(p => int.Parse(p.Name.Substring(6)))
                .Select(f => (float)f.GetValue(Config)).ToList();
        }
        #region 切换板
        private bool SetChannelDPJ(int channel)
        {
            try
            {
                if (!commSwitchboardOne.IsConnected) commSwitchboardOne.Connect();
                if (!commSwitchboardTwo.IsConnected) commSwitchboardOne.Connect();
                int finalchannel = 0;
                if (channel <= 44)
                {
                    finalchannel = 100 + channel;
                    commSwitchboardOne.Write(":SYST:MOD:WIRE:MODE 1,WIRE4");
                    commSwitchboardTwo.Write(":SYST:MOD:WIRE:MODE 1,WIRE4");
                }
                else
                {
                    finalchannel = 200 + (channel - 44);
                    commSwitchboardOne.Write(":SYST:MOD:WIRE:MODE 2,WIRE4");
                    commSwitchboardTwo.Write(":SYST:MOD:WIRE:MODE 2,WIRE4");
                }
                commSwitchboardOne.Write($":CLOSE {finalchannel}\r\n");
                commSwitchboardOne.Write($"*OPC?\r\n");
                commSwitchboardTwo.Write($":CLOSE {finalchannel}\r\n");
                commSwitchboardTwo.Write($"*OPC?\r\n");
                Thread.Sleep(100);
                var resultOne = commSwitchboardOne.Read();
                var resultTwo = commSwitchboardTwo.Read();
                if (resultOne.Trim().Replace("\0", "").Replace("\r\n", "") == "1" && resultTwo.Trim().Replace("\0", "").Replace("\r\n", "") == "1")
                {
                    SetSwitchboardCount();
                    return true;
                }
                else
                {
                    ShowError("通道切换失败！");
                    return false;
                }
            }
            catch (Exception)
            {
                ShowError("通道切换异常！");
                return false;
            } 
        } 
        /// <summary>
        /// 切换板计数
        /// </summary>
        private void SetSwitchboardCount()
        {
            SwitchboardCount++;
            if (SwitchboardCount >= Config.SwitchboardLife)
            {
                commPLC.Write(new WriteFormat() { Address = "DB151.16", Value = 1 });
                //Stop();
                //IsRunning = false;
                BtnStop_Click(BtnStop, null);
                ShowError($"切换板使用次数[{switchboardCount}]到达寿命上限[{Config.SwitchboardLife}]");
            }
            Config.SwitchboardCount = SwitchboardCount;
            WriteConfig(Config);
        }
        #endregion
        #region 保存Excel文件
        /// <summary>
        /// 保存校准Excel文件
        /// </summary>
        /// <param name="data"></param>
        private void SaveMasterExcelFile(ObservableCollection<wcs_autoocv_master> data)
        {
            string dirPath = $"d:/data/OCV/校准测试/{DateTime.Now:yyyy}年/{DateTime.Now:MM}月/{DateTime.Now:dd}日/";
            Directory.CreateDirectory(dirPath);
            string filePath = Path.Combine(dirPath, $"{DateTime.Now:yyyyMMddHHmmss}.csv");
            using (var writer = new StreamWriter(filePath, false, Encoding.UTF8))
            {
                writer.WriteLine("序号,通道,标准值,测量值,误差,允许误差,结果,测试时间,补偿值");
                foreach (var item in data)
                {
                    string csvLine = string.Join(",",
                        item.ID,
                        item.ChannelNo,
                        item.NormValue.ToString("0.00000"),
                        item.TestValue.ToString("0.00000"),
                        item.ErrorSet.ToString("0.00000"),
                        item.AllowErrorSet.ToString("0.00000"),
                        item.Result,
                        item.TestTime.ToString("yyyy-MM-dd HH:mm:ss"),
                        item.OffSet.ToString("0.00000")
                    );
                    writer.WriteLine(csvLine);
                }
            }
        }
        /// <summary>
        /// 保存清零Excel文件
        /// </summary>
        /// <param name="data"></param>
        private void SaveClearExcelFile(ObservableCollection<wcs_autoocv_clear> data)
        {
            string dirPath = $"d:/data/OCV/清零测试/{DateTime.Now:yyyy}年/{DateTime.Now:MM}月/{DateTime.Now:dd}日/";
            Directory.CreateDirectory(dirPath);
            string filePath = Path.Combine(dirPath, $"{DateTime.Now:yyyyMMddHHmmss}.csv");
            using (var writer = new StreamWriter(filePath, false, Encoding.UTF8))
            {
                writer.WriteLine("序号,通道,标准值,测量值,结果,平均值,测试时间");
                foreach (var item in data)
                {
                    string csvLine = string.Join(",",
                        item.ID,
                        item.ChannelNo,
                        item.NormValue.ToString("0.00000"),
                        item.TestValue.ToString("0.00000"),
                        item.Result,
                        item.MeanValue.ToString("0.00000"),
                        item.TestTime.ToString("yyyy-MM-dd HH:mm:ss")
                    );
                    writer.WriteLine(csvLine);
                }
            }
        }
        /// <summary>
        /// 保存电池CSV文件
        /// </summary>
        /// <param name="data"></param>
        private void SaveTestExcelFile(ObservableCollection<wcs_autoocv_test> data)
        {
            string dirPath = $"d:/data/OCV/电池测试/{DateTime.Now:yyyy}年/{DateTime.Now:MM}月/{DateTime.Now:dd}日/";
            Directory.CreateDirectory(dirPath);
            string filePath = Path.Combine(dirPath, $"{TrayCode}_{DateTime.Now:yyyyMMddHHmmss}.csv");
            using (var writer = new StreamWriter(filePath, false, Encoding.UTF8))
            {
                writer.WriteLine("序号,测试时间,通道,电芯条码,内阻,内阻规格,电压,电压规格,正极壳压,正极壳压规格,负极壳压,负极壳压规格,温度,测试结果,工序");
                foreach (var item in data)
                {
                    string csvLine = string.Join(",",
                        item.ID,
                        item.TestTime.ToString("yyyy-MM-dd HH:mm:ss"),
                        item.ChannelNo,
                        item.BatteryCode,
                        item.Resistance.ToString("0.00000"),
                        "mΩ",
                        item.Voltage.ToString("0.00000"),
                        "V",
                        item.PositivePoleV.ToString("0.00000"),
                        "V",
                        item.NegativePoleV.ToString("0.00000"),
                        "V",
                        item.CellTemperature.ToString("0.00000"),
                        item.Result,
                        FmsDeviceType
                    );
                    writer.WriteLine(csvLine);
                }
            }
        }
        /// <summary>
        /// 保存MSA CSV文件
        /// </summary>
        /// <param name="data"></param>
        private void SaveMSAExcelFile(ObservableCollection<wcs_autoocv_test> data)
        {
            string dirPath = $"d:/data/OCV/MSA/{DateTime.Now:yyyy}年/{DateTime.Now:MM}月/{DateTime.Now:dd}日/";
            Directory.CreateDirectory(dirPath);
            string filePath = Path.Combine(dirPath, $"{TrayCode}_{DateTime.Now:yyyyMMddHHmmss}.csv");
            using (var writer = new StreamWriter(filePath, false, Encoding.UTF8))
            {
                writer.WriteLine("序号,测试时间,通道,电芯条码,内阻,内阻规格,电压,电压规格,正极壳压,正极壳压规格,负极壳压,负极壳压规格,温度,测试结果,工序");
                foreach (var item in data)
                {
                    string csvLine = string.Join(",",
                        item.ID,
                        item.TestTime.ToString("yyyy-MM-dd HH:mm:ss"),
                        item.ChannelNo,
                        item.BatteryCode,
                        item.Resistance.ToString("0.00000"),
                        "mΩ",
                        item.Voltage.ToString("0.00000"),
                        "V",
                        item.PositivePoleV.ToString("0.00000"),
                        "V",
                        item.NegativePoleV.ToString("0.00000"),
                        "V",
                        item.CellTemperature.ToString("0.00000"),
                        item.Result,
                        Config.DeviceType
                    );
                    writer.WriteLine(csvLine);
                }
            }
        }
        private void SaveImpAndCapFile(float pv,float nv)
        {
            string dirPath = $"d:/data/OCV/容值阻抗自检数据/{DateTime.Now:yyyy}年/{DateTime.Now:MM}月/{DateTime.Now:dd}日/";
            Directory.CreateDirectory(dirPath);
            string filePath = Path.Combine(dirPath, $"{DateTime.Now:yyyyMMddHHmmss}.csv");
            using (var writer = new StreamWriter(filePath, false, Encoding.UTF8))
            {
                writer.WriteLine("序号,测试时间,正极壳压,正极壳压规格,负极壳压,负极壳压规格,测试结果");
                for (int i = 0; i < 1; i++)
                {
                    string csvLine = string.Join(",",
                        i + 1,
                        DateTime.Now.ToString("yyyy-MM-dd HH:mm:ss"),
                        pv.ToString("0.00000"),
                        "V",
                        nv.ToString("0.00000"),
                        "V"
                    );
                    writer.WriteLine(csvLine);
                }
            }
        }
        #endregion
        #region 更改数据
        private void SetOCVData(wcs_autoocv_test data)
        {
            System.Windows.Application.Current.Dispatcher.Invoke(() =>
            {
                OCVData[data.ID - 1] = data;
            });
        }
        private void SetMasterData(wcs_autoocv_master data)
        {
            System.Windows.Application.Current.Dispatcher.Invoke(() =>
            {
                MasterData[data.ID-1] = data;
            });
        }
        private void SetClearData(wcs_autoocv_clear data)
        {
            System.Windows.Application.Current.Dispatcher.Invoke(() =>
            {
                ClearData[data.ID-1] = data;
            });
        }
        #endregion

        #region 良率计算
        private async void BattYield()
        {
            try
            {
                if (!IsRunning) return;
                var data = GlobalPara.BaseDA.GetOCVTestH();
                LastDayCount = GlobalPara.BaseDA.GetOCVTestHLastDay();
                double count = data.Count;
                if (count > 0)
                {
                    var ResisYield = 100.0 - Math.Round(data.Count(x => (x.Result?.ToString() ?? "").Contains("内阻")) * 100.0 / count, 3);
                    var VoltYield = 100.0 - Math.Round(data.Count(x => (x.Result?.ToString() ?? "").Contains("电压")) * 100.0 / count, 3);
                     var PVoltYield = 100.0 - Math.Round(data.Count(x => (x.Result?.ToString() ?? "").Contains("正极壳压")) * 100.0 / count, 3);
                    var NVoltYield = 100.0 - Math.Round(data.Count(x => (x.Result?.ToString() ?? "").Contains("负极壳压")) * 100.0 / count, 3);
                    if (Config.VQuality > VoltYield)
                    {
                        ShowError($"电压良率未达到标准值[{Config.PVQuality}] 停机检查！良率{VoltYield}");
                        Stop();
                    }
                    if (Config.IQuality > ResisYield)
                    {
                        ShowError($"内阻良率未达到标准值[{Config.PVQuality}] 停机检查！良率{ResisYield}");
                        Stop();
                    }
                    if (Config.PVQuality > PVoltYield)
                    {
                        ShowError($"正壳压良率未达到标准值[{Config.PVQuality}] 停机检查！良率{PVoltYield}");
                        Stop();
                    }
                    if (Config.NVQuality > NVoltYield)
                    {
                        ShowError($"负壳压良率未达到标准值[{Config.NVQuality}] 停机检查！良率{NVoltYield}");
                        Stop();
                    }
                }
                else
                {
                    return;
                }
            }
            catch(Exception ex)
            {
                ShowError($"获取数据异常,{ex.Message}");
            }
            
        }

        #endregion
        #endregion

        #endregion

        #region UI事件
        private void BtnSetChan_Click(object sender, RoutedEventArgs e)
        {
            if (IsRunning)
            {
                ShowError("软件运行中，请停止后再切换");
                return;
            }
            if (Handlechannel > Config.ChannelCount || Handlechannel <= 0)
            {
                ShowError("通道输入有误，请重新输入");
                return;
            }

            if (!ConnectDevice<TCPClientComm>(ref commSwitchboardOne, Config.SwitchboardOneCOM)) return ;
            if (!ConnectDevice<TCPClientComm>(ref commSwitchboardTwo, Config.SwitchboardTwoCOM)) return ;
            if (SetChannelDPJ(Handlechannel))
            {
                ShowMsg($"通道[{Handlechannel}]手动切换成功");
            }
            else
            {
                ShowMsg($"通道[{Handlechannel}]手动切换失败");
            }
            
        }
        private void BtnData_Click(object sender, RoutedEventArgs e)
        {
            GlobalPara.NavigateViewPara("11", new View.InternalView.DeviceData()
            {
                Dt = GlobalPara.BaseDA.GetDTAutoOcvTestH("", "", "", ""),
                Dt2 = GlobalPara.BaseDA.GetDTAutoOcvMasterH("", ""),
                Dt3 = GlobalPara.BaseDA.GetDTAlarmH(Config.DeviceId, "", "", ""),
                Dt4 = GlobalPara.BaseDA.GetDTAutoOcvClearH("", ""),
                Dt5 = GlobalPara.BaseDA.GetDTAutoOcvTestMSAH("",""),
                DeviceId = Config.DeviceId
            }) ;
        }
        private void BtnConfig_Click(object sender, RoutedEventArgs e)
        {
            //if (MainWindow.Jurisdiction > 2)
            //{
            //    GlobalPara.ShowSnackbar("提示", "账号权限不足", false);
            //    return;
            //}
            GlobalPara.NavigateViewPara("12", new View.InternalView.DeviceConfigData()
            {
                Config = Config,
                FilePath = ConfigPath,
            });
        }
        private void BtnLog_Click(object sender, RoutedEventArgs e)
        {
            GlobalPara.NavigateViewPara("14", new View.InternalView.LogsConfigData()
            {
                FilePath = "d:/data/device",
            });
        }
        private void BtnUpload_Click(object sender, RoutedEventArgs e)
        {
            GlobalPara.ShowSnackbar("提示", "数据上传成功", true);
        }
        #endregion

        #region 后台线程 自动切换交接班 上传MES产量

        protected override async void BackWork()
        {
            if (config == null) return;
            AutoSwitchShifts(config);
            foreach (var status in GlobalPara.BaseDA.GetSysUploadStatus())
            {
                try
                {
                    if (string.IsNullOrWhiteSpace(status.StartTime) || string.IsNullOrWhiteSpace(status.EndTime)) continue;
                    if (UploadOutputData(DateTime.Parse(status.StartTime), DateTime.Parse(status.EndTime)))
                    {
                        GlobalPara.BaseDA.UpdataLoadOutputStatus(status.ID, 1);
                    }
                }
                catch
                {
                    continue;
                }
            }
            var currentTime = new TimeSpan(DateTime.Now.Hour, DateTime.Now.Minute, 0);
            if (config.EnableFMS) 
            { 
                if (config.EnableMaster1 && CheckInTime(currentTime, config.MasterTime1, config.MasterTimeInsertTime1))
                {
                    ShowMsg($"到达预定时间'{config.MasterTime1}',执行清零1");
                    if (!NeedClear)
                    {
                        var result1 = GlobalPara.FMSApi.applyToolsByDevice(new ZD_applyToolsByDevice
                        {
                            systemCode = Config.DeviceType,
                            houseCode = Config.LineCode,
                            locationCode = Config.DeviceType + "QL",
                            toolType = Config.DeviceType == "OCV2" ? $"OCV2清零工装" : $"OCV1清零工装",
                        });
                        if (result1.statusCode == 0)
                        {
                            ShowMsg($"{Config.DeviceType}清零工装预约成功");
                            NeedClear = true;
                            await Task.Delay(8000);
                        }
                        else
                        {
                            ShowError($"{Config.DeviceType}清零工装预约失败，信息：{result1.statusMessage},请检查");
                            return;
                        }                   
                    }
                    else
                    {
                        ShowMsg("已经在要清零工装1,本次呼叫取消");
                    }
                    if (!NeedMaster && NeedClear)
                    {
                        ShowMsg($"到达预定时间'{config.MasterTime1}',执行校准1");
                        var result2 = GlobalPara.FMSApi.applyToolsByDevice(new ZD_applyToolsByDevice
                        {
                            systemCode = Config.DeviceType,
                            houseCode = Config.LineCode,
                            locationCode = Config.DeviceType + "JZ",
                            toolType = Config.DeviceType == "OCV2" ? $"OCV2校准工装" : $"OCV1校准工装",
                        });
                        if (result2.statusCode == 0)
                        {
                            GetMaster();
                            config.MasterTimeInsertTime1 = DateTime.Now.ToString("yyyy-MM-dd");
                            WriteConfig(config);
                            ShowMsg($"{Config.DeviceType}校准工装预约成功");
                        }
                        else
                        {
                            ShowError($"{Config.DeviceType}校准工装预约失败，信息：{result2.statusMessage},请检查");
                            return;
                        }
                    }
                    else
                    {
                        ShowMsg("已经在要校准1,本次呼叫取消");
                    }
                }
                
            }

            if (config.EnableFMS)
            {
                if (config.EnableMaster2 && CheckInTime(currentTime, config.MasterTime2, config.MasterTimeInsertTime2))
                {
                    ShowMsg($"到达预定时间'{config.MasterTime2}',执行清零2");
                    if (!NeedClear)
                    {
                        var result1 = GlobalPara.FMSApi.applyToolsByDevice(new ZD_applyToolsByDevice
                        {
                            systemCode = Config.DeviceType,
                            houseCode = Config.LineCode,
                            locationCode = Config.DeviceType + "QL",
                            toolType = Config.DeviceType == "OCV2" ? $"OCV2清零工装" : $"OCV1清零工装",
                        });
                        if (result1.statusCode == 0)
                        {
                            ShowMsg($"{Config.DeviceType}清零工装预约成功");
                            NeedClear = true;
                            await Task.Delay(8000);
                        }
                        else
                        {
                            ShowError($"{Config.DeviceType}清零工装预约失败，信息：{result1.statusMessage},请检查");
                            return;
                        }
                    }
                    else
                    {
                        ShowMsg("已经在要清零工装1,本次呼叫取消");
                    }
                    if (!NeedMaster && NeedClear)
                    {
                        ShowMsg($"到达预定时间'{config.MasterTime2}',执行校准2");
                        var result2 = GlobalPara.FMSApi.applyToolsByDevice(new ZD_applyToolsByDevice
                        {
                            systemCode = Config.DeviceType,
                            houseCode = Config.LineCode,
                            locationCode = Config.DeviceType + "JZ",
                            toolType = Config.DeviceType == "OCV2" ? $"OCV2校准工装" : $"OCV1校准工装",
                        });
                        if (result2.statusCode == 0)
                        {
                            GetMaster();
                            config.MasterTimeInsertTime2 = DateTime.Now.ToString("yyyy-MM-dd");
                            WriteConfig(config);
                            ShowMsg($"{Config.DeviceType}校准工装预约成功");
                        }
                        else
                        {
                            ShowError($"{Config.DeviceType}校准工装预约失败，信息：{result2.statusMessage},请检查");
                            return;
                        }
                    }
                    else
                    {
                        ShowMsg("已经在要校准2,本次呼叫取消");
                    }
                }
            }
            if (DateTime.Now > Config.NextNowChannelNgLjCountDateTime)//当前时间大于下次刷新时间
            {
                //GetChannelNgOneData();
                GetChannelNgData();
                var now = DateTime.Now;
                Config.NextNowChannelNgLjCountDateTime = new DateTime(
                    now.Year,
                    now.Month,
                    now.Day,
                    Config.NowChannelNgLjCountDateTime.Hours,
                    Config.NowChannelNgLjCountDateTime.Minutes,
                    0
                    ).AddDays(1);
                WriteConfig(config);
            }
            
            base.BackWork();
        }
        public void GetMaster()
        {

            NeedMaster = true;
        }
        #endregion
        #region 后台线程 读取温度、优率
        protected override void BackWorkT()
        {
            ReadCellTemperature();
            ReadEnvTemperature();
            base.BackWorkT();
        }
        protected override void BackWorkYield()
        {
            BattYield();
            base.BackWorkYield();
        }

        #endregion
        #region MES

        bool UploadOutputData(DateTime startTime, DateTime endTime)
        {
            //这里上传mes 开始时间到结束时间产量
            return false;
        }
        /// <summary>
        /// 获取MES电芯列表
        /// </summary>
        /// <returns></returns>
        string[] GetMESCellList()
        {
            string[] cellcodes = new string[Config.ChannelCount];
            int mescode = 0;
            var result = mes.getCellListByTrayId(TrayCode, out cellcodes, out int barrcount, out mescode, out string msg);
            if (result == ResultOption.接口返回成功)
            {
                if (cellcodes.Where(x => !string.IsNullOrWhiteSpace(x)).Count() <= 0)
                {
                    ShowError($"托盘[{TrayCode}]MES获取电芯列表为空");
                    return null;
                }
                else
                {
                    ShowMsg($"托盘[{TrayCode}]MES获取电芯列表成功:{msg}。code：{mescode}");
                    return cellcodes;
                }
            }
            else
            {
                ShowError($"托盘[{TrayCode}]MES获取电芯列表失败[{msg}]。code：{mescode}");
                return null;
            }
        }
        /// <summary>
        /// 上传Master数据
        /// </summary>
        /// <returns></returns>
        bool UploadMasterData()
        {
            float[] masterlist = MasterData.Select(x => x.TestValue).ToArray();
            var result = mes.MasterUpload("MasterTest_TSOCV1", masterlist, out string msg);
            if (result == ResultOption.接口返回成功)
            {
                ShowMsg($"上传Master数据成功:{msg}");
                return true;
            }
            else
            {
                ShowError($"上传Master数据失败:{msg}");
                return false;
            }
        }
        public Dictionary<string, string> sfcandoperation = new Dictionary<string, string>();
        public string[] MESGetCurrentProcessLotResult()
        {
            sfcandoperation.Clear();
            int mescode = -1;
            string[] soperation = new string[Config.ChannelCount];
            string[] sfcs = new string[Config.ChannelCount];
            string[] results = new string[Config.ChannelCount];
            var result = mes.getCurrentProcessLotResult(TrayCode, "ctiGetCurrentProcessLotResult", "TSOCVB", out soperation, out sfcs, out results, out mescode, out string msg);
            if (mescode == 0)
            {
                for (int i = 0; i < sfcs.Length; i++)
                {
                    if (string.IsNullOrWhiteSpace(sfcs[i]))
                        continue;
                    sfcandoperation.Add(sfcs[i], soperation[i]);
                }
                
                   return soperation;
            }
            else
            {
                ShowError($"MES获取托盘[{TrayCode}]操作失败！");
                return null;
            }
        }
        /// <summary>
        /// 上传测试数据
        /// </summary>
        /// <returns></returns>
        bool UploadTestData()
        {
            try
            {
                string[] cellcodes = new string[Config.ChannelCount];
                dataCollectResultArrayData[] testlist = new dataCollectResultArrayData[Config.ChannelCount];
                float[] Vlist = OCVData.Select(x => x.Voltage).ToArray();
                float[] Rlist = OCVData.Select(x => x.Resistance).ToArray();
                float[] Tlist = OCVData.Select(x => x.CellTemperature).ToArray();
                float[] NVlist = OCVData.Select(x => x.NegativePoleV).ToArray();
                string[] battCode = OCVData.Select(x => x.BatteryCode).ToArray();

                var countR = OCVData.Where(x => !string.IsNullOrEmpty(x.BatteryCode) && x.Result=="0").Count();
                if (countR>0)
                {
                    ShowError($"托盘[{TrayCode}]收数失败，存在电芯未测试情况,请人工排查！或初始化重新测试。");
                    return false;
                }

                var result = mes.testOCVmiDataCollectForProcessLotForEach(battCode,TrayCode, MesInterFaceName, out cellcodes, out int code, out string msg, out testlist, Vlist, Rlist, Tlist, NVlist);
                if (result == ResultOption.接口返回成功)
                {
                    bool isUpLoad = fmsandmesConfig.Where(x => x.MESCode == MesInterFaceName).First().isMK;
                    if (isUpLoad)
                    {
                        if (UploadMiKmedianService())
                            return true;
                        else
                            return false;
                    }
                    else
                        return true;
                }
                else
                {
                    ShowError($"托盘[{TrayCode}]收数失败，返回:{msg}，code：{code}");
                    return false;
                }
            }
            catch (Exception ex)
            {
                ShowError($"上传收数接口异常，Message：{ex.Message}");
                return false;
            }
        }
        /// <summary>
        /// 计算K值
        /// </summary>
        /// <returns></returns>
        bool UploadMiKmedianService()
        {
            var result = mes.MiKmedianServiceCG(TrayCode, "TestCollectMedian_TSOCVB", out int code, out string msg);
            if (result == ResultOption.接口返回成功)
            {
                ShowMsg($"托盘[{TrayCode}]中位数接口调用成功:{msg},code：{code}");
                return true;
            }
            else
            {
                ShowError($"托盘[{TrayCode}]中位数接口调用失败:{msg},code：{code}");
                return false;
            }
        }

        #endregion


        public void GetChannelNgData()
        {
            //判断当前时和分是否大于config.NowChannelNgLjCountDateTime
            //若大于获取今日的config.NowChannelNgLjCountDateTime
            //若小于获取昨日的config.NowChannelNgLjCountDateTime

            var datetimes = DateTime.Now;

            var currentTime = new TimeSpan(DateTime.Now.Hour, DateTime.Now.Minute, 0);
            if (currentTime > config.NowChannelNgLjCountDateTime)
            {
                var now = DateTime.Now;
                datetimes = new DateTime(
                    now.Year,
                    now.Month,
                    now.Day,
                    Config.NowChannelNgLjCountDateTime.Hours,
                    Config.NowChannelNgLjCountDateTime.Minutes,
                    0
                    );
            }
            else
            {
                var now = DateTime.Now;
                datetimes = new DateTime(
                    now.Year,
                    now.Month,
                    now.Day,
                    Config.NowChannelNgLjCountDateTime.Hours,
                    Config.NowChannelNgLjCountDateTime.Minutes,
                    0
                    ).AddDays(-1);
            }


            var data = GlobalPara.BaseDA.GetOcvTestNgH(datetimes);
            var dates = data
                .Where(r => r.Result.Contains("NG"))
                .GroupBy(x => x.ChannelNo)
                .Select(g => new
                {
                    ChannelNo = g.Key,
                    Count = g.Count()
                })
                .OrderBy(x => x.ChannelNo);
            foreach (var item in dates)
            {
                ChannelNGCount[item.ChannelNo - 1] = item.Count;
            }
            
        }

        public void GetChannelNgOneData()
        {
            try
            {
                var data2 = GlobalPara.BaseDA.GetOcvTestNgH(DateTime.Now.AddDays(-config.day));

                try
                {
                    var dates2 = data2
                                .Where(r => r.Result.Contains("正极壳压NG"))
                                .GroupBy(x => x.ChannelNo)
                                .Select(g => new
                                {
                                    ChannelNo = g.Key,
                                    Count = g.Count()
                                })
                                .OrderBy(x => x.ChannelNo);
                    foreach (var item in dates2)
                    {
                        ChannelNGCountPV[item.ChannelNo - 1] = item.Count;
                    }
                }
                catch (Exception)
                {

                    throw;
                }
                //
                try
                {
                    var dates3 = data2
                                .Where(r => r.Result.Contains("负极壳压NG"))
                                .GroupBy(x => x.ChannelNo)
                                .Select(g => new
                                {
                                    ChannelNo = g.Key,
                                    Count = g.Count()
                                })
                                .OrderBy(x => x.ChannelNo);
                    foreach (var item in dates3)
                    {
                        ChannelNGCountNV[item.ChannelNo - 1] = item.Count;
                    }
                }
                catch (Exception)
                {

                    throw;
                }
                //
                try
                {
                    var dates4 = data2
                                .Where(r => r.Result.Contains("电压NG"))
                                .GroupBy(x => x.ChannelNo)
                                .Select(g => new
                                {
                                    ChannelNo = g.Key,
                                    Count = g.Count()
                                })
                                .OrderBy(x => x.ChannelNo);
                    foreach (var item in dates4)
                    {
                        ChannelNGCountV[item.ChannelNo - 1] = item.Count;
                    }
                }
                catch (Exception)
                {

                    throw;
                }
                //
                try
                {
                    var dates5 = data2
                            .Where(r => r.Result.Contains("内阻NG"))
                            .GroupBy(x => x.ChannelNo)
                            .Select(g => new
                            {
                                ChannelNo = g.Key,
                                Count = g.Count()
                            })
                            .OrderBy(x => x.ChannelNo);
                    foreach (var item in dates5)
                    {
                        ChannelNGCountR[item.ChannelNo - 1] = item.Count;
                    }
                }
                catch (Exception)
                {

                    throw;
                }
            }
            catch (Exception)
            {

                throw;
            }
           
        }

        private void ApplyToolJz_Click(object sender, RoutedEventArgs e)
        {
            if (IsRunning)
            {
                ShowError("软件运行中，请停止后再手动预约校准工装");
                return;
            }
            var result = GlobalPara.FMSApi.applyToolsByDevice(new ZD_applyToolsByDevice
            {
                systemCode = Config.DeviceType,
                houseCode = Config.LineCode,
                locationCode = Config.DeviceType + "JZ",
                toolType = Config.DeviceType == "OCV2"? $"OCV2校准工装": $"OCV1校准工装",
            });
            if (result.statusCode == 0)
            {
                ShowMsg($"{Config.DeviceType}校准工装预约成功");
            }
            else
            {
                ShowError($"{Config.DeviceType}校准工装预约失败，信息：{result.statusMessage},请检查");
                return;
            }

        }
        private void ApplyToolQl_Click(object sender, RoutedEventArgs e)
        {
            if (IsRunning)
            {
                ShowError("软件运行中，请停止后再手动预约清零工装");
                return;
            }
            var result = GlobalPara.FMSApi.applyToolsByDevice(new ZD_applyToolsByDevice
            {
                systemCode = Config.DeviceType,
                houseCode = Config.LineCode,
                locationCode = Config.DeviceType + "QL",
                toolType = Config.DeviceType == "OCV2" ? $"OCV2清零工装" : $"OCV1清零工装",
            });
            if (result.statusCode == 0)
            {
                ShowMsg($"{Config.DeviceType}清零工装预约成功");
            }
            else
            {
                ShowError($"{Config.DeviceType}清零工装预约失败，信息：{result.statusMessage},请检查");
                return;
            }

        }
    }

    public class CellFloat
    {
        public RangedFloat VMinMax { get; set; }
        public RangedFloat PVMinMax { get; set; } 
        public RangedFloat NVMinMax { get; set; }
        public RangedFloat IMinMax{ get; set; } 
        public RangedFloat CellTMinMax { get; set; } 
        public RangedFloat EnvCellTMinMax{ get; set; }
    }
}
