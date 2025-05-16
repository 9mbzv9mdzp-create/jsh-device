using System;
using System.Collections.Generic;
using System.Collections.ObjectModel;
using System.IO;
using System.Linq;
using System.Runtime.Remoting.Metadata.W3cXsd2001;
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
using ApiHandle;
using Communication;
using Communication.Base;
using Communication.Configs;
using Communication.PLC;
using DataBase.Entity;
using DocumentFormat.OpenXml.Drawing.Charts;
using DocumentFormat.OpenXml.Wordprocessing;
using Helper;
using JSH.Device.Configs;
using JSH.Device.Configs.FullscanConfig;
using JSH.Device.Configs.RobotConfig;
using JSH.Device.Controls;
using JSH.Device.Tools.Helper.Models;
using JSH.Device.Tools.ScannerBase;
using Newtonsoft.Json;
using Newtonsoft.Json.Linq;
using Utility;
using Utility.Extensions;
using Wpf.Ui.Controls;

namespace JSH.Device.View
{
    /// <summary>
    /// FullScanView.xaml 的交互逻辑
    /// </summary>
    public partial class FullScanView
    {
        internal class FullScanBTData
        {
            /// <summary>
            /// 通道
            /// </summary>
            public int Channel { get; set; }
            /// <summary>
            /// 电芯条码
            /// </summary>
            public string BatteryCode { get; set; }
        }
        private const string DB_托盘扫码结果 = "DB152.30";
        private const string DB_电芯扫码完成1 = "DB152.32";
        private const string DB_电芯扫码完成2 = "DB152.34";
        public override string ConfigPath => Directory.GetCurrentDirectory() + @"\JSH_FullScanConfig.json";
        private FullscanConfig config;
        private ObservableCollection<wcs_fullscan_data> fullscanDatas;
        private bool isManual;

        /// <summary>
        /// PLC
        /// </summary>
        CommunicationBase commPLC;
        /// <summary>
        /// 面扫扫码枪
        /// </summary>
        private BarcodeReader fullscanReader;
        /// <summary>
        ///  对角扫码枪1
        /// </summary>
        private BarcodeReader angleScanReader1;
        /// <summary>
        /// 对角扫码枪2
        /// </summary>
        private BarcodeReader angleScanReader2;
        /// <summary>
        /// 对角扫码枪3
        /// </summary>
        private BarcodeReader angleScanReader3;
        /// <summary>
        /// 对角扫码枪4
        /// </summary>
        private BarcodeReader angleScanReader4;
        /// <summary>
        /// 托盘条码RFID读取器
        /// </summary>
        private BarcodeReader traycodeReader;

        /// <summary>
        /// 面扫流程扫码枪1流程步
        /// </summary>
        private int fullscanStep1 = 0;
        /// <summary>
        /// 面扫流程扫码枪2流程步
        /// <para>0 扫码枪初始化</para>
        /// <para>1 读取条码</para>
        /// <para>2 条码校验</para>
        /// <para>20 扫码成功</para>
        /// <para>83 扫码NG</para>
        /// <para>84 校验失败 异常排出</para></summary>
        private int fullscanStep2 = 0;
        /// <summary>
        /// 对角扫码流程步
        /// </summary>
        public int[] angleScanStep = new int[4];
        /// <summary>
        /// 托盘扫码流程步
        /// <para>0 扫码枪初始化</para>
        /// <para>1 读取条码</para>
        /// <para>2 Mes校验</para>
        /// <para>20 扫码成功</para>
        /// <para>80 扫码NG</para>
        /// <para>82 Mes校验失败 异常排出</para>
        /// </summary>
        private int trayScanStep = 0;
        /// <summary>
        /// 面扫电芯条码1
        /// </summary>
        private List<FullScanBTData> fsDatas = new List<FullScanBTData>();
        /// <summary>
        /// 对角电芯条码
        /// </summary>
        private List<FullScanBTData> angleData = new List<FullScanBTData>();

        private int step = 0;

        private string trayCode;

        #region plc -> pc
        public bool PLCAuto { get; set; }
        public bool PLCAlarm { get; set; }
        /// <summary>
        /// 托盘请求扫码
        /// </summary>
        public bool PLCReqScan { get; set; }
        /// <summary>
        /// 电芯扫码请求1
        /// </summary>
        public bool PLCReqFullScan1 { get; set; }
        /// <summary>
        /// 电芯扫码请求2
        /// </summary>
        public bool PLCReqFullScan2 { get; set; }
        /// <summary>
        /// 对角扫码请求
        /// </summary>
        public bool PLCReqAngelScan { get; set; }
        #endregion
        #region pc -> plc


        #endregion

        public FullscanConfig Config
        {
            get => config;
            set => SetProperty(ref config, value);
        }

        public bool IsManual { get => isManual; set => SetProperty(ref isManual, value); }


        /// <summary>
        /// 面扫数据集合
        /// </summary>
        public ObservableCollection<wcs_fullscan_data> FullscanDatas { get => fullscanDatas; set => SetProperty(ref fullscanDatas, value); }

        public string TrayCode { get => trayCode; set => SetProperty(ref trayCode, value); }

        public FullScanView() : base()
        {
            InitializeComponent();
            LogName = "面扫日志";
            Loaded += (s, e) =>
            {
                Config = JsonHelper.ReadJson<FullscanConfig>(ConfigPath, true);
                CurrentShift = Config.CurrentShift;
                DeviceId = Config.DeviceId;
                TrayCode = Config.TrayCode;
                Load();
            };

            PreviewMouseDown += (s, e) =>
            {
                if (GlobalPara.TimeoutAutoNav())
                {
                    e.Handled = true;
                }
            };
            Initialzation();
            if (InDesignMode)
            {
                Config = new FullscanConfig();
                FullscanDatas = new ObservableCollection<wcs_fullscan_data>();
                for (int i = 0; i < Config.ChannelCount; i++)
                {
                    FullscanDatas.Add(new wcs_fullscan_data()
                    {
                        ChannelNo = i + 1,
                        TrayCode = "Testcode001",
                        BatteryCode = $"0ALCESJ23KD00DCBPM{Guid.NewGuid().ToString().Substring(0, 6)}",
                        FullsacnBtCode = $"F0ALCESJ23KD00DCBPM{Guid.NewGuid().ToString().Substring(0, 5)}"
                    });

                }
            }
        }
        private void Initialzation()
        {
            PCtoPLC = new ObservableCollection<SignalItem>()
            {
                //new SignalItem {Id = 1, Title = "上位机启动", Symbol = SymbolRegular.SoundWaveCircle24, Status = 0,SignalType =1 },
                new SignalItem {Id = 1,Title = "托盘扫码完成", Symbol = SymbolRegular.BarcodeScanner24, Status = 0,SignalType =1 },
                new SignalItem {Id = 2,Title = "电芯扫码完成1", Symbol = SymbolRegular.BarcodeScanner24, Status = 0,SignalType =1 },
                new SignalItem {Id = 3,Title = "电芯扫码完成2", Symbol = SymbolRegular.BarcodeScanner24, Status = 0,SignalType =1 },
                new SignalItem {Id = 4,Title = "对角扫码完成", Symbol = SymbolRegular.BarcodeScanner24, Status = 0,SignalType =1 },
            };
            PLCtoPC = new ObservableCollection<SignalItem>()
            {
                //new SignalItem {Id = 1,  Title = "自动", Symbol = SymbolRegular.Connected16, Status = 0 ,SignalType =2},
                //new SignalItem {Id = 2,  Title = "报警", Symbol = SymbolRegular.Warning12, Status = 0,SignalType =2 },
                new SignalItem {Id = 1,  Title="托盘请求扫码",Symbol=SymbolRegular.ArrowUp16,Status = 0,SignalType=2},
                new SignalItem {Id = 2,  Title="电芯请求扫码1",Symbol=SymbolRegular.ArrowUp16,Status = 0,SignalType=2},
                new SignalItem {Id = 3,  Title="电芯请求扫码2",Symbol=SymbolRegular.ArrowUp16,Status = 0,SignalType=2},
                new SignalItem {Id = 4,  Title="对角电芯请求扫码",Symbol=SymbolRegular.ArrowUp16,Status = 0,SignalType=2},
            };
            SystemToPC = new ObservableCollection<SignalItem>()
            {
                 new SignalItem { Id =1,Title = "MES", Symbol = SymbolRegular.CheckmarkCircle24, Status = 0 ,SignalType =2},
                 new SignalItem { Id =2, Title = "PLC", Symbol = SymbolRegular.CheckmarkCircle24, Status = 0 ,SignalType =2},
            };
            if (InDesignMode)
                return;
            BtnConfig.Click += BtnConfig_Click;
            BtnStop.Click += BtnStop_Click;
            BtnPlay.Click += BtnStart_Click;
            BtnData.Click += BtnData_Click;
            BtnLog.Click += BtnLog_Click;
            //FullscanDatas = new ObservableCollection<wcs_fullscan_data>();

        }
        private void Load()
        {
            if (FullscanDatas == null)
            {
                var data = GlobalPara.BaseDA.GetFullscanData();
                FullscanDatas = new ObservableCollection<wcs_fullscan_data>();
                foreach (var item in data)
                {
                    FullscanDatas.Add(item);
                }
            }
        }
        #region 重写

        protected override void Run()
        {
            if (!ReadPLC())
            {
                return;
            }
            //if (PLCAlarm)
            //{
            //    ShowError("PLC报警！请检查触摸屏！");
            //    return;
            //}

            string scanName = Config.IsFullscan ? "面扫扫码枪" : "对角扫码枪";
            #region 托盘扫码

            if (PLCReqScan)
            {
                string name = "托盘扫码枪";
                if (trayScanStep == 0)
                {
                    if (Config.OfflineMode && traycodeReader == null)
                    {
                        trayCode = "TestCode";
                        SetTrayCode(trayCode);
                        trayScanStep = 2;
                    }
                    else
                    {
                        if (traycodeReader.Connection(out string msg))
                        {
                            traycodeReader.Init();
                            trayScanStep = 1;
                            ShowMsg($"{name}开始扫码");
                            traycodeReader.Run();
                        }
                        else
                            ShowMsg(msg);
                    }
                }
                if (trayScanStep == 1)
                {
                    if (traycodeReader.ReadEnd)
                    {
                        var code = traycodeReader.Barcode;
                        if (!string.IsNullOrWhiteSpace(code) && !code.Contains("NOREAD") && !code.ToUpper().Contains("NG"))
                        {
                            ShowMsg($"{name}获取条码成功[{code}]");
                            trayCode = code;
                            SetTrayCode(code);
                            WriteConfig(Config);
                            trayScanStep = 2;
                        }
                        else
                        {
                            ShowError($"{name}获取条码失败[{code}]");
                            trayScanStep = 80;
                        }
                    }
                }
                if (trayScanStep == 2)
                {
                    if (Config.OfflineMode)
                    {
                        ShowMsg($"{name}MES校验成功，本地模式");
                        trayScanStep = 20;
                    }
                    else
                    {
                        var result = GlobalPara.FMSApi.GetCellListByTrayId(trayCode);
                        if (result.code == 200)
                        {

                            var cells = JsonConvert.DeserializeObject<List<GetCellListByTrayIdData>>(result.data?.ToString());

                            //更新界面 
                            FullscanDatas.Clear();
                            if (Config.IsFullscan)
                            {
                                foreach (var item in cells)
                                {
                                    FullscanDatas.Add(new wcs_fullscan_data()
                                    {
                                        ChannelNo = item.Channel,
                                        BatteryCode = item.SFC,
                                    });
                                }
                            }
                            else
                            {
                                for (int i = 0; i < cells.Count; i++)
                                {
                                    if (i == 0 || i == 11 || i == 24 || i == 35)
                                    {
                                        FullscanDatas.Add(new wcs_fullscan_data()
                                        {
                                            ChannelNo = cells[i].Channel,
                                            BatteryCode = cells[i].SFC,
                                        });
                                    }
                                }
                            }
                            GlobalPara.BaseDA.UpdateFullscanData(FullscanDatas.ToList());
                            ShowMsg($"[{trayCode}]{name}获取托盘信息成功，msg:{result.msg}");
                            SetTrayCode(trayCode);
                            trayScanStep = 20;
                        }
                        else
                        {
                            ShowError($"{name}获取电芯条码失败，msg:{result.msg}");
                            trayScanStep = 82;
                        }
                    }
                }
                if (trayScanStep == 20)
                {
                    if (commPLC.Write(new WriteFormat { Address = DB_托盘扫码结果, Value = 1 }).IsSuccess)
                        ShowMsg($"{name}扫码成功，发送PLC指令成功");
                    else
                        ShowError($"{name}扫码成功，发送PLC指令失败");
                }
                if (trayScanStep == 80)
                {
                    if (commPLC.Write(new WriteFormat { Address = DB_托盘扫码结果, Value = 2 }).IsSuccess)
                        ShowMsg($"{name}扫码NG，发送PLC指令成功");
                    else
                        ShowError($"{name}扫码NG，发送PLC指令失败");
                }
                if (trayScanStep == 82)
                {
                    if (commPLC.Write(new WriteFormat { Address = DB_托盘扫码结果, Value = 3 }).IsSuccess)
                        ShowMsg($"{name}扫码结束，MES校验失败，异常排出，发送PLC指令成功");
                    else
                        ShowError($"{name}扫码结束，MES校验失败，异常排出，发送PLC指令失败");
                }

            }
            else
            {
                trayScanStep = 0;
            }
            #endregion
            #region 电芯扫码
            if (Config.IsFullscan)
            {
                //面扫第一次扫码
                if (PLCReqFullScan1)
                {
                    FullscanHandel(1, ref fullscanStep1, ref fsDatas);
                }
                else
                {
                    fullscanStep1 = 0;
                }
                //面扫第二次扫码
                if (PLCReqFullScan2)
                {
                    FullscanHandel(2, ref fullscanStep2, ref fsDatas);
                }
                else
                {
                    fullscanStep2 = 0;
                }
            }
            else
            {
                if (PLCReqAngelScan)
                {
                    if (angleData != null)
                    {
                        angleData.Clear();
                    }

                    AngelScanHandel(step, ref angleScanStep, ref angleData);

                }
                else
                {
                    step = 0;
                    for (int i = 0; i < 4; i++)
                    {
                        angleScanStep[i] = 0;
                    }
                }

            }
            #endregion
        }
        private void FullscanHandel(int scanTime, ref int fullscanStpe, ref List<FullScanBTData> batteryCodes)
        {
            string endScanDB = scanTime == 1 ? DB_电芯扫码完成1 : DB_电芯扫码完成2;
            string scanName = $"第[{scanTime}]次面扫";
            if (fullscanStpe == 0)
            {
                if (fullscanReader.Connection(out string msg))
                {
                    fullscanReader.Init();
                    ShowMsg($"{scanName},开始扫码");
                    fullscanReader.Run();
                    fullscanStpe = 1;
                }
                else
                    ShowMsg(msg);
            }
            if (fullscanStpe == 1)
            {
                if (fullscanReader.ReadEnd)
                {
                    var code = traycodeReader.Barcode;
                    //1.用`_`分隔 每个电芯
                    //2.用逗号`,`分隔 通道和电芯
                    var batts = code.Split('_');
                    if (batteryCodes == null)
                    {
                        batteryCodes = new List<FullScanBTData>();
                    }
                    if (scanTime == 1)
                    {
                        batteryCodes.Clear();
                    }
                    //第二次扫码进行通道偏移
                    int offset = scanTime == 2 ? 6 : 0;
                    for (int i = 0; i < batts.Length; i++)
                    {
                        var tempBatt = batts[i].Split(',');

                        batteryCodes.Add(new FullScanBTData()
                        {
                            Channel = tempBatt[0].CastTo(0) - offset,
                            BatteryCode = tempBatt[1]
                        });
                    }
                    //更新界面
                    foreach (var item in batteryCodes)
                    {
                        var single = FullscanDatas.Where(a => a.ChannelNo == item.Channel).FirstOrDefault();
                        if (single != null)
                        {
                            single.FullsacnBtCode = item.BatteryCode;
                        }
                    }
                    fullscanStep1 = 2;

                }
            }
            if (fullscanStpe == 2)
            {
                if (scanTime == 2)
                {
                    fullscanStpe = FullscanCheck();
                }
                else
                {
                    fullscanStpe = 20;
                }
            }
            if (fullscanStpe == 20)
            {
                if (commPLC.Write(new WriteFormat { Address = endScanDB, Value = 1 }).IsSuccess)
                    ShowMsg($"{scanName}扫码成功，发送PLC指令成功");
                else
                    ShowError($"{scanName}扫码成功，发送PLC指令失败");
            }

            if (fullscanStpe == 84)
            {
                if (commPLC.Write(new WriteFormat { Address = endScanDB, Value = 3 }).IsSuccess)
                    ShowMsg($"{scanName}校验失败数量超过上限，异常排出，发送PLC指令成功");
                else
                    ShowError($"{scanName}校验失败数量超过上限,扫码失败，发送PLC指令失败");
            }
            if (fullscanStpe == 85)
            {
                if (commPLC.Write(new WriteFormat { Address = endScanDB, Value = 2 }).IsSuccess)
                    ShowMsg($"{scanName}扫码失败数量超过上限,发送PLC指令成功");
                else
                    ShowError($"{scanName}校验失败数量超过上限,发送PLC指令失败");
            }
        }

        /// <summary>
        /// 校验成功返回20，返回84校验失败, 返回85扫码失败
        /// </summary>
        /// <returns></returns>
        private int FullscanCheck()
        {
            //两次电芯扫码结果 与 mes的电芯 进行比较
            int checkNgCount = 0;

            ShowMsg("芯扫码结果与mes的电芯信息开始校验");
            //扫码失败NG数量
            int scanNgCount = fsDatas.Count(a => a.BatteryCode.ToLower().Contains("ng"));

            if (scanNgCount >= config.FSAllowScanNGCount)
            {
                ShowError($"扫码失败数量[{scanNgCount}]大于等于设定数量[{Config.FSAllowScanNGCount}]，校验失败！");
                return 85;
            }
            //面扫
            for (int i = 0; i < FullscanDatas.Count; i++)
            {
                var data = FullscanDatas[i];
                //信息无条码不做校验
                if (string.IsNullOrWhiteSpace(data.BatteryCode))
                {
                    data.Result = 3;
                    ShowMsg($"信息条码[{data.ChannelNo}]无条码信息");
                    continue;
                }
                //获取扫码条码
                var btCode = fsDatas[data.ChannelNo - 1].BatteryCode;
                if (btCode.ToLower().Contains("ng"))
                {
                    //扫码NG 
                    data.Result = 4;
                }
                else if (data.BatteryCode.Trim() == btCode.Trim())
                {
                    data.Result = 1;
                }
                else
                {
                    //校验失败
                    data.Result = 2;
                    checkNgCount++;
                }
                ShowMsg($"信息条码[{data.ChannelNo}][{data.BatteryCode.Trim()}] 扫码条码[{btCode.Trim()}] 校验{(data.Result == 1).GetBoolString()}");
            }
            //是否成功都添加到历史表
            GlobalPara.BaseDA.AddFullscanData_H(FullscanDatas.ToList());
            if (checkNgCount >= Config.FSAllowCheckNGCount)
            {
                //修改盘状态为 异常盘
                var fmsResult = GlobalPara.FMSApi.UpdataTrayInfo(TrayCode, 1);
                ShowError($"修改[{TrayCode}]为异常盘{(fmsResult.code == 200).GetBoolString()},{fmsResult.msg}");
                ShowError($"校验失败数量[{checkNgCount}]大于等于设定数量[{Config.FSAllowCheckNGCount}]，校验失败！");
                return 84;
            }


            return 20;
        }

        private void AngelScanHandel(int step, ref int[] angleScanStep, ref List<FullScanBTData> batteryCodes)
        {
            if (step == 0)
            {
                for (int i = 0; i < angleScanStep.Length; i++)
                {
                    BarcodeReader barcodeReader = i == 0 ? angleScanReader1 : i == 1 ? angleScanReader2 : i == 2 ? angleScanReader3 : angleScanReader4;
                    int channel = i == 0 ? 1 : i == 1 ? 12 : i == 2 ? 25 : 36;
                    if (angleScanStep[i] == 0)
                    {
                        if (barcodeReader.Connection(out string msg))
                        {
                            barcodeReader.Init();
                            ShowMsg($"对角扫码枪{i + 1},开始扫码");
                            barcodeReader.Run();
                            angleScanStep[i] = 1;
                        }
                        else
                            ShowMsg(msg);
                    }
                    if (angleScanStep[i] == 1)
                    {
                        if (barcodeReader.ReadEnd)
                        {
                            string battcode = barcodeReader.Barcode;
                            if (!string.IsNullOrWhiteSpace(battcode) && !battcode.Contains("NOREAD") && !battcode.ToUpper().Contains("NG"))
                            {
                                ShowMsg($"对角扫码枪_{i + 1}获取条码成功[{battcode}]");
                                batteryCodes.Add(new FullScanBTData
                                {
                                    Channel = channel,
                                    BatteryCode = battcode
                                });
                                var single = FullscanDatas.Where(a => a.ChannelNo == channel).FirstOrDefault();
                                if (single != null)
                                {
                                    single.FullsacnBtCode = battcode;
                                }
                            }
                        }
                    }
                }
                step = 1;
            }
            if (step == 1)
            {
                step = anglescanCheck();
            }
            if (step == 20)
            {
                if (commPLC.Write(new WriteFormat { Address = "152.1", Value = 1 }).IsSuccess)
                    ShowMsg($"对角扫码成功，发送PLC指令成功");
                else
                    ShowError($"对角扫码成功，发送PLC指令失败");
            }

            if (step == 84)
            {
                if (commPLC.Write(new WriteFormat { Address = "152.1", Value = 3 }).IsSuccess)
                    ShowMsg($"对角校验失败数量超过上限，异常排出，发送PLC指令成功");
                else
                    ShowError($"对角校验失败数量超过上限,扫码失败，发送PLC指令失败");
            }
            if (step == 85)
            {
                if (commPLC.Write(new WriteFormat { Address = "152.1", Value = 2 }).IsSuccess)
                    ShowMsg($"对角扫码失败数量超过上限,发送PLC指令成功");
                else
                    ShowError($"对角校验失败数量超过上限,发送PLC指令失败");
            }



        }
        private int anglescanCheck()
        {
            //两次电芯扫码结果 与 mes的电芯 进行比较
            int checkNgCount = 0;

            ShowMsg("芯扫码结果与mes的电芯信息开始校验");
            //扫码失败NG数量
            int scanNgCount = angleData.Count(a => a.BatteryCode.ToLower().Contains("ng"));

            if (scanNgCount >= Config.FSAllowScanNGCount)
            {
                ShowError($"扫码失败数量[{scanNgCount}]大于等于设定数量[{Config.FSAllowScanNGCount}]，校验失败！");
                return 85;
            }
            //面扫
            for (int i = 0; i < FullscanDatas.Count; i++)
            {
                var data = FullscanDatas[i];
                //信息无条码不做校验
                if (string.IsNullOrWhiteSpace(data.BatteryCode))
                {
                    data.Result = 3;
                    ShowMsg($"信息条码[{data.ChannelNo}]无条码信息");
                    continue;
                }
                //获取扫码条码
                var btCode = angleData[i].BatteryCode;
                if (btCode.ToLower().Contains("ng"))
                {
                    //扫码NG 
                    data.Result = 4;
                }
                else if (data.BatteryCode.Trim() == btCode.Trim())
                {
                    data.Result = 1;
                }
                else
                {
                    //校验失败
                    data.Result = 2;
                    checkNgCount++;
                }
                ShowMsg($"信息条码[{data.ChannelNo}][{data.BatteryCode.Trim()}] 扫码条码[{btCode.Trim()}] 校验{(data.Result == 1).GetBoolString()}");
            }
            //是否成功都添加到历史表
            GlobalPara.BaseDA.AddFullscanData_H(FullscanDatas.ToList());
            if (checkNgCount >= Config.FSAllowCheckNGCount)
            {
                //修改盘状态为 异常盘
                var fmsResult = GlobalPara.FMSApi.UpdataTrayInfo(TrayCode, 1);
                ShowError($"修改[{TrayCode}]为异常盘{(fmsResult.code == 200).GetBoolString()},{fmsResult.msg}");
                ShowError($"校验失败数量[{checkNgCount}]大于等于设定数量[{Config.FSAllowCheckNGCount}]，校验失败！");
                return 84;
            }


            return 20;
        }
        protected override bool SelfCheck()
        {
            if (!ConnectDevice<SiemensPLC>(ref commPLC, Config.PLCConfig))
                return false;
            if (!ConnectScan<RFIDModebusReader>(ref traycodeReader, Config.TraycodeReaderConfig))
                return false;

            if (Config.IsFullscan)
            {
                if (!ConnectScan<Fullscanner>(ref fullscanReader, Config.FullscanReaderConfig))
                    return false;
            }
            else
            {
                if (!ConnectScan<Scanner>(ref angleScanReader1, Config.AngleScanConfig1))
                    return false;
                if (!ConnectScan<Scanner>(ref angleScanReader2, Config.AngleScanConfig2))
                    return false;
                if (!ConnectScan<Scanner>(ref angleScanReader3, Config.AngleScanConfig3))
                    return false;
                if (!ConnectScan<Scanner>(ref angleScanReader4, Config.AngleScanConfig4))
                    return false;
            }
            SystemToPC.SetSignalStatus(2, 1);
            ShowMsg("自检成功");
            return true;
        }

        protected override bool Stop()
        {
            commPLC?.Disconnect();
            fullscanReader?.Disconnection();
            traycodeReader?.Disconnection();

            SystemToPC.SetAllStatus(0);
            PLCtoPC.SetAllStatus(0);
            PCtoPLC.SetAllStatus(0);
            IsManual = false;
            cahceMsg.Clear();
            SystemToPC.SetSignalStatus(2, 0);
            ShowError("停止运行！");
            return true;
        }
        #endregion
        #region PLC读取
        private bool ReadPLC()
        {
            var readPlcToPcResult = commPLC.Read(new ReadFormat() { Address = "DB152.0", Length = 3, TypeCode = AddressType.Int16 });
            if (!readPlcToPcResult.IsSuccess)
            {
                ShowError($"读取PLC->PC失败，{readPlcToPcResult.Message}");
                return false;
            }
            var plcValues = readPlcToPcResult.Results.OfType<short>().ToArray();
            //PLCAuto = plcValues[0] == 1;
            //PLCAlarm = plcValues[1] == 1;
            PLCReqScan = plcValues[0] == 1;
            if (config.IsFullscan)
            {
                PLCReqFullScan1 = plcValues[1] == 1;
                PLCReqFullScan2 = plcValues[2] == 1;
            }
            else
                PLCReqAngelScan = plcValues[1] == 1;


            for (int i = 1; i <= plcValues.Length; i++)
            {
                if (!config.IsFullscan && i > 1)
                {
                    i = i + 2;
                }
                PLCtoPC.SetSignalStatus(i, plcValues[i - 1]);
            }
            return true;
        }
        #endregion

        /// <summary>
        /// 定位到Datagrid对应行
        /// </summary>
        /// <param name="channelNo"></param>
        private void MoveSv(int channelNo)
        {
            int index = channelNo - 1;
            if (index < 0)
                return;
            dataGrid.ScrollIntoView(dataGrid.Items[index]);

        }

        private void SetTrayCode(string trayCode)
            => TrayCode = trayCode;
        #region UI事件
        private void BtnData_Click(object sender, RoutedEventArgs e)
        {
            GlobalPara.NavigateViewPara("11", new View.InternalView.DeviceData()
            {
                Dt = GlobalPara.BaseDA.GetFullscanDataH("", "", "", ""),
                //Dt3 = GlobalPara.BaseDA.GetDTAlarmH(Config.DeviceId, "", "", ""),
                DeviceId = Config.DeviceId,

            });
        }

        private void BtnConfig_Click(object sender, RoutedEventArgs e)
        {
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



        #endregion

        int index = 1;
        private void Button_Click(object sender, RoutedEventArgs e)
        {


            //GlobalPara.BaseDA.UpdateFullscanData(FullscanDatas.ToList());
            //SetDataGridRowBackground();

            var temp = FullscanDatas.Where(a => a.ChannelNo == index).FirstOrDefault();
            if (temp == null) return;

            temp.Result = 3;// toggle ? 1 : 0;
            temp.FullsacnBtCode = $"F0ALCESJ23KD00DCBPM{Guid.NewGuid().ToString().Substring(0, 5)}";// toggle ? 1 : 0;
            MoveSv(index);

            index++;
        }

    }
}
