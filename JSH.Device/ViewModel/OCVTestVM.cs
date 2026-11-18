using ApiHandle;
using Communication;
using Communication.Base;
using Communication.Configs;
using Communication.PLC;
using Communication.SerialPortm;
using Communication.TCP;
using Confluent.Kafka;
using DataBase.DAL;
using DataBase.Entity;
using DocumentFormat.OpenXml.Drawing;
using DocumentFormat.OpenXml.Drawing.Charts;
using DocumentFormat.OpenXml.InkML;
using DocumentFormat.OpenXml.Office2010.CustomUI;
using DocumentFormat.OpenXml.Office2016.Drawing.ChartDrawing;
using Helper;
using JSH.Device.Caches;
using JSH.Device.Configs;
using JSH.Device.Controls;
using JSH.Device.Tools.Helper.Models;
using JSH.Device.Tools.PropertyGird;
using JSH.Device.Tools.ScannerBase;
using JSH.Device.View.InternalView;
using MathNet.Numerics.Random;
using Microsoft.Xaml.Behaviors.Layout;
using MySqlX.XDevAPI;
using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Collections.ObjectModel;
using System.IO;
using System.IO.Ports;
using System.Linq;
using System.Net.Sockets;
using System.Reflection;
using System.Text;
using System.Threading;
using System.Threading.Tasks;
using System.Web.Configuration;
using System.Windows;
using System.Windows.Input;
using Utility;
using Wpf.Ui.Controls;
using static JSH.Device.ApiHandle.HandleBase;
using static JSH.Device.Configs.OCVTestConfig;
using static System.Runtime.CompilerServices.RuntimeHelpers;


namespace JSH.Device.ViewModel
{
    public class OCVTestVM : DeviceViewModel<ConstraintMachineDataAccess, OCVTestConfig, OcvCache>
    {
        public OCVTestVM() : base()
        {
            Initialzation();
            BtnHandlePLCCommand = new RelayCommand(BtnHandlePLC_Click);
            HandlechannelCommand = new RelayCommand(Handlechannel_Click);
            RescanCommand = new RelayCommand((s) =>
            {
                TrayScanStatus = 0;
            });
        }
        #region 字段
        public ICommand BtnHandlePLCCommand { get; set; }
        public ICommand HandlechannelCommand { get; set; }
        public ICommand RescanCommand { get; set; }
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
        /// 环境温度表
        /// </summary>
        CommunicationBase commCellTMeter;
        /// <summary>
        /// 环境温度表
        /// </summary>
        CommunicationBase commEnvTMeter;
        /// <summary>
        /// 托盘扫码枪
        /// </summary>
        Scanner commTrayScan;
        int trayScanStatus;
        /// <summary>
        /// 扫码流程步
        /// </summary>
        public int TrayScanStatus { get { return trayScanStatus; } set { SetProperty(ref trayScanStatus, value); } }
        /// <summary>
        /// 切换板1
        /// </summary>
        CommunicationBase commSwitchboard;



        private List<wcs_alarm_dic> Alarms;
        /// <summary>
        /// 首次测试
        /// </summary>
        private bool OneTest = true;
        /// <summary>
        /// 记录测试通道
        /// </summary>
        private int TestChannel;
        private int MasterTestChannel;
        private int ClearTestChannel;
        string TestMode { get; set; }

        Visibility girdContentVisibility;
        public Visibility GirdContentVisibility { get => girdContentVisibility; set => SetProperty(ref girdContentVisibility, value); }
        Visibility girdMasterContentVisibility;
        public Visibility GirdMasterContentVisibility { get => girdMasterContentVisibility; set => SetProperty(ref girdMasterContentVisibility, value); }
        Visibility girdClearContentVisibility;
        public Visibility GirdClearContentVisibility { get => girdClearContentVisibility; set => SetProperty(ref girdClearContentVisibility, value); }

        public bool NeedClear = false;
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
        /// 测试的流程步
        /// </summary>
        private int StartTestStep = 0;
        private string FmsDeviceType = "";
        private string MesInterFaceName = "";
        /// <summary>
        /// 整盘重测
        /// </summary>
        private bool TrayReTest = false;
        public float keya;
        /// <summary>
        /// NG电池重测次数
        /// </summary>
        private int NGCellReTest = 0;
        /// <summary>
        /// NG电池数量
        /// </summary>
        private int NGCellCount = 0;
        /// <summary>
        /// 出盘流程步
        /// </summary>
        private int EndTestStep { get; set; }

        bool BL = true;
        #endregion
        protected override void Run()
        {
            ReadAlarm(Alarms, commPLC);
            commPLC.Write(new WriteFormat() { Address = "804", Value = BL ? 1 : 0 });
            BL = !BL;
            PLCtoPC.SetSignalStatus(15, AlarmStr.Count() > 1 ? 1 : 0);
          


           

        }

        protected override DeviceData SelectData()
        {
            var data = new DeviceData { DeviceId = ConfigData.DeviceId };
            data.DtFunc = (s1, s2, s3, s4) =>
            {
                return DA?.GetDTAutoOcvTestH(s1, s2, s3, s4);

            };
            data.DtFunc2 = (s1, s2) =>
            {
                return DA?.GetDTAutoOcvMasterH(s1, s2);

            };
            data.DtFunc3 = (s1, s2, s3, s4) =>
            {
                return DA?.GetDTAlarmH(s1, s2, s3, s4);

            };
            data.DtFunc4 = (s1, s2) =>
            {
                return DA?.GetDTAutoOcvClearH(s1, s2);

            };
            data.DtFunc5 = (s1, s2) =>
            {
                return DA?.GetDTAutoOcvTestMSAH(s1, s2);

            };
            data.Dt = GlobalPara.BaseDA.GetDTAutoOcvTestH("", "", "", "");
            data.Dt2 = GlobalPara.BaseDA.GetDTAutoOcvMasterH("", "");
            data.Dt3 = GlobalPara.BaseDA.GetDTAlarmH(ConfigData.DeviceId, "", "", "");
            data.Dt4 = GlobalPara.BaseDA.GetDTAutoOcvClearH("", "");
            data.Dt5 = GlobalPara.BaseDA.GetDTAutoOcvTestMSAH("", "");
            return data;
        }
        public override void RunTask()
        {
            base.RunTask();
            MO.AddListener(new SignalPoint
            {
                DbNumber = 900,
                ByteOffset = 0,
                DataType = AddressType.Int16,
            }, (s, e) =>
            {
                PLCtoPC.SetSignalStatus(1, Convert.ToInt16(e.NewValue) == 1 ? 1 : 0);
                plcAuto = Convert.ToInt16(e.NewValue) == 1;
                CacheData.IsManual = !plcAuto;
            });
            MO.AddListener(new SignalPoint
            {
                DbNumber = 901,
                ByteOffset = 0,
                DataType = AddressType.Int16,
            }, (s, e) =>
            {
                PLCtoPC.SetSignalStatus(2, Convert.ToInt16(e.NewValue) == 2 ? 1 : 0);
            });

            MO.AddListener(new SignalPoint
            {
                DbNumber = 905,
                ByteOffset = 0,
                DataType = AddressType.Int16,
            }, (s, e) =>
            {

                PLCtoPC.SetSignalStatus(6, Convert.ToInt16(e.NewValue) == 1 ? 1 : 0);
            });
            MOAddListener(0, (s, e) =>
            {
                PLCtoPC.SetSignalStatus(3, Convert.ToInt16(e.NewValue));
                if (Convert.ToInt16(e.NewValue) == 1)
                {
                    TrayScan();

                    if (TrayScanStatus == 1)
                    {
                        e.IsFinished = false;
                    }
                }
                else
                {
                    TrayScanStatus = 0;
                }
            }, DbNumber: 902);

            MO.AddListener(new SignalPoint
            {
                DbNumber = 903,
                ByteOffset = 0,
                DataType = AddressType.Int16,
            }, (s, e) =>
            {
                if (PlcAuto && !PlcInAlarm)
                {
                    try
                    {
                        PLCtoPC.SetSignalStatus(4, Convert.ToInt16(e.NewValue));
                        if (Convert.ToInt16(e.NewValue) == 1)
                        {
                            //请求测试
                            Test();
                            if (StartTestStep <= 3)
                            {
                                e.IsFinished = false;
                            }
                        }
                        else
                        {
                            StartTestStep = 0;
                        }
                    }
                    catch (Exception ex)
                    {
                        e.IsFinished = false;
                        ShowError(ex.ToString());
                        throw ex;
                    }
                    finally
                    {
                        WriteCache();
                    }
                }
                else
                {
                    e.IsFinished = false;
                }


            });

            MOAddListener(0, (s, e) =>
            {
                PLCtoPC.SetSignalStatus(5, Convert.ToInt16(e.NewValue));
                if (Convert.ToInt16(e.NewValue) == 1)
                {
                    //请求出盘
                    OutTray(false);

                }
                if (Convert.ToInt16(e.NewValue) == 2)
                {
                    //请求异常出盘
                    OutTray(true);

                }
                else
                {
                    EndTestStep = 0;
                }
            }, DbNumber: 904);

            MO.Start();
        }
        protected override bool SelfCheck()
        {
            if (!ConnectDevice<SchneiderPLC>(ref commPLC, ConfigData.PLCConfig)) return false;
            if (commPLC is PLCBase pb)
            {

                InitMO(pb);

            }

            if (ConfigData.TraycodeReaderConfig.Enanble)
                if (!ConnectScan(ref commTrayScan, ConfigData.TraycodeReaderConfig)) return false;
            if (ConfigData.ResistanceMeterConfig.Enanble)
            {
                if (!ConnectDevice<TCPClientComm>(ref commRMeter, ConfigData.ResistanceMeterConfig)) return false;
            }
            else
            {
                commRMeter = null;
            }
            if (ConfigData.CellTemperatureConfig.Enanble)
            {
                ConnectAsync(ConfigData.CellTemperatureConfig).Wait();
            }
            if (ConfigData.SwitchboardCOM.Enanble)
                if (!ConnectDevice<SerialPortComm>(ref commSwitchboard, ConfigData.SwitchboardCOM)) return false;
            if (commRMeter != null)
            {
                if (!ConnectMeter(commRMeter, 2, "*IDN?\r\n")) return false;

                commRMeter.Write(":FUNC RV\r\n");
                commRMeter.Write(":RES:RANG 3m\r\n");
                commRMeter.Write(":RES:CURR LOW\r\n");
                //commRMeter.Write(":RES:DIG 6\r\n");
                commRMeter.Write(":VOLT:RANG 10V");//量程
                commRMeter.Write(":SAMP:RATE MEDIUM2");//MEDIUM2采样
                commRMeter.Write(":RES:MIR:STAT ON\r\n");//MIR模式
                commRMeter.Write(":TRIG:SOUR INT\r\n");//内部触发
                commRMeter.Write(":TRIG:DEL:STAT OFF\r\n");//触发延时

                commRMeter.Write(":CALC:AVER:STAT OFF\r\n"); //平均值
                commRMeter.Write(":CALC:AVER:COUN 5\r\n");//平均值次数

            }
            TestMode = ConfigData.EnableMes && ConfigData.EnableFMS ? "联机模式" : !ConfigData.EnableMes && ConfigData.EnableFMS ? "联机手动模式" : !ConfigData.EnableMes && !ConfigData.EnableFMS ? "本地模式" : "未知模式";

            if (TestMode.Contains("未知模式"))
            {
                ShowError($"当前模式勾选错误，自检失败！请到【配置】-【参数设置】查看");
                return false;
            }
            if (ConfigData.EnableMes)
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

            SetPage(CacheData.TrayType);
            commPLC.Write(new WriteFormat() { Address = "800", Value = 1 });
            ShowMsg("自检成功！");
            return true;
        }
        private void SetPage(int type)
        {
            System.Windows.Application.Current.Dispatcher.Invoke(() =>
            {
                GirdContentVisibility = type == 0 ? Visibility.Visible : type == 1 ? Visibility.Visible : Visibility.Collapsed;
                GirdMasterContentVisibility = type == 2 ? Visibility.Visible : Visibility.Collapsed;
                GirdClearContentVisibility = type == 3 ? Visibility.Visible : Visibility.Collapsed;
            });
        }
        /// <summary>
        /// 读取PLC报警信息
        /// </summary>
        /// <param name="dics"></param>
        /// <param name="commPLC"></param>
        protected void ReadAlarm(List<wcs_alarm_dic> dics, CommunicationBase commPLC)
        {


            if (dics == null || dics.Count == 0) { return; }

            foreach (var item in dics)
            {
                var data = commPLC.Read(new ReadFormat() { Address = item.SignalDB.TrimStart('D'), TypeCode = AddressType.Boolean, });
                if (data.Result is bool)
                {
                    System.Windows.Application.Current.Dispatcher.BeginInvoke(new Action(() =>
                    {
                        if ((bool)data.Result && !AlarmStr.Any(s => s.ID == item.ID))
                        {
                            AlarmStr.Add(new AlarmData()
                            {
                                AlarmInfo = $"{DateTime.Now:yyyy-MM-dd HH:mm:ss}:{item.AlarmInfo}",
                                //DeviceID=ConfigData.DeviceId,
                                ID = item.ID,
                                AlarmTime = DateTime.Now,
                            });
                            //存入数据库
                            GlobalPara.BaseDA.AlarmStart(item);
                        }
                        else if (!(bool)data.Result && AlarmStr.Any(s => s.ID == item.ID))
                        {
                            AlarmStr.Remove(AlarmStr.FirstOrDefault(x => x.ID == item.ID));
                        }
                    }));
                }
            }
            System.Windows.Application.Current.Dispatcher.BeginInvoke(new Action(() =>
            {
                PlcInAlarm = AlarmStr.Any();
            }));

        }

        /// <summary>
        /// 设备连接
        /// </summary>
        /// <param name="comm"></param>
        /// <param name="signalId"></param>
        /// <param name="cmd"></param>
        /// <returns></returns>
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
        protected override bool Stop()
        {
            MO?.Stop();
            MO?.ClearListeners();
            commPLC?.Write(new WriteFormat() { Address = "800", Value = 0 });
            commPLC?.Disconnect();
            commTrayScan?.Disconnection();
            commVMeter?.Disconnect();
            commNVMeter?.Disconnect();
            commPVMeter?.Disconnect();
            commRMeter?.Disconnect();
            commCellTMeter?.Disconnect();
            commEnvTMeter?.Disconnect();
            commSwitchboard?.Disconnect();

            client?.Close();
            client?.Dispose();
            SystemToPC.SetAllStatus(0);
            PLCtoPC.SetAllStatus(0);
            PCtoPLC.SetAllStatus(0);
            CacheData.IsManual = false;
            WriteCache();
            cahceMsg.Clear();
            ShowError("停止运行！");
            return true;
        }
        private void Initialzation()
        {
            PCtoPLC = new ObservableCollection<SignalItem>()
            {
                new SignalItem {Id = 1,Title = "上位机启动", Symbol = SymbolRegular.SoundWaveCircle24, Status = 0,SignalType =1 },
                new SignalItem {Id = 2,Title = "扫码完成", Symbol = SymbolRegular.BarcodeScanner24, Status = 0,SignalType =1 },
                new SignalItem {Id = 6,Title = "允许出盘", Symbol = SymbolRegular.SoundWaveCircle24, Status = 0,SignalType =1 },
                new SignalItem {Id = 3,Title = "测试完成", Symbol = SymbolRegular.SoundWaveCircle24, Status = 0,SignalType =1 },
            };
            PLCtoPC = new ObservableCollection<SignalItem>()
            {
                new SignalItem {Id = 1,  Title = "自动", Symbol = SymbolRegular.Connected16, Status = 0 ,SignalType =2},
                new SignalItem {Id = 6,  Title = "心跳", Symbol = SymbolRegular.CheckmarkCircle16, Status = 0,SignalType =2 },
                new SignalItem {Id = 15,  Title = "报警", Symbol = SymbolRegular.Warning12, Status = 0,SignalType =2 },
                new SignalItem {Id = 2, Title = "初始化完成", Symbol = SymbolRegular.ArrowStepOver16, Status = 0,SignalType =2 },
                new SignalItem {Id = 4, Title = "测试触发", Symbol = SymbolRegular.SoundWaveCircle24, Status = 0 ,SignalType =2},
                new SignalItem {Id = 3, Title = "扫码请求", Symbol = SymbolRegular.BarcodeScanner24, Status = 0,SignalType =2 },
                new SignalItem {Id = 5, Title="请求出盘",Symbol=SymbolRegular.CheckmarkCircle16,Status = 0,SignalType=2},
            };
            SystemToPC = new ObservableCollection<SignalItem>()
            {
                 new SignalItem { Id =1, Title = "MES", Symbol = SymbolRegular.CheckmarkCircle24, Status = 0 ,SignalType =2},
                 new SignalItem { Id =2, Title = "内阻表", Symbol = SymbolRegular.CheckmarkCircle24, Status = 0 ,SignalType =2},
                 new SignalItem { Id =6, Title = "PLC", Symbol = SymbolRegular.CheckmarkCircle24, Status = 0 ,SignalType =2},
                 new SignalItem { Id =8, Title = "环境温度仪", Symbol = SymbolRegular.CheckmarkCircle24, Status = 0 ,SignalType =2},
                 new SignalItem { Id =9, Title = "切换板", Symbol = SymbolRegular.CheckmarkCircle24, Status = 0 ,SignalType =2},
            };

            if (InDesignMode) return;


            GlobalPara.BaseDA.AlarmEndFromStart();
            LogName = "OCV日志";
            SetPage(CacheData.TrayType);

            GlobalPara.BaseDA.ClearOCVH();

            mes = new CMES(() => GlobalPara.CATLDA.GetMesConfigDataList());
            if (CacheData.OCVData == null)
            {
                CacheData.OCVData = new ObservableCollection<wcs_autoocv_test>();
            }
            if (CacheData.OCVData.Count < ConfigData.ChannelCount)
            {
                CacheData.OCVData.Clear();
                CacheData.OCVData = GlobalPara.BaseDA.GetOcvTest(ConfigData.ChannelCount);
                if (CacheData.OCVData.Count < ConfigData.ChannelCount)
                {

                    for (int i = CacheData.OCVData.Count; i < ConfigData.ChannelCount; i++)
                    {
                        GlobalPara.BaseDA.AddOCVTest(new wcs_autoocv_test { ChannelNo = i + 1 });
                    }
                    CacheData.OCVData.Clear();
                    CacheData.OCVData = GlobalPara.BaseDA.GetOcvTest(ConfigData.ChannelCount);
                }
            }

            if (CacheData.MasterData == null)
            {
                CacheData.MasterData = GlobalPara.BaseDA.GetOcvMaster(ConfigData.ChannelCount);
            }
            if (CacheData.MasterData.Count < ConfigData.ChannelCount)
            {
                CacheData.MasterData.Clear();
                CacheData.MasterData = GlobalPara.BaseDA.GetOcvMaster(ConfigData.ChannelCount);
                if (CacheData.MasterData.Count < ConfigData.ChannelCount)
                {

                    for (int i = CacheData.MasterData.Count; i < ConfigData.ChannelCount; i++)
                    {
                        GlobalPara.BaseDA.AddOCVMaster(new wcs_autoocv_master { ChannelNo = i + 1 });
                    }
                    CacheData.MasterData.Clear();
                    CacheData.MasterData = GlobalPara.BaseDA.GetOcvMaster(ConfigData.ChannelCount);
                }
            }

            if (CacheData.ClearData == null)
            {
                CacheData.ClearData = new ObservableCollection<wcs_autoocv_clear>();
            }
            if (CacheData.ClearData.Count < ConfigData.ChannelCount)
            {
                CacheData.ClearData.Clear();
                CacheData.ClearData = GlobalPara.BaseDA.GetOcvClear(ConfigData.ChannelCount);
                if (CacheData.ClearData.Count < ConfigData.ChannelCount)
                {

                    for (int i = CacheData.ClearData.Count; i < ConfigData.ChannelCount; i++)
                    {
                        GlobalPara.BaseDA.AddOCVClear(new wcs_autoocv_clear { ChannelNo = i + 1 });
                    }
                    CacheData.ClearData.Clear();
                    CacheData.ClearData = GlobalPara.BaseDA.GetOcvClear(ConfigData.ChannelCount);
                }
            }
            var data = ConfigData.OCVConfigs?.FirstOrDefault();
            CacheData.cellFloat = new CellFloat
            {
                VMinMax = data?.VMinMaxOCV,
                IMinMax = data?.IMinMaxOCV,
                EnvCellTMinMax = data?.EnvCellTMinMaxOCV,
                CellTMinMax = data?.CellTMinMaxOCV
            };
            if (ConfigData.Offsets == null)
            {
                ConfigData.Offsets = new List<OffseModel>();
            }
            if (ConfigData.Offsets.Count() < ConfigData.ChannelCount)
            {
                for (int i = ConfigData.Offsets.Count(); i < ConfigData.ChannelCount; i++)
                {
                    ConfigData.Offsets.Add(new OffseModel { ChannelNo = i + 1 });
                }
                JsonHelper.WriteJson(ConfigData, ConfigPath);
            }
            WriteCache();

            Alarms = GlobalPara.BaseDA.GetAlarms(ConfigData.DeviceId);
        }

        [AutoRunTask(1000)]
        protected void UploadWCS()
        {
            if (!IsRunning) return;
            if (ConfigData == null || CacheData == null || ConfigData.PLCConfig == null) return;
            if (string.IsNullOrEmpty(GlobalPara.Config.FMSURL)) return;
            var result = GlobalPara.FMSApi.postDeviceStatus(new Tools.Helper.Models.ZD_DeviceStatus()
            {
                systemCode = ConfigData.DeviceType,
                houseCode = ConfigData.LineCode,
                locationCode = ConfigData.DeviceType,
                deviceStatus = PlcInAlarm ? "3" : (PlcAuto ? "1" : "0"),
                statusType = "0",
                parameters = new ZD_StatusBody()
                {
                    containerCode = CacheData.TrayCode,
                    processCode = CacheData.FmsProcessCode,
                }
            });
            if (result.statusCode != 0)
            {
                ShowError($"与调度FMS链接失败，请检查与FMS的连接");
                throw new Exception("与调度FMS链接失败，请检查与FMS的连接");
            }
        }
        bool UploadOutputData(DateTime startTime, DateTime endTime)
        {
            //这里上传mes 开始时间到结束时间产量
            return false;
        }

        protected override async void BackWork()
        {
            if (ConfigData == null || CacheData == null) return;
            AutoSwitchShifts();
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
            if (ConfigData.EnableFMS)
            {
                if (ConfigData.EnableMaster1 && CheckInTime(currentTime, ConfigData.MasterTime1, CacheData.MasterTimeInsertTime1))
                {
                    ShowMsg($"到达预定时间'{ConfigData.MasterTime1}',执行清零1");
                    if (!NeedClear)
                    {
                        var result1 = GlobalPara.FMSApi.applyToolsByDevice(new ZD_applyToolsByDevice
                        {
                            systemCode = ConfigData.DeviceType,
                            houseCode = ConfigData.LineCode,
                            locationCode = ConfigData.DeviceType + "QL",
                            toolType = ConfigData.DeviceType == "OCV2" ? $"OCV2清零工装" : $"OCV1清零工装",
                        });
                        if (result1.statusCode == 0)
                        {
                            ShowMsg($"{ConfigData.DeviceType}清零工装预约成功");
                            NeedClear = true;
                            await Task.Delay(8000);
                        }
                        else
                        {
                            ShowError($"{ConfigData.DeviceType}清零工装预约失败，信息：{result1.statusMessage},请检查");
                            return;
                        }
                    }
                    else
                    {
                        ShowMsg("已经在要清零工装1,本次呼叫取消");
                    }
                    if (!CacheData.NeedMaster && NeedClear)
                    {
                        ShowMsg($"到达预定时间'{ConfigData.MasterTime1}',执行校准1");
                        var result2 = GlobalPara.FMSApi.applyToolsByDevice(new ZD_applyToolsByDevice
                        {
                            systemCode = ConfigData.DeviceType,
                            houseCode = ConfigData.LineCode,
                            locationCode = ConfigData.DeviceType + "JZ",
                            toolType = ConfigData.DeviceType == "OCV2" ? $"OCV2校准工装" : $"OCV1校准工装",
                        });
                        if (result2.statusCode == 0)
                        {
                            CacheData.NeedMaster = true;
                            CacheData.MasterTimeInsertTime1 = DateTime.Now.ToString("yyyy-MM-dd");
                            WriteCache();
                            ShowMsg($"{ConfigData.DeviceType}校准工装预约成功");
                        }
                        else
                        {
                            ShowError($"{ConfigData.DeviceType}校准工装预约失败，信息：{result2.statusMessage},请检查");
                            return;
                        }
                    }
                    else
                    {
                        ShowMsg("已经在要校准1,本次呼叫取消");
                    }
                }

            }

            if (ConfigData.EnableFMS)
            {
                if (ConfigData.EnableMaster2 && CheckInTime(currentTime, ConfigData.MasterTime2, CacheData.MasterTimeInsertTime2))
                {
                    ShowMsg($"到达预定时间'{ConfigData.MasterTime2}',执行清零2");
                    if (!NeedClear)
                    {
                        var result1 = GlobalPara.FMSApi.applyToolsByDevice(new ZD_applyToolsByDevice
                        {
                            systemCode = ConfigData.DeviceType,
                            houseCode = ConfigData.LineCode,
                            locationCode = ConfigData.DeviceType + "QL",
                            toolType = ConfigData.DeviceType == "OCV2" ? $"OCV2清零工装" : $"OCV1清零工装",
                        });
                        if (result1.statusCode == 0)
                        {
                            ShowMsg($"{ConfigData.DeviceType}清零工装预约成功");
                            NeedClear = true;
                            await Task.Delay(8000);
                        }
                        else
                        {
                            ShowError($"{ConfigData.DeviceType}清零工装预约失败，信息：{result1.statusMessage},请检查");
                            return;
                        }
                    }
                    else
                    {
                        ShowMsg("已经在要清零工装1,本次呼叫取消");
                    }
                    if (!CacheData.NeedMaster && NeedClear)
                    {
                        ShowMsg($"到达预定时间'{ConfigData.MasterTime2}',执行校准2");
                        var result2 = GlobalPara.FMSApi.applyToolsByDevice(new ZD_applyToolsByDevice
                        {
                            systemCode = ConfigData.DeviceType,
                            houseCode = ConfigData.LineCode,
                            locationCode = ConfigData.DeviceType + "JZ",
                            toolType = ConfigData.DeviceType == "OCV2" ? $"OCV2校准工装" : $"OCV1校准工装",
                        });
                        if (result2.statusCode == 0)
                        {
                            CacheData.NeedMaster = true;
                            CacheData.MasterTimeInsertTime2 = DateTime.Now.ToString("yyyy-MM-dd");
                            WriteCache();
                            ShowMsg($"{ConfigData.DeviceType}校准工装预约成功");
                        }
                        else
                        {
                            ShowError($"{ConfigData.DeviceType}校准工装预约失败，信息：{result2.statusMessage},请检查");
                            return;
                        }
                    }
                    else
                    {
                        ShowMsg("已经在要校准2,本次呼叫取消");
                    }
                }
            }
            if (DateTime.Now > CacheData.NextNowChannelNgLjCountDateTime)//当前时间大于下次刷新时间
            {
                //GetChannelNgOneData();
                GetChannelNgData();
                var now = DateTime.Now;
                CacheData.NextNowChannelNgLjCountDateTime = new DateTime(
                    now.Year,
                    now.Month,
                    now.Day + 1,
                    ConfigData.NowChannelNgLjCountDateTime.Hours,
                    ConfigData.NowChannelNgLjCountDateTime.Minutes,
                    0
                    );
                WriteCache();
            }

            base.BackWork();
        }
        public void GetChannelNgData()
        {
            //判断当前时和分是否大于config.NowChannelNgLjCountDateTime
            //若大于获取今日的config.NowChannelNgLjCountDateTime
            //若小于获取昨日的config.NowChannelNgLjCountDateTime

            var datetimes = DateTime.Now;

            var currentTime = new TimeSpan(DateTime.Now.Hour, DateTime.Now.Minute, 0);
            if (currentTime > ConfigData.NowChannelNgLjCountDateTime)
            {
                var now = DateTime.Now;
                datetimes = new DateTime(
                    now.Year,
                    now.Month,
                    now.Day,
                    ConfigData.NowChannelNgLjCountDateTime.Hours,
                    ConfigData.NowChannelNgLjCountDateTime.Minutes,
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
                    ConfigData.NowChannelNgLjCountDateTime.Hours,
                    ConfigData.NowChannelNgLjCountDateTime.Minutes,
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
                CacheData.ChannelNGCount[item.ChannelNo - 1] = item.Count;
            }

        }
        private TcpClient client;
        private NetworkStream stream;
        byte[] buffer;
        /// <summary>
        /// 读取环境温度
        /// </summary>
        [AutoRunTask(500)]
        async Task ReadCellTemperature()
        {
            if (!IsRunning)
            {
                return;
            }
            if (ConfigData == null || ConfigData.CellTemperatureConfig == null || !ConfigData.CellTemperatureConfig.Enanble)
            {
                CacheData.EnvTemperature = (new Random()).Next(100);
                return;
            }
            byte[] dataToSend1 = new byte[] { 0x00, 0x00, 0x00, 0x00, 0x00, 0x06, 0x01, 0x03, 0x00, 0x00, 0x00, 0x64 };


            await SendAndReadAsync(dataToSend1, 1);
            GetTemperatures(buffer, 1);
        }
        public async Task ConnectAsync(TCPClientConfig config, int i = 0)
        {
            try
            {
                client = new TcpClient();
                client.NoDelay = true;
                client.ReceiveTimeout = config.ReceiveTimeOut;
                client.SendTimeout = config.SendTimeOut;
                client.Connect(config.IP, config.Port);
                stream = client.GetStream();
            }
            catch (Exception)
            {
                if (i > 10)
                {
                    throw new Exception("读取温度的设备连接失败");
                }
                await ConnectAsync(config, ++i);
            }
        }
        public async Task SendAndReadAsync(byte[] cmd, int type)
        {
            try
            {
                await stream.WriteAsync(cmd, 0, cmd.Length);
                await stream.FlushAsync();
                await Task.Delay(1000);
                buffer = new byte[209];
                var bytesRead = await stream.ReadAsync(buffer, 0, buffer.Length);
            }
            catch (Exception)
            {
                await ConnectAsync(ConfigData.CellTemperatureConfig);
                await SendAndReadAsync(cmd, type);
            }
        }
        private void GetTemperatures(byte[] data, int type)
        {
            System.Windows.Application.Current.Dispatcher.BeginInvoke(new Action(() =>
            {
                data = data.Skip(9).ToArray();
                CacheData.EnvTemperature = (float)((ushort)((data[8] << 8) | data[9]) / 10.0);
            }));
        }

        #region 保存Excel文件
        /// <summary>
        /// 保存校准Excel文件
        /// </summary>
        /// <param name="data"></param>
        private void SaveMasterExcelFile(ObservableCollection<wcs_autoocv_master> data)
        {
            string dirPath = $"d:/data/OCV/校准测试/{DateTime.Now:yyyy}年/{DateTime.Now:MM}月/{DateTime.Now:dd}日/";
            Directory.CreateDirectory(dirPath);
            string filePath = System.IO.Path.Combine(dirPath, $"{DateTime.Now:yyyyMMddHHmmss}.csv");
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
            string filePath = System.IO.Path.Combine(dirPath, $"{DateTime.Now:yyyyMMddHHmmss}.csv");
            using (var writer = new StreamWriter(filePath, false, Encoding.UTF8))
            {
                writer.WriteLine("序号,通道,标准值,测量值,结果,测试时间");
                foreach (var item in data)
                {
                    string csvLine = string.Join(",",
                        item.ID,
                        item.ChannelNo,
                        item.NormValue.ToString("0.00000"),
                        item.TestValue.ToString("0.00000"),
                        item.Result,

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
            string filePath = System.IO.Path.Combine(dirPath, $"{CacheData.TrayCode}_{DateTime.Now:yyyyMMddHHmmss}.csv");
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
                        "mV",
                        item.PositivePoleV.ToString("0.00000"),
                        "mV",
                        item.NegativePoleV.ToString("0.00000"),
                        "mV",
                        item.CellTemperature.ToString("0.00000"),
                        item.Result,
                        ConfigData.DeviceType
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
            string filePath = System.IO.Path.Combine(dirPath, $"{CacheData.TrayCode}_{DateTime.Now:yyyyMMddHHmmss}.csv");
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
                        "mV",
                        item.PositivePoleV.ToString("0.00000"),
                        "mV",
                        item.NegativePoleV.ToString("0.00000"),
                        "mV",
                        item.CellTemperature.ToString("0.00000"),
                        item.Result,
                        ConfigData.DeviceType
                    );
                    writer.WriteLine(csvLine);
                }
            }
        }
        private void SaveImpAndCapFile(float pv, float nv)
        {
            string dirPath = $"d:/data/OCV/容值阻抗自检数据/{DateTime.Now:yyyy}年/{DateTime.Now:MM}月/{DateTime.Now:dd}日/";
            Directory.CreateDirectory(dirPath);
            string filePath = System.IO.Path.Combine(dirPath, $"{DateTime.Now:yyyyMMddHHmmss}.csv");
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

        #region 切换板  
 
        private bool SetChannelDPJ(int channel)
        {
            try
            {
                if (!ConfigData.SwitchboardCOM.Enanble)
                {
                    return true;
                }
                if (commSwitchboard == null)
                {
                    if (ConfigData.SwitchboardCOM.Enanble)
                        if (!ConnectDevice<SerialPortComm>(ref commSwitchboard, ConfigData.SwitchboardCOM)) return false;
                    if (commSwitchboard == null)
                    {
                        ShowError("请先自检获取切换板配置");
                        return false;
                    }
                }
                if (commRMeter == null)
                {
                    if (ConfigData.ResistanceMeterConfig.Enanble)
                    {
                        ShowError("请先自检获取内阻表配置");
                        if (!ConnectDevice<TCPClientComm>(ref commRMeter, ConfigData.ResistanceMeterConfig)) return false;
                    }
                }
         
                int channels = channel;
                ClearSwitchboard();
                CommunicationBase commSwitchboardOne = commSwitchboard;
                commSwitchboardOne = commSwitchboard;
                int retrycount = 10;
                for (int i = 0; i < retrycount; i++)
                {
                    try
                    {
                        if (!commSwitchboardOne.IsConnected)
                            commSwitchboardOne.Connect();
                        byte[] channelBytes = BitConverter.GetBytes(channel);
                        if (BitConverter.IsLittleEndian)
                            Array.Reverse(channelBytes);

                        byte[] requestData = new byte[] { 0x01, 0x01, 0x03, 0x00, 0x00, (byte)channel };
                        var data = SendSwitchboard(commSwitchboardOne, requestData);

                        // 安全检查：防 null，防长度不足 8 字节
                        if (data == null || data.Results == null || data.Results.Count < 8)
                        {
                            ShowError($"[重试 {i + 1}/10] 切换板未返回有效数据包，或数据长度不足");
                            Thread.Sleep(200);
                            continue;
                        }

                        // 直接对比字节，而不是转成字符串对比
                        if ((byte)data.Results[5] == (byte)channel)
                        {
                            SetSwitchboardCount();
                            return true;
                        }
                        else
                        {
                            ShowError($"返回的通道和切换的不一致，返回:{data.Results[5]} - 目标:{channel}");
                        }
                     
                    }
                    catch (Exception ex)
                    {

                    }
                }
                ShowError($"切换板通道{channels}切换失败，切换次数{retrycount}");
                return false;

            }
            catch
            {
                return false;
            }
        }

        //private bool SetChannelDPJ(int channel)
        //{
        //    try
        //    {
        //        if (!ConfigData.SwitchboardCOM.Enanble)
        //        {
        //            return true;
        //        }
        //        if (commSwitchboard == null)
        //        {
        //            if (ConfigData.SwitchboardCOM.Enanble)
        //                if (!ConnectDevice<SerialPortComm>(ref commSwitchboard, ConfigData.SwitchboardCOM)) return false;
        //            if (commSwitchboard == null)
        //            {
        //                ShowError("请先自检获取切换板配置");
        //                return false;
        //            }
        //        }
        //        if (commRMeter == null)
        //        {
        //            if (ConfigData.ResistanceMeterConfig.Enanble)
        //            {
        //                ShowError("请先自检获取内阻表配置");
        //                if (!ConnectDevice<TCPClientComm>(ref commRMeter, ConfigData.ResistanceMeterConfig)) return false;
        //            }
        //        }
        //        if (commRMeter != null)
        //        {
        //            if (!commRMeter.IsConnected)
        //                commRMeter.Connect();
        //            commRMeter.Write($":adj:zero:mult:ch {channel}\r\n");
        //        }
        //        int channels = channel;
        //        ClearSwitchboard();
        //        CommunicationBase commSwitchboardOne = commSwitchboard;
        //        commSwitchboardOne = commSwitchboard;
        //        //else if (channel >= 81 && channel <= 160)
        //        //{
        //        //    channel = channel - 80;
        //        //    commSwitchboardOne = commSwitchboard2;
        //        //}
        //        //else if (channel >= 161 && channel <= 200)
        //        //{
        //        //    channel = channel - 160;
        //        //    commSwitchboardOne = commSwitchboard3;
        //        //}
        //        //else if (channel >= 201 && channel <= 280)
        //        //{
        //        //    channel = channel - 200;
        //        //    commSwitchboardOne = commSwitchboard4;
        //        //}
        //        //else if (channel >= 281 && channel <= 360)
        //        //{
        //        //    channel = channel - 280;
        //        //    commSwitchboardOne = commSwitchboard5;
        //        //}
        //        //else if (channel >= 361 && channel <= 400)
        //        //{
        //        //    channel = channel - 360;
        //        //    commSwitchboardOne = commSwitchboard6;
        //        //}

        //        int retrycount = 10;
        //        for (int i = 0; i < retrycount; i++)
        //        {
        //            try
        //            {
        //                if (!commSwitchboardOne.IsConnected)
        //                    commSwitchboardOne.Connect();
        //                byte[] channelBytes = BitConverter.GetBytes(channel);
        //                if (BitConverter.IsLittleEndian)
        //                    Array.Reverse(channelBytes);

        //                byte[] requestData = new byte[] { 0x01, 0x01, 0x03, 0x00, 0x00, Convert.ToByte(channel) };
        //                requestData[5] = channelBytes[3];
        //                var data = SendSwitchboard(commSwitchboardOne, requestData);
        //                if (data.Results == null)
        //                {
        //                    Thread.Sleep(200);

        //                    continue;
        //                }
        //                if (data.Results[5].ToString() == channel.ToString())
        //                {
        //                    SetSwitchboardCount();
        //                    //commSwitchboardOne?.Disconnect();
        //                    return true;
        //                }
        //                else
        //                {
        //                    ShowError($"返回的通道和切换的不一致，{data.Results[5].ToString()}-{channel}");
        //                }
        //            }
        //            catch (Exception ex)
        //            {

        //            }
        //        }
        //        ShowError($"切换板通道{channels}切换失败，切换次数{retrycount}");
        //        return false;

        //    }
        //    catch
        //    {
        //        return false;
        //    }
        //}

        public static byte[] CRC_16(byte[] data)
        {
            byte[] temdata = new byte[data.Length + 2];
            int xda, xdapoly;
            byte i, j, xdabit;
            xda = 0xFFFF;
            xdapoly = 0xA001;
            for (i = 0; i < data.Length; i++)
            {
                xda ^= data[i];
                for (j = 0; j < 8; j++)
                {
                    xdabit = (byte)(xda & 0x01);
                    xda >>= 1;
                    if (xdabit == 1)
                        xda ^= xdapoly;
                }
            }
            temdata = new byte[2] { (byte)(xda & 0xFF), (byte)(xda >> 8) };
            return temdata;
        }
        /// <summary>
        /// 切换板计数
        /// </summary>
        private void SetSwitchboardCount()
        {
            CacheData.SwitchboardCount++;
            if (CacheData.SwitchboardCount >= ConfigData.SwitchboardLife)
            {
                commPLC.Write(new WriteFormat() { Address = "805", Value = 1 });

                ShowError($"切换板使用次数[{CacheData.SwitchboardCount}]到达寿命上限[{ConfigData.SwitchboardLife}]");
                throw new Exception($"切换板使用次数[{CacheData.SwitchboardCount}]到达寿命上限[{ConfigData.SwitchboardLife}]");
            }

            WriteCache();
        }
        private void ClearSwitchboard()
        {
            byte[] requestData = new byte[] { 0x01, 0x01, 0x03, 0x00, 0x00, 0x00 };
            SendSwitchboard(commSwitchboard, requestData);
            //SendSwitchboard(commSwitchboard2, requestData);
            //SendSwitchboard(commSwitchboard3, requestData);
            //SendSwitchboard(commSwitchboard4, requestData);
            //SendSwitchboard(commSwitchboard5, requestData);
            //SendSwitchboard(commSwitchboard6, requestData);
        }




        //ResultFormat SendSwitchboard(CommunicationBase comm, byte[] hexdata)
        //{
        //    if (!comm.IsConnected)
        //    {
        //        comm.Connect();
        //    }
        //    byte[] crcBytes = CRC_16(hexdata);

        //    byte[] sendData = new byte[hexdata.Length + crcBytes.Length];
        //    Buffer.BlockCopy(hexdata, 0, sendData, 0, hexdata.Length);
        //    Buffer.BlockCopy(crcBytes, 0, sendData, hexdata.Length, crcBytes.Length);
        //    string hexString = BitConverter.ToString(sendData).Replace("-", " ");

        //    comm.Write(hexString);
        //    Thread.Sleep(40);
        //    return comm.Read(new ReadFormat());
        //}


        ResultFormat SendSwitchboard(CommunicationBase comm, byte[] hexdata)
        {
            if (!comm.IsConnected)
            {
                comm.Connect();
            }

            // 1. 直接强转，使用框架公开的 SerialPort 属性，无需反射
            var spComm = comm as SerialPortComm;
            if (spComm == null)
            {
                System.Diagnostics.Debug.WriteLine("【错误】comm 不是 SerialPortComm 类型");
                return null;
            }

            SerialPort sp = spComm.SerialPort;
            if (sp == null || !sp.IsOpen)
            {
                System.Diagnostics.Debug.WriteLine("【错误】串口未打开，请检查是否被占用");
                return null;
            }

            // 计算 CRC 拼接报文
            byte[] crcBytes = CRC_16(hexdata);
            byte[] sendData = new byte[hexdata.Length + crcBytes.Length];
            Buffer.BlockCopy(hexdata, 0, sendData, 0, hexdata.Length);
            Buffer.BlockCopy(crcBytes, 0, sendData, hexdata.Length, crcBytes.Length);

            lock (sp)
            {
                try
                {
                    sp.DiscardInBuffer();
                    sp.DiscardOutBuffer();

                    // 发送
                    sp.Write(sendData, 0, sendData.Length);

                    // 轮询等待返回（标准 Modbus 返回至少 8 字节）
                    int timeoutMs = 500;
                    int elapsed = 0;
                    while (sp.BytesToRead < 8 && elapsed < timeoutMs)
                    {
                        Thread.Sleep(10);
                        elapsed += 10;
                    }

                    int bytesToRead = sp.BytesToRead;
                    byte[] receiveBuffer = new byte[bytesToRead];
                    if (bytesToRead > 0)
                    {
                        sp.Read(receiveBuffer, 0, bytesToRead);
                    }

                    // 日志打印
                    string sendHex = BitConverter.ToString(sendData).Replace("-", " ");
                    string recvHex = receiveBuffer.Length > 0 ? BitConverter.ToString(receiveBuffer).Replace("-", " ") : "无返回";
                    System.Diagnostics.Debug.WriteLine($"【串口日志】发送: {sendHex} | 实际收到: {recvHex}");

                    // 组装返回结果
                    ResultFormat result = new ResultFormat();
                    result.IsSuccess = bytesToRead > 0;
                    result.Message = bytesToRead > 0 ? "读取成功！" : "超时未收到回复";

                    // 直接赋值结果（如果 Results 属性有 set 访问器，直接赋；如果是 private set，用反射赋值）
                    // 根据你之前的代码，Results 可能是 IList<byte> 或 byte[]
                    var prop = result.GetType().GetProperty("Results");
                    prop?.GetSetMethod(true)?.Invoke(result, new object[] { receiveBuffer });

                    return result;
                }
                catch (Exception ex)
                {
                    System.Diagnostics.Debug.WriteLine($"【串口异常】{ex.Message}");
                    return null;
                }
            }
        }
        #endregion
        /// <summary>
        /// 扫码
        /// </summary>
        public void TrayScan()
        {
            if (TrayScanStatus == 0)
            {
                if (!ConfigData.TraycodeReaderConfig.Enanble)
                {
                    //CacheData.TrayCode = "ClearCode";
                    CacheData.TrayCode = ConfigData.TrayCode;
                    if (ConfigData.EnableMSA)
                    {
                        TrayScanStatus = 10;

                    }
                    else { TrayScanStatus = 2; }
                }
                else
                {
                    if (commTrayScan.Connection(out string msg))
                    {
                        commTrayScan.Init();
                        TrayScanStatus = 1;
                        ShowMsg($"托盘扫码枪开始扫码");
                        commTrayScan.Run();
                    }
                    else
                        ShowMsg(msg);
                }
            }
            if (TrayScanStatus == 1)
            {
                if (commTrayScan.ReadEnd)
                {
                    var code = commTrayScan.Barcode;
                    if (!string.IsNullOrWhiteSpace(code) && !code.Contains("NOREAD") && !code.ToUpper().Contains("NG"))
                    {
                        ShowMsg($"获取托盘条码成功[{code}]");
                        CacheData.TrayCode = code;

                        TrayScanStatus = 2;
                    }
                    else
                    {
                        ShowError($"获取托盘条码失败[{code}]");
                        TrayScanStatus = 5;
                    }
                }
            }
            if (TrayScanStatus == 2)
            {
                if (CacheData.TrayCode == ConfigData.MasterTrayCode)
                {
                    CacheData.TrayType = 2;
                    SetPage(CacheData.TrayType);
                    for (int i = 0; i < CacheData.MasterData.Count; i++)
                    {
                        var item = CacheData.MasterData[i];
                        CacheData.MasterData[i] = (new wcs_autoocv_master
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
                    TrayScanStatus = 4;
                    CacheData.FmsProcessCode = "Tooling";
                    ShowMsg("扫码获取盘类型为校准盘");
                }
                else if (CacheData.TrayCode == ConfigData.ClearTrayCode)
                {
                    CacheData.TrayType = 3;
                    SetPage(CacheData.TrayType);
                    for (int i = 0; i < ConfigData.ChannelCount; i++)
                    {
                        CacheData.ClearData[i] = (new wcs_autoocv_clear
                        {
                            ID = CacheData.ClearData[i].ID,
                            ChannelNo = CacheData.ClearData[i].ChannelNo,
                            MeanValue = 0,
                            Result = "",
                            TestValue = 0,
                            TestTime = CacheData.ClearData[i].TestTime,
                            NormValue = CacheData.ClearData[i].NormValue,

                        });
                    }
                    TrayScanStatus = 4;
                    CacheData.FmsProcessCode = "Tooling";
                    ShowMsg("扫码获取盘类型为清零盘");
                }
                else
                {
                    if (DateTime.Now.TimeOfDay >= new TimeSpan(10, 0, 0) && DateTime.Now.TimeOfDay >= new TimeSpan(22, 0, 0))
                    {
                        if (CacheData.NeedMaster)
                        {
                            ShowError("需要校准，请校准后再进行测试");
                            return;
                        }
                    }
                    if (DateTime.Now.TimeOfDay >= new TimeSpan(22, 0, 0))
                    {
                        if (CacheData.NeedMaster)
                        {
                            ShowError("需要校准，请校准后再进行测试");
                            return;
                        }
                    }
                    CacheData.TrayType = 1;
                    SetPage(CacheData.TrayType);
                    OneTest = true;
                    TrayScanStatus = 3;
                    TestChannel = -1;
                    MasterTestChannel = -1;
                    ClearTestChannel = -1;
                    sigelChannelNGCountR = 0; sigelChannelNGCountV = 0; sigelChannelNGCountPV = 0; sigelChannelNGCountNV = 0;
                    for (int i = 0; i < ConfigData.ChannelCount; i++)
                    {
                        CacheData.OCVData[i] = (new wcs_autoocv_test
                        {
                            ID = CacheData.OCVData[i].ID,
                            TrayCode = CacheData.TrayCode,
                            ChannelNo = CacheData.OCVData[i].ChannelNo,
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
            if (TrayScanStatus == 3)
            {
                if (ConfigData.EnableFMS)
                {

                    var result = GlobalPara.FMSApi.GetCellListByTrayId(CacheData.TrayCode);
                    if (result.code == 200)
                    {
                        //status
                        var cells = JsonConvert.DeserializeObject<fmsGetCellListByTrayIdData>(result.data?.ToString());
                        if (cells != null)
                        {
                            ////cells.batteryStatus.status = "OCV2";
                            List<DependencyListdto> dependencies = new List<DependencyListdto>();
                            if (cells.batteryStatus.Any(s => s.status == ConfigData.OCV2))
                            {
                                var r = GlobalPara.FMSApi.GetBindingDependencyList(new trayCodeDto { trayCode = CacheData.TrayCode });
                                if (r.code == 200)
                                {
                                    dependencies = r.data;
                                }
                                else
                                {
                                    ShowError($"获取托盘OCV1信息FMS接口失败");
                                    TrayScanStatus = 6;
                                }
                            }
                            if (TrayScanStatus == 3)
                            {
                                for (int i = 0; i < cells.batteryStatus.Count; i++)
                                {
                                    var dep = dependencies?.FirstOrDefault(s => s.batteryCode == cells.batteryStatus[i].batteryCode);
                                    var ocvtime = dep?.dependency?.FirstOrDefault(s => s.paramCode == "OCV1Time")?.paramValue;
                                    CacheData.OCVData[i] = (new wcs_autoocv_test
                                    {
                                        ID = cells.batteryStatus[i].position,
                                        TrayCode = cells.TrayStatus.trayCode,
                                        ChannelNo = cells.batteryStatus[i].position,
                                        BatteryCode = cells.batteryStatus[i].batteryCode,
                                        Result = "0",
                                        Operation = cells.TrayStatus.operationCode,
                                        Ocv1Value = Convert.ToSingle(dep?.dependency?.FirstOrDefault(s => s.paramCode == "OCV1Value")?.paramValue ?? "0"),
                                        OcvTime = string.IsNullOrEmpty(ocvtime) ? (DateTime?)null : Convert.ToDateTime(ocvtime),
                                    });
                                }
                                CacheData.OCVData = GlobalPara.BaseDA.AddOCVBattCodes(CacheData.OCVData);
                                TrayScanStatus = 10;
                                ShowMsg($"托盘[{CacheData.TrayCode}]调度获取电芯列表成功");

                            }
                        }
                    }
                    else
                    {
                        ShowError($"获取托盘信息FMS接口失败");
                        TrayScanStatus = 6;
                    }

                }
                else
                {
                    for (int i = 0; i < CacheData.OCVData.Count; i++)
                    {
                        CacheData.OCVData[i] = (new wcs_autoocv_test
                        {
                            ID = i + 1,
                            TrayCode = CacheData.TrayCode,
                            ChannelNo = i + 1,
                            BatteryCode = "TestCode" + DateTime.Now.ToString("yyyyMMddHHmm") + (i + 1).ToString("00"),
                            Result = "0"
                        });
                    }
                    var data = ConfigData.OCVConfigs.First();
                    CacheData.cellFloat = new CellFloat
                    {
                        VMinMax = data.VMinMaxOCV,
                        IMinMax = data.IMinMaxOCV,
                        EnvCellTMinMax = data.EnvCellTMinMaxOCV,
                        CellTMinMax = data.CellTMinMaxOCV
                    };
                    CacheData.OCVData = GlobalPara.BaseDA.AddOCVBattCodes(CacheData.OCVData);
                    TrayScanStatus = 10;
                }
            }
            if (TrayScanStatus == 4)
            {
                switch (CacheData.TrayType)
                {
                    case 2:
                        if (commPLC.Write(new WriteFormat() { Address = "801", Value = 4 }).IsSuccess)
                            ShowMsg($"校准盘写入盘类型至PLC成功");
                        else
                            ShowError($"校准盘写入盘类型至PLC失败");
                        break;
                    case 3:
                        if (commPLC.Write(new WriteFormat() { Address = "801", Value = 3 }).IsSuccess)
                            ShowMsg($"清零盘写入盘类型至PLC成功");
                        else
                            ShowError($"清零盘写入盘类型至PLC失败");
                        break;
                }
            }
            if (TrayScanStatus == 5)
            {
                if (commPLC.Write(new WriteFormat() { Address = "801", Value = 2 }).IsSuccess)
                    ShowMsg($"托盘扫码失败，写入PLC成功");
                else
                    ShowError($"托盘扫码失败，写入PLC失败");

            }
            if (TrayScanStatus == 6)
            {
                if (commPLC.Write(new WriteFormat() { Address = "801", Value = 2 }).IsSuccess)
                    ShowMsg($"托盘扫码成功，MES校验失败，停机报警写入PLC成功");
                else
                    ShowError($"托盘扫码成功，MES校验失败，停机报警写入PLC失败");
            }
            if (TrayScanStatus == 10)
            {
                if (commPLC.Write(new WriteFormat() { Address = "801", Value = 1 }).IsSuccess)
                    ShowMsg($"托盘扫码成功，写入PLC成功");
                else
                    ShowError($"托盘扫码成功，写入PLC失败");
            }
        }

        public void Test()
        {
            if (!PlcAuto || PlcInAlarm)
            {
                ShowError("PLC非自动或设备报警，测试中止");
                return;
            }
            if (ConfigData.EnableMSA)
            {
                ShowMsg($"进入MSA测试模式，测试次数[{ConfigData.MSACount}]");
                TestMode = "MSA测试";
                MSALocalTest();
            }
            else
            {
                if (StartTestStep == 0)
                {
                    if (CacheData.PLCNeedleCount >= ConfigData.NeedleCountLife)
                    {
                        commPLC.Write(new WriteFormat() { Address = "808", Value = 1 });
                        ShowError($"探针使用次数达到上限，设定值[{ConfigData.NeedleCountLife}]");
                        return;
                    }
                    if (CacheData.TrayType == 1)
                    {
                        StartTestStep = 1;
                    }
                    else if (CacheData.TrayType == 2)
                    {
                        StartTestStep = 2;
                    }
                    else
                    {
                        StartTestStep = 3;
                    }
                }
                var token = CTS.Token;
                if (StartTestStep == 1)
                {

                    ShowMsg("开始测试");
                    //ReadCellTemperature(); 
                    for (int i = 0; i < ConfigData.ChannelCount; i++)
                    {
                        if (!PlcAuto || PlcInAlarm)
                        {
                            ShowError("PLC非自动或设备报警");
                            return;
                        }
                        if (token.IsCancellationRequested)
                        {
                            break;
                        }
                        if (TestChannel >= 0 && TestChannel < ConfigData.ChannelCount)
                        {
                            i = TestChannel;
                            TestChannel = -1;
                        }

                        else if (TestChannel == ConfigData.ChannelCount)
                        {
                            TestChannel = -1;
                            continue;
                        }
                        int channel = i + 1;
                        var test = new wcs_autoocv_test()
                        {
                            ChannelNo = channel,
                            BatteryCode = CacheData.OCVData[i].BatteryCode,
                            ID = CacheData.OCVData[i].ID,
                            CellTemperature = CacheData.OCVData[i].CellTemperature,
                            TrayCode = CacheData.TrayCode,
                            Operation = FmsDeviceType,
                        };
                        //通道为空，直接跳过
                        if (string.IsNullOrWhiteSpace(test.BatteryCode))
                        {
                            continue;
                        }
                        if (SetChannelDPJ(channel))
                        {
                            //没有环境温度 电池温度就是环境温度
                            test.CellTemperature = CacheData.EnvTemperature;
                            ShowMsg($"电芯[{test.BatteryCode}]，开始测试！");
                            var value = ReadVI(channel);
                            //if (ConfigData.ResistanceMeterConfig.Enanble)
                            {
                                float r = value[0];
                                if (ConfigData.EnableOffset && r > 0)
                                {
                                    var off = ConfigData.Offsets.FirstOrDefault(s => s.ChannelNo == i + 1)?.Offset ?? (float)0;
                                    ShowMsg($"启用手动补偿值[{r + off}]=[{r}]+[{off}]");
                                    r += off;
                                }
                                test.Resistance = r;
                                if (r == 0)
                                {
                                    ShowMsg($"检测到通道{channel}测试内阻为0，重新测试");
                                    var value2 = ReadVI(channel);
                                    test.Resistance = value2[0];
                                }
                                if (!CacheData.cellFloat.IMinMax.IsInRange(r))
                                {
                                    test.Result = "内阻NG,";
                                    ShowMsg($"内阻NG[{r}]");
                                }
                                else
                                {
                                    test.Result = "OK";
                                    ShowMsg($"内阻[{r}]");
                                }

                                float v = value[1];
                                test.Voltage = v;
                                if (v == 0)
                                {
                                    ShowMsg($"检测到通道{channel}测试电压为0，重新测试");
                                    var value2 = ReadVI(channel);
                                    test.Voltage = value2[1];

                                }
                                if (v < 0)
                                {
                                    ShowError($"通道[{channel}]电池放反报警，请人工处理");
                                    throw new Exception($"通道[{channel}]电池放反报警，请人工处理");
                                }
                                if (keya > v)
                                {
                                    ShowError($"通道[{channel}]壳压大于电压,请人工处理!");
                                    throw new Exception($"通道[{channel}]壳压大于电压,请人工处理!");
                                }
                                if (!CacheData.cellFloat.VMinMax.IsInRange(v))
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
                            //if (ConfigData.CellTemperatureConfig.Enanble)
                            {
                                if (test.CellTemperature == 0)
                                {
                                    test.CellTemperature = CacheData.EnvTemperature;

                                }
                                if (!CacheData.cellFloat.CellTMinMax.IsInRange(test.CellTemperature))
                                {
                                    test.Result = test.Result == "OK" ? "环境温度NG," : test.Result += "环境温度NG,";
                                    ShowMsg($"环境温度NG[{test.CellTemperature}]");
                                }
                                else
                                {
                                    test.Result = test.Result == "OK" ? "OK" : test.Result;
                                    ShowMsg($"环境温度[{test.CellTemperature}]");
                                }
                            }
                            if (test.Result == "OK")
                            {
                                NGCellReTest = 0;
                                TestChannel = -1;
                                ShowMsg($"通道[{channel}]测试OK");
                            }
                            else
                            {
                                //单通道NG重测三次
                                if (NGCellReTest < ConfigData.CellNGRepCount)
                                {
                                    i--;
                                    NGCellReTest++;
                                    TestChannel = i + 1;
                                    ShowMsg($"通道[{channel}]测试NG，重测[{NGCellReTest}]次");
                                    test.TestTime = DateTime.Now;
                                    System.Windows.Application.Current.Dispatcher.BeginInvoke(new Action(() =>
                                    {
                                        CacheData.OCVData[test.ID - 1] = (test);
                                    }));
                                    return;
                                }
                                else
                                {
                                    NGCellCount++;
                                    NGCellReTest = 0;
                                    CacheData.ChannelNGCount[channel - 1]++;
                                    TestChannel = i + 1;
                                    test.TestTime = DateTime.Now;
                                    System.Windows.Application.Current.Dispatcher.BeginInvoke(new Action(() =>
                                    {
                                        CacheData.OCVData[test.ID - 1] = (test);
                                    }));
                                    if (test.Result.Contains("电压"))
                                    {
                                        sigelChannelNGCountV++;
                                    }
                                    else if (test.Result.Contains("内阻"))
                                    {
                                        sigelChannelNGCountR++;
                                    }
                                    else if (test.Result.Contains("正极壳压"))
                                    {
                                        sigelChannelNGCountPV++;
                                    }
                                    else if (test.Result.Contains("负极壳压"))
                                    {
                                        sigelChannelNGCountNV++;
                                    }
                                    ShowError($"通道[{channel}]重测[{ConfigData.CellNGRepCount}]次后NG，请人工处理");
                                    if (channel == CacheData.OCVData.Count)
                                    {

                                    }
                                    else
                                    {
                                        return;
                                    }
                                }

                            }
                            test.TestTime = DateTime.Now;
                            test.EnvTemperature = CacheData.EnvTemperature;
                            GlobalPara.BaseDA.UpdateBatt(test);
                            GlobalPara.BaseDA.InserProductionLog(new wcs_device_production_log
                            {
                                Count = 1,
                                DeviceID = ConfigData.DeviceId,
                                OperationTime = DateTime.Now,
                                OperationType = FmsDeviceType,
                                Result = test.Result == "OK" ? 1 : 0
                            });
                            System.Windows.Application.Current.Dispatcher.BeginInvoke(new Action(() =>
                            {
                                CacheData.OCVData[test.ID - 1] = (test);
                            }));
                        }
                        else
                        {
                            ShowError($"通道切换失败[{channel}]");
                            throw new Exception($"通道切换失败[{channel}]");
                        }
                    }
                    if (token.IsCancellationRequested)
                    {
                        StartTestStep = 0;
                    }
                    else
                    {
                        if (NGCellCount >= ConfigData.CellNGMax && OneTest)
                        {
                            ShowMsg($"电池NG数达到最大值[{NGCellCount}]，整盘重测");
                            TrayReTest = true;
                            StartTestStep = 100;
                        }
                        else
                        {
                            if (ConfigData.EnableMes)
                                StartTestStep = 99;
                            else
                                StartTestStep = 100;
                        }
                        SaveTestExcelFile(CacheData.OCVData);
                        GlobalPara.BaseDA.AddOCVTestH(CacheData.OCVData);
                        NGCellCount = 0;
                    }
                }
                if (StartTestStep == 2)
                {
                    int MasterNGCount = 0;
                    int MasterOKCount = 0;
                    int NGMasterReTest = 0;
                    ShowMsg($"校准模式下开始计算补偿值");
                    CacheData.MasterData = GlobalPara.BaseDA.GetOcvMaster(ConfigData.ChannelCount);
                    for (int i = 0; i < ConfigData.ChannelCount; i++)
                    {
                        if (!PlcAuto || PlcInAlarm)
                        {
                            MasterTestChannel = i; // 【新增】记录当前中断的通道
                            ShowError("PLC非自动或设备报警");
                            return;
                        }

                        if (token.IsCancellationRequested)
                        {
                            MasterTestChannel = i; // 【新增】记录当前中断的通道
                            break;
                        }

                        // 【新增】断点续传判断：如果之前有记录，则直接跳到中断的通道
                        if (MasterTestChannel >= 0 && MasterTestChannel < ConfigData.ChannelCount)
                        {
                            i = MasterTestChannel;
                            MasterTestChannel = -1;
                        }
                        else if (MasterTestChannel == ConfigData.ChannelCount)
                        {
                            MasterTestChannel = -1;
                            continue;
                        }

                        int channel = i + 1;
                        if (SetChannelDPJ(channel))
                        {
                            float testValue = ReadVI(channel)[0];
                            float normValue = CacheData.MasterData[i].NormValue;
                            float allowErrorSet = ConfigData.HandErrorSet;
                            float offSet = (float)Math.Round(normValue - testValue, 5);
                            float errorSet = (float)Math.Round(normValue - testValue - CacheData.MasterData[i].OffSet, 5);
                            ShowMsg($"通道[{channel}]，测量值[{testValue}]");

                            var m = (new wcs_autoocv_master
                            {
                                ID = CacheData.MasterData[channel - 1].ID,
                                ChannelNo = CacheData.MasterData[channel - 1].ChannelNo,
                                Result = errorSet > allowErrorSet ? "NG" : "OK",
                                TestValue = testValue,
                                TestTime = DateTime.Now,
                                NormValue = CacheData.MasterData[channel - 1].NormValue,
                                AllowErrorSet = allowErrorSet,
                                OffSet = CacheData.MasterData[channel - 1].OffSet,
                                ErrorSet = errorSet
                            });

                            System.Windows.Application.Current.Dispatcher.BeginInvoke(new Action(() =>
                            {
                                CacheData.MasterData[channel - 1] = m;
                            }));

                            if (errorSet > allowErrorSet)
                            {
                                if (NGMasterReTest < ConfigData.MasterNGCount)
                                {
                                    i--;
                                    NGMasterReTest++;
                                    MasterTestChannel = i + 1; // 【新增】记录当前重测通道
                                    ShowError($"通道[{channel}]补偿值[{offSet}]超过设置范围[{allowErrorSet}]，重复测试[{NGMasterReTest}]");
                                }
                                else
                                {
                                    NGMasterReTest = 0;
                                    MasterNGCount++;
                                    ShowError($"通道[{channel}]补偿值[{offSet}]超过设置范围[{allowErrorSet}]，重复测试[{NGMasterReTest}]");
                                }
                            }
                        }
                        else { ShowError($"通道切换失败[{channel}]"); }
                    }
                    if (CacheData.MasterData.Where(x => x.Result == "NG").Count() > 0)
                    {
                        commPLC.Write(new WriteFormat { Address = "802", Value = 2 });
                        ShowError("设备校准失败，请人工检修");
                        SaveMasterExcelFile(CacheData.MasterData);
                    }
                    else
                    {
                        GlobalPara.BaseDA.AddOCVMasterH(CacheData.MasterData);
                        ShowMsg("设备校准成功，允许测试");
                        GlobalPara.BaseDA.UpdateMasterData(CacheData.MasterData);
                        CacheData.NeedMaster = false;
                        CacheData.LastMasterTime = DateTime.Now;
                        OneTest = true;
                        commPLC.Write(new WriteFormat { Address = "802", Value = 1 });
                        SaveMasterExcelFile(CacheData.MasterData);
                    }
                }
                if (StartTestStep == 3)
                {
                    // 注意：原来的 StartTestStep = 200; 挪到了 for 循环之后，否则中断后无法续传
                    int ClearNGCount = 0;
                    ShowMsg("设备开始计算清零值");
                    if (!commRMeter.IsConnected)
                        commRMeter.Connect();

                    commRMeter.Write($":adj:type zero\r\n");
                    commRMeter.Write($":adj:zero:mode mult\r\n");
                    commRMeter.Write($":adj:zero:mult:list 1,144\r\n");
                    commRMeter.Write($":adjust:zero:multiple:reflect\r\n");

                    for (int i = 0; i < ConfigData.ChannelCount; i++)
                    {
                        if (!PlcAuto || PlcInAlarm)
                        {
                            ClearTestChannel = i; // 【新增】记录当前中断的通道
                            ShowError("PLC非自动或设备报警");
                            return;
                        }
                        if (token.IsCancellationRequested)
                        {
                            ClearTestChannel = i; // 【新增】记录当前中断的通道
                            break;
                        }

                        // 【新增】断点续传判断：如果之前有记录，则直接跳到中断的通道
                        if (ClearTestChannel >= 0 && ClearTestChannel < ConfigData.ChannelCount)
                        {
                            i = ClearTestChannel;
                            ClearTestChannel = -1;
                        }
                        else if (ClearTestChannel == ConfigData.ChannelCount)
                        {
                            ClearTestChannel = -1;
                            continue;
                        }

                        int channel = i + 1;
                        var testClear = new wcs_autoocv_clear() { ChannelNo = channel, ID = channel };
                        if (SetChannelDPJ(channel))
                        {
                            float testValue = ReadVI(channel)[0];
                            testClear.NormValue = ConfigData.ClearNormValue;

                            float offSet = Math.Abs((float)Math.Round(testClear.NormValue - testValue, 5));

                            if (offSet > ConfigData.ClearOffsetValue || testValue == -1E+12)
                            {
                                ShowError($"通道[{channel}]测试值[{testValue}]不在标准值[{testClear.NormValue}]的[{ConfigData.ClearOffsetValue}]正负范围内");
                                testClear.TestValue = testValue;
                                testClear.Result = "NG";
                                ClearNGCount++;
                            }
                            else
                            {
                                ShowMsg($"通道[{channel}]测试值[{testValue}]");
                                testClear.Result = "OK";
                                testClear.TestValue = testValue;
                                ShowMsg($"通道[{channel}开始清零]");
                                if (!commRMeter.IsConnected)
                                    commRMeter.Connect();
                                commRMeter.Write($":adj:zero:mult? {channel}\r\n");
                                Thread.Sleep(700);
                                var result = (commRMeter.Read() ?? "").Split(',');
                                if (result[0].Contains("PASS"))
                                {
                                    ShowMsg($"通道[{channel}]清零成功");
                                }
                                else
                                {
                                    ShowError($"通道[{channel}]清零失败");
                                }
                            }
                            testClear.TestTime = DateTime.Now;

                            System.Windows.Application.Current.Dispatcher.BeginInvoke(new Action(() =>
                            {
                                CacheData.ClearData[testClear.ID - 1] = (testClear);
                            }));
                        }
                        else { ShowError($"通道切换失败[{channel}]"); }
                    }


                    if (ClearNGCount > 0)
                    {
                        if (commPLC.Write(new WriteFormat() { Address = "802", Value = 2 }).IsSuccess)
                        {
                            ShowError($"设备清零失败发送PLC成功，请人工检修");
                            SaveClearExcelFile(CacheData.ClearData);
                        }
                        else
                        {
                            ShowError($"设备清零失败发送PLC失败，请检查");
                        }
                    }
                    else
                    {
                        if (commPLC.Write(new WriteFormat() { Address = "802", Value = 1 }).IsSuccess)
                            ShowMsg("清零测试完成！写入PLC成功");
                        else
                            ShowMsg("清零测试完成！写入PLC失败");
                        NeedClear = false;
                        GlobalPara.BaseDA.UpdateClearData(CacheData.ClearData);
                        SaveClearExcelFile(CacheData.ClearData);
                        GlobalPara.BaseDA.AddOCVClearH(CacheData.ClearData);
                    }
                }
                //if (StartTestStep == 2)
                //{
                //    StartTestStep = 300;
                //    int MasterNGCount = 0;
                //    int MasterOKCount = 0;
                //    int NGMasterReTest = 0;
                //    ShowMsg($"校准模式下开始计算补偿值");
                //    CacheData.MasterData = GlobalPara.BaseDA.GetOcvMaster(ConfigData.ChannelCount);
                //    for (int i = 0; i < ConfigData.ChannelCount; i++)
                //    {
                //        if (!PlcAuto || PlcInAlarm)
                //        {
                //            ShowError("PLC非自动或设备报警");
                //            return;
                //        }
                //        if (token.IsCancellationRequested)
                //        {
                //            break;
                //        }
                //        int channel = i + 1;
                //        if (SetChannelDPJ(channel))
                //        {
                //            float testValue = ReadVI(channel)[0];
                //            float normValue = CacheData.MasterData[i].NormValue;
                //            float allowErrorSet = ConfigData.HandErrorSet;//CacheData.MasterData[i].AllowErrorSet;
                //            float offSet = (float)Math.Round(normValue - testValue, 5);
                //            float errorSet = (float)Math.Round(normValue - testValue - CacheData.MasterData[i].OffSet, 5);
                //            ShowMsg($"通道[{channel}]，测量值[{testValue}]");

                //            var m = (new wcs_autoocv_master
                //            {
                //                ID = CacheData.MasterData[channel - 1].ID,
                //                ChannelNo = CacheData.MasterData[channel - 1].ChannelNo,
                //                Result = errorSet > allowErrorSet ? "NG" : "OK",
                //                TestValue = testValue,

                //                TestTime = DateTime.Now,
                //                NormValue = CacheData.MasterData[channel - 1].NormValue,
                //                AllowErrorSet = allowErrorSet,
                //                OffSet = CacheData.MasterData[channel - 1].OffSet,
                //                ErrorSet = errorSet
                //            });

                //            System.Windows.Application.Current.Dispatcher.BeginInvoke(new Action(() =>
                //            {
                //                CacheData.MasterData[channel - 1] = m;
                //            }));
                //            if (errorSet > allowErrorSet)
                //            {
                //                if (NGMasterReTest < ConfigData.MasterNGCount)
                //                {
                //                    i--;
                //                    NGMasterReTest++;
                //                    ShowError($"通道[{channel}]补偿值[{offSet}]超过设置范围[{allowErrorSet}]，重复测试[{NGMasterReTest}]");
                //                }
                //                else
                //                {
                //                    NGMasterReTest = 0;
                //                    MasterNGCount++;
                //                    ShowError($"通道[{channel}]补偿值[{offSet}]超过设置范围[{allowErrorSet}]，重复测试[{NGMasterReTest}]");
                //                }
                //            }
                //        }
                //        else { ShowError($"通道切换失败[{channel}]"); }
                //    }
                //    if (CacheData.MasterData.Where(x => x.Result == "NG").Count() > 0)
                //    {
                //        commPLC.Write(new WriteFormat { Address = "802", Value = 2 });
                //        ShowError("设备校准失败，请人工检修");
                //        SaveMasterExcelFile(CacheData.MasterData);
                //    }
                //    else
                //    {

                //        GlobalPara.BaseDA.AddOCVMasterH(CacheData.MasterData);
                //        ShowMsg("设备校准成功，允许测试");
                //        GlobalPara.BaseDA.UpdateMasterData(CacheData.MasterData);
                //        CacheData.NeedMaster = false;
                //        CacheData.LastMasterTime = DateTime.Now;
                //        OneTest = true;
                //        commPLC.Write(new WriteFormat { Address = "802", Value = 1 });
                //        SaveMasterExcelFile(CacheData.MasterData);
                //    }
                //}
                //if (StartTestStep == 3)
                //{
                //    StartTestStep = 200;
                //    int ClearNGCount = 0;
                //    ShowMsg("设备开始计算清零值");
                //    if (!commRMeter.IsConnected)
                //        commRMeter.Connect();

                //    commRMeter.Write($":adj:type zero\r\n");
                //    commRMeter.Write($":adj:zero:mode mult\r\n");
                //    commRMeter.Write($":adj:zero:mult:list 1,144\r\n");
                //    commRMeter.Write($":adjust:zero:multiple:reflect\r\n");

                //    for (int i = 0; i < ConfigData.ChannelCount; i++)
                //    {
                //        if (!PlcAuto || PlcInAlarm)
                //        {
                //            ShowError("PLC非自动或设备报警");
                //            return;
                //        }
                //        if (token.IsCancellationRequested)
                //        {
                //            break;
                //        }
                //        int channel = i + 1;
                //        var testClear = new wcs_autoocv_clear() { ChannelNo = channel, ID = channel };
                //        if (SetChannelDPJ(channel))
                //        {


                //            float testValue = ReadVI(channel)[0];
                //            testClear.NormValue = ConfigData.ClearNormValue;

                //            float offSet = Math.Abs((float)Math.Round(testClear.NormValue - testValue, 5));

                //            if (offSet > ConfigData.ClearOffsetValue || testValue == -1E+12)
                //            {
                //                ShowError($"通道[{channel}]测试值[{testValue}]不在标准值[{testClear.NormValue}]的[{ConfigData.ClearOffsetValue}]正负范围内");
                //                testClear.TestValue = testValue;
                //                testClear.Result = "NG";
                //                ClearNGCount++;
                //            }
                //            else
                //            {
                //                ShowMsg($"通道[{channel}]测试值[{testValue}]");
                //                testClear.Result = "OK";
                //                testClear.TestValue = testValue;
                //                ShowMsg($"通道[{channel}开始清零]");
                //                if (!commRMeter.IsConnected)
                //                    commRMeter.Connect();
                //                commRMeter.Write($":adj:zero:mult? {channel}\r\n");
                //                Thread.Sleep(700);
                //                var result = (commRMeter.Read() ?? "").Split(',');
                //                if (result[0].Contains("PASS"))
                //                {
                //                    ShowMsg($"通道[{channel}]清零成功");
                //                }
                //                else
                //                {
                //                    ShowError($"通道[{channel}]清零失败");
                //                }
                //            }
                //            testClear.TestTime = DateTime.Now;

                //            System.Windows.Application.Current.Dispatcher.BeginInvoke(new Action(() =>
                //            {
                //                CacheData.ClearData[testClear.ID - 1] = (testClear);
                //            }));
                //        }
                //        else { ShowError($"通道切换失败[{channel}]"); }
                //    }

                //    if (ClearNGCount > 0)
                //    {
                //        if (commPLC.Write(new WriteFormat() { Address = "802", Value = 2 }).IsSuccess)
                //        {
                //            ShowError($"设备清零失败发送PLC成功，请人工检修");
                //            SaveClearExcelFile(CacheData.ClearData);
                //        }
                //        else
                //        {
                //            ShowError($"设备清零失败发送PLC失败，请检查");
                //        }
                //        //StartTestStep = 100;
                //    }
                //    else
                //    {
                //        if (commPLC.Write(new WriteFormat() { Address = "802", Value = 1 }).IsSuccess)
                //            ShowMsg("清零测试完成！写入PLC成功");
                //        else
                //            ShowMsg("清零测试完成！写入PLC失败");
                //        NeedClear = false;
                //        GlobalPara.BaseDA.UpdateClearData(CacheData.ClearData);
                //        SaveClearExcelFile(CacheData.ClearData);
                //        GlobalPara.BaseDA.AddOCVClearH(CacheData.ClearData);
                //        //StartTestStep = 100;
                //    }
                //}

                if (StartTestStep == 99)
                {

                    if (UploadTestData())
                    {
                        StartTestStep = 100;
                        ShowMsg($"测试结束，上传MES成功");
                        if (ConfigData.EnableFMS)
                        {
                            //var result = GlobalPara.FMSApi.catlProcessFinishedByDevice(new ZD_catIProcessFinishedByDevice
                            //{
                            //    systemCode = Config.DeviceType,
                            //    houseCode = Config.LineCode,
                            //    processCode = Config.DeviceType,
                            //    locationCode = Config.DeviceType,
                            //    resource = Config.Resource,
                            //    resourceTier = 1,
                            //    containerCode = trayCode
                            //});
                            //if (result.statusCode == 0)
                            //{
                            //    ShowMsg($"测试完成上传调度成功");
                            //}
                            //else
                            //{
                            //    StartTestStep = 102;
                            //    ShowMsg($"测试完成上传调度失败:" + result.stautsMessage);
                            //}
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
                        if (commPLC.Write(new WriteFormat() { Address = "802", Value = 3 }).IsSuccess)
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
                        if (commPLC.Write(new WriteFormat() { Address = "802", Value = 1 }).IsSuccess)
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
                    if (commPLC.Write(new WriteFormat() { Address = "802", Value = 1 }).IsSuccess)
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
                    if (commPLC.Write(new WriteFormat() { Address = "802", Value = 1 }).IsSuccess)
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

        /// <summary>
        /// MSA测试
        /// </summary>
        private void MSALocalTest()
        {
            for (int i = 0; i < ConfigData.MSACount; i++)
            {
                if (!PlcAuto || PlcInAlarm)
                {
                    ShowError("PLC非自动或设备报警，测试中止");
                    return;
                }
                ShowMsg($"开始第{i + 1}次MSA测试");
                for (int j = 0; j < ConfigData.ChannelCount; j++)
                {
                    int channel = j + 1;
                    var test = new wcs_autoocv_test() { ChannelNo = channel, BatteryCode = CacheData.OCVData[j].BatteryCode, ID = CacheData.OCVData[j].ID, CellTemperature = CacheData.OCVData[j].CellTemperature, TrayCode = CacheData.TrayCode };
                    if (SetChannelDPJ(channel))
                    {
                        var value = ReadVI(channel);
                        if (ConfigData.ResistanceMeterConfig.Enanble)
                        {
                            float r = value[2];
                            if (ConfigData.EnableOffset && r > 0)
                            {
                                var off = ConfigData.Offsets.FirstOrDefault(s => s.ChannelNo == j + 1)?.Offset ?? (float)0;
                                ShowMsg($"启用校准补偿值[{r + off}]=[{r}]+[{off}]");
                                r += off;
                            }
                            test.Resistance = r;
                            if (!CacheData.cellFloat.IMinMax.IsInRange(r))
                            {
                                test.Result = "内阻NG,";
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
                            if (!CacheData.cellFloat.VMinMax.IsInRange(v))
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
                        if (ConfigData.CellTemperatureConfig.Enanble)
                        {
                            if (!CacheData.cellFloat.CellTMinMax.IsInRange(test.CellTemperature))
                            {
                                test.Result += "环境温度NG,";
                                ShowError($"环境温度NG[{test.CellTemperature}]");
                            }
                            else
                            {
                                test.Result = "OK";
                                ShowMsg($"环境温度[{test.CellTemperature}]");
                            }
                        }
                        test.EnvTemperature = CacheData.EnvTemperature;
                        test.TestTime = DateTime.Now;
                        if (test.Result == "OK")
                            ShowMsg($"通道[{j + 1}]测试OK");
                        else
                            ShowError($"通道[{j + 1}]测试NG");
                        CacheData.OCVData[test.ID - 1] = (test);
                    }
                    else { ShowError($"通道[{channel}]切换失败"); }
                }
                GlobalPara.BaseDA.AddOCVMSATestH(CacheData.OCVData);
                SaveMSAExcelFile(CacheData.OCVData);
                CacheData.OCVData = GlobalPara.BaseDA.ClearOcvTest(ConfigData.ChannelCount);

            }
            ConfigData.EnableMSA = false;

        }

        float[] ReadVI(int channel)
        {
            try
            {
                if (!ConfigData.ResistanceMeterConfig.Enanble)
                {
                    var rand = new Random();
                    return new float[]
                    {
                        (float)Math.Round(rand.NextDouble()*1000, 5),
                        (float)Math.Round(rand.NextDouble()*1000, 5)
                    };
                  

                }
                if (!commRMeter.IsConnectIp)
                {
                    commPLC.Write(new WriteFormat() { Address = "V7008.0", Value = 1 });
                    ShowError($"内阻表连接失败，报警停机，请检查仪表网络");
                    throw new Exception("内阻表连接失败，报警停机，请检查仪表网络");
                }
                if (commRMeter != null)
                {
                    if (!commRMeter.IsConnected)
                        commRMeter.Connect();
                    commRMeter.Write($":adj:zero:mult:ch {channel}\r\n");//切换通道
                }
                float valueR = 0f; float valueV = 0f;

                for (int i = 0; i < 3; i++)
                {
                    //commRMeter.Write(":FETCH?");
                    commRMeter.Write(":Read?\r\n");
                    if (channel == 1)
                        Thread.Sleep(500);
                    else
                        Thread.Sleep(300);

                    var responseR = commRMeter.Read() ?? "";
                    var result = responseR.Split(',');
                    if (result.Length >= 2)
                    {
                        float.TryParse(result[0], out valueR);
                        float.TryParse(result[1], out valueV);
                        //ShowMsg("读取结果：" + responseR);

                    }
                    else
                    {
                        ShowError($"读取内阻表数据失败，解析内阻表数据长度为{result.Length}");
                        valueR = 0f; valueV = 0f;
                    }

                    if (valueR != 0f && valueV != 0f && valueR < 999 && valueV < 999)
                    {
                        break;
                    }

                }

                return new float[]
                {
                    valueR>9999 ? 0 : (float)Math.Round(valueR*1000, 4),
                    valueV>9999 ? 0 : (float)Math.Round(valueV, 4)
                };

            }
            catch (Exception ex)
            {
                ShowError($"读取通道_{channel}电池数据异常,信息：{ex.Message}");
                return new float[] { 0f, 0f };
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
                string[] cellcodes = new string[ConfigData.ChannelCount];
                float[] Vlist = CacheData.OCVData.Select(x => x.Voltage).ToArray();
                float[] Rlist = CacheData.OCVData.Select(x => x.Resistance).ToArray();
                float[] Tlist = CacheData.OCVData.Select(x => x.CellTemperature).ToArray();
                float[] NVlist = CacheData.OCVData.Select(x => x.NegativePoleV).ToArray();
                string[] battCode = CacheData.OCVData.Select(x => x.BatteryCode).ToArray();
                int[] results = CacheData.OCVData.Select(x => x.Result == "OK" ? 0 : 1).ToArray();

                var countR = CacheData.OCVData.Where(x => !string.IsNullOrEmpty(x.BatteryCode) && x.Result == "0").Count();
                if (countR > 0)
                {
                    ShowError($"托盘[{CacheData.TrayCode}]收数失败，存在电芯未测试情况,请人工排查！或初始化重新测试。");
                    return false;
                }
                int operation = ConfigData.DeviceType == "TSOCV0" ? 67 : ConfigData.DeviceType == "TSOCV1" ? 57 : 59;
                ApiResult result;
                float k = 0;


                passStationAllTrayDTO passStationAllTrayDTO = new passStationAllTrayDTO
                {
                    trayCode = CacheData.TrayCode,
                    operation = operation,
                    //operationCode = "OCV1",
                    result = new List<BatteryResultItem>()
                };
                for (int i = 0; i < CacheData.OCVData.Count; i++)
                {
                    if (CacheData.OCVData[i].BatteryCode == "")
                    {
                        continue;
                    }
                    if (operation == ConfigData.OCV2)
                    {
                        if (CacheData.OCVData[i].OcvTime != null)
                        {
                            k = (CacheData.OCVData[i].Voltage * 1000 - CacheData.OCVData[i].Ocv1Value) / (CacheData.OCVData[i].TestTime - CacheData.OCVData[i].OcvTime.Value).Seconds;
                        }
                    }
                    var item = new BatteryResultItem
                    {
                        batteryCode = CacheData.OCVData[i].BatteryCode,
                        result = results[i],
                        data = new ocvdata
                        {
                            Voltage = CacheData.OCVData[i].Voltage * 1000,
                            Resistance = CacheData.OCVData[i].Resistance,
                            TestTime = CacheData.OCVData[i].TestTime,
                            Temperature = CacheData.OCVData[i].CellTemperature,
                            KValue = k
                        }
                    };
                    passStationAllTrayDTO.result.Add(item);

                }
                //var json = JsonConvert.SerializeObject(passStationAllTrayDTO);
                result = GlobalPara.FMSApi.OCVUpdataAndProcess(passStationAllTrayDTO);

                if (result.code == 200)
                {
                    //bool isUpLoad = fmsandmesConfig.Where(x => x.MESCode == MesInterFaceName).First().isMK;
                    //if (isUpLoad)
                    //{
                    //    if (UploadMiKmedianService())
                    //        return true;
                    //    else
                    //        return false;
                    //}
                    //else
                    ShowError($"托盘[{CacheData.TrayCode}]收数成功，返回:{result.msg}，code：{result.code}");
                    return true;
                }
                else
                {
                    ShowError($"托盘[{CacheData.TrayCode}]收数失败，返回:{result.msg}，code：{result.code}");
                    return false;
                }
            }
            catch (Exception ex)
            {
                ShowError($"上传收数接口异常，Message：{ex.Message}");
                return false;
            }
        }

        public void OutTray(bool isErrorOut)
        {
            if (EndTestStep == 0)
            {
                if (isErrorOut)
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
                CacheData.TrayCode = "";

                CacheData.OCVData = GlobalPara.BaseDA.ClearOcvTest(ConfigData.ChannelCount);
                if (commPLC.Write(new WriteFormat() { Address = "803", Value = 1 }).IsSuccess)
                    ShowError($"PLC异常出盘回复成功");
                else
                    ShowError($"PLC异常出盘回复失败");

            }
            if (EndTestStep == 100)
            {
                if (commPLC.Write(new WriteFormat() { Address = "803", Value = 1 }).IsSuccess)
                {
                    CacheData.TrayCode = "";

                    if (CacheData.TrayType == 1)
                        CacheData.OCVData = GlobalPara.BaseDA.ClearOcvTest(ConfigData.ChannelCount);
                    ShowMsg($"总测试结束，允许出盘写入PLC成功");
                }
                else
                    ShowError($"总测试结束，允许出盘写入PLC失败");
            }
        }


        public void BtnHandlePLC_Click(object sender)
        {
            var data = GlobalPara.BaseDA.GetScreenConfig();

            GlobalPara.NavigateViewPara("10", new View.InternalView.PLCHandleData()
            {
                ScreenConfigs = data,
                PLC = commPLC as PLCBase
            });

        }

        public void Handlechannel_Click(object sender)
        {
            if (IsRunning)
            {
                ShowMsg("需要停止运行");
                return;
            }
            var channel = CacheData.Handlechannel;
            ShowMsg($"手动切换通道[{CacheData.Handlechannel}]");
            if (SetChannelDPJ(CacheData.Handlechannel))
            {
                if (!commRMeter.IsConnected)
                    commRMeter.Connect();

                ReadVI(CacheData.Handlechannel);
                commRMeter?.Disconnect();
                commEnvTMeter?.Disconnect();
                commSwitchboard?.Disconnect();
            }


        }
    }

    public class CellFloat
    {
        public RangedFloat VMinMax { get; set; }
        public RangedFloat PVMinMax { get; set; }
        public RangedFloat NVMinMax { get; set; }
        public RangedFloat IMinMax { get; set; }
        public RangedFloat CellTMinMax { get; set; }
        public RangedFloat EnvCellTMinMax { get; set; }
    }
}
