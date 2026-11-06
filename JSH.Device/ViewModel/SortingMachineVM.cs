using ApiHandle;
using Communication;
using Communication.Base;
using Communication.Configs;
using Communication.PLC;
using Confluent.Kafka;
using DataBase.DAL;
using DataBase.Entity;
using Helper;
using JSH.Device.Caches;
using JSH.Device.Configs;
using JSH.Device.Configs.ConstraintMachineConfig;
using JSH.Device.Controls;
using JSH.Device.Tools.Helper.Models;
using JSH.Device.Tools.ScannerBase;
using JSH.Device.View.InternalView;
using System;
using System.Collections.Generic;
using System.Collections.ObjectModel;
using System.ComponentModel;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Windows;
using Wpf.Ui.Controls;

namespace JSH.Device.ViewModel
{
    public class SortingMachineVM : DeviceViewModel<ConstraintMachineDataAccess, SortingMachineConfig, SortingMachineCache>
    {
        public SortingMachineVM() : base()
        {

            Initialzation();
        }

        #region 字段 

        /// <summary>
        /// PLC
        /// </summary>
        CommunicationBase commPLC;

        /// <summary>
        /// PLC报警
        /// </summary>
        private List<wcs_alarm_dic> Alarms;

        #endregion


        #region 扫码枪
        /// <summary>
        /// 托盘扫码枪3
        /// </summary>
        Scanner commTrayScan3;
        int trayScanStatus3;
        /// <summary>
        /// 扫码流程步
        /// </summary>
        public int TrayScanStatus3 { get { return trayScanStatus3; } set { SetProperty(ref trayScanStatus3, value); } }
        /// <summary>
        /// 托盘扫码枪2
        /// </summary>
        Scanner commTrayScan2;
        int trayScanStatus2;
        /// <summary>
        /// 扫码流程步
        /// </summary>
        public int TrayScanStatus2 { get { return trayScanStatus2; } set { SetProperty(ref trayScanStatus2, value); } }
        /// <summary>
        /// 托盘扫码枪1
        /// </summary>
        Scanner commTrayScan1;
        int trayScanStatus1;
        /// <summary>
        /// 扫码流程步
        /// </summary>
        public int TrayScanStatus1 { get { return trayScanStatus1; } set { SetProperty(ref trayScanStatus1, value); } }
        #endregion

        protected override void Run()
        {

        }

        protected override DeviceData SelectData()
        {
            throw new NotImplementedException();
        }

        protected override bool SelfCheck()
        {
            if (ConfigData.PLCConfig.Enanble)
                if (!ConnectDevice<SiemensPLC>(ref commPLC, ConfigData.PLCConfig)) return false;
            if (commPLC is PLCBase pb)
            {
                InitMO(pb);
                ReadAlarm(Alarms, commPLC);
            }
            if (ConfigData.TraycodeReaderConfig3.Enanble)
                if (!ConnectScan(ref commTrayScan3, ConfigData.TraycodeReaderConfig3)) return false;
            if (!ConfigData.TraycodeReaderConfig3.Enanble)
                commTrayScan3 = new Scanner(ConfigData.TraycodeReaderConfig3);
            if (ConfigData.TraycodeReaderConfig4.Enanble)
                if (!ConnectScan(ref commTrayScan2, ConfigData.TraycodeReaderConfig4)) return false;
            if (!ConfigData.TraycodeReaderConfig4.Enanble)
                commTrayScan2 = new Scanner(ConfigData.TraycodeReaderConfig4);
            if (ConfigData.TraycodeReaderConfig1.Enanble)
                if (!ConnectScan(ref commTrayScan1, ConfigData.TraycodeReaderConfig1)) return false;
            if (!ConfigData.TraycodeReaderConfig1.Enanble)
                commTrayScan1 = new Scanner(ConfigData.TraycodeReaderConfig1);

            SystemToPC.SetSignalStatus(2, 1);
            SystemToPC.SetSignalStatus(1, ConfigData.OfflineMode ? 0 : 1);
            PLCWrite(new WriteFormat() { Address = "DB151.0", Value = (short)1 });

            ShowMsg("自检成功！");
            return true;
        }

        protected override bool Stop()
        {
            MO?.Stop();
            MO?.ClearListeners();
            commPLC?.Write(new WriteFormat() { Address = "DB151.0", Value = 0 });
            commPLC?.Disconnect();

            commTrayScan3?.Disconnection();
            commTrayScan2?.Disconnection();
            commTrayScan1?.Disconnection();

            SystemToPC.SetAllStatus(0);
            PLCtoPC.SetAllStatus(0);
            PCtoPLC.SetAllStatus(0);

            cahceMsg.Clear();

            ShowError("停止运行！");
            return true;
        }

        public override void RunTask()
        {

            MO.AddListener(new SignalPoint
            {
                DbNumber = 150,
                ByteOffset = 2,
                DataType = AddressType.Int16,
            }, (s, e) =>
            {
                PLCtoPC.SetSignalStatus(2, Convert.ToInt16(e.NewValue));
                PlcInAlarm = Convert.ToInt16(e.NewValue) > 0;
            });
            MO.AddListener(new SignalPoint
            {
                DbNumber = 150,
                ByteOffset = 0,
                DataType = AddressType.Int16,
            }, (s, e) =>
            {
                PLCtoPC.SetSignalStatus(1, Convert.ToInt16(e.NewValue));
                PlcAuto = Convert.ToInt16(e.NewValue) == 1;
            });
            #region 移位机械手

            // 移位上机械手 
            for (int i = 0; i < ConfigData.ClawCount; i++)
            {
                int _i = i;
                MOAddListener((60 + _i) * 2, (s, e) =>
                {
                    PLCtoPC.SetSignalStatus(61 + _i, Convert.ToInt32(e.NewValue) > 0 ? 1 : 0);
                    if (Convert.ToInt16(e.NewValue) > 0)
                    {
                        MoveUpRobot(Convert.ToInt32(e.NewValue), _i + 1);
                    }


                });
                MOAddListener((80 + _i) * 2, (s, e) =>
                {
                    PLCtoPC.SetSignalStatus(81 + _i, Convert.ToInt32(e.NewValue) > 0 ? 1 : 0);
                    if (Convert.ToInt16(e.NewValue) > 0)
                    {
                        MoveDownRobot(Convert.ToInt32(e.NewValue), _i + 1);
                    }


                });
            }








            #endregion

            #region 托盘请求扫码
            MOAddListener(90, (s, e) =>
            {
                PLCtoPC.SetSignalStatus(46, Convert.ToInt16(e.NewValue));
                if (Convert.ToInt16(e.NewValue) == 1)
                {
                    int tmp = TrayScanStatus1;
                    //拘束拆盘
                    TrayScan(1, ref commTrayScan1, CacheData.Tray1BatteryCodes,ref tmp);
                    TrayScanStatus1 = tmp;
                    if (TrayScanStatus1 == 1)
                    {
                        e.IsFinished = false;
                    }
                }
                else
                {
                    TrayScanStatus1 = 0;
                }

            });

            MOAddListener(92, (s, e) =>
            {
                PLCtoPC.SetSignalStatus(47, Convert.ToInt16(e.NewValue));
                if (Convert.ToInt16(e.NewValue) == 1)
                {
                    int tmp = TrayScanStatus2;
                    //复测组盘
                    TrayScan(2, ref commTrayScan2, CacheData.Tray2BatteryCodes,ref tmp);
                    TrayScanStatus2 = tmp;
                    if (TrayScanStatus2 == 1)
                    {
                        e.IsFinished = false;
                    }
                }
                else
                {
                    TrayScanStatus2 = 0;
                }

            });
            MOAddListener(94, (s, e) =>
            {
                PLCtoPC.SetSignalStatus(48, Convert.ToInt16(e.NewValue));
                if (Convert.ToInt16(e.NewValue) == 1)
                {
                    int tmp = TrayScanStatus3;
                    //注塑组盘
                    TrayScan(3, ref commTrayScan3, CacheData.Tray3BatteryCodes,ref tmp);
                    TrayScanStatus3 = tmp;
                    if (TrayScanStatus3 == 1)
                    {
                        e.IsFinished = false;
                    }
                }
                else
                {
                    TrayScanStatus3 = 0;
                }

            });


            #endregion

            #region 出盘完成

            MOAddListener(102, (s, e) =>
            {
                PLCtoPC.SetSignalStatus(52, Convert.ToInt16(e.NewValue));
                if (Convert.ToInt16(e.NewValue) == 1)
                {
                    TrayEnd2(1, ref CacheData.EndTrayStep[0]);
                    if (CacheData.EndTrayStep[0] == 0)
                    {
                        e.IsFinished = false;
                    }
                }
                else
                {
                    CacheData.EndTrayStep[0] = 0;
                }

            });

            MOAddListener(104, (s, e) =>
            {
                PLCtoPC.SetSignalStatus(53, Convert.ToInt16(e.NewValue));
                if (Convert.ToInt16(e.NewValue) == 1)
                {
                    TrayEnd(2, ref CacheData.EndTrayStep[1], CacheData.Tray2BatteryCodes);
                    if (CacheData.EndTrayStep[1] == 0)
                    {
                        e.IsFinished = false;
                    }
                }
                else
                {
                    CacheData.EndTrayStep[1] = 0;
                }

            });
            MOAddListener(106, (s, e) =>
            {
                PLCtoPC.SetSignalStatus(54, Convert.ToInt16(e.NewValue));
                if (Convert.ToInt16(e.NewValue) == 1)
                {
                    TrayEnd(3, ref CacheData.EndTrayStep[2], CacheData.Tray3BatteryCodes);
                    if (CacheData.EndTrayStep[2] == 0)
                    {
                        e.IsFinished = false;
                    }
                }
                else
                {
                    CacheData.EndTrayStep[2] = 0;
                }

            });


            #endregion


            MO.Start();
        }
        #region 重写  

        bool ConnectScan(ref Scanner scanner, TCPClientConfig config)
        {
            scanner = new Scanner(config);
            if (!scanner.Connection(out string msg))
            {
                ShowMsg($"{config}{msg} ");
                return false;
            }
            ShowMsg($"{config}{msg} ");
            return true;
        }



        public void UploadEquipStatus(string state)
        {
            //if (Config.WCSOfflineMode)
            //{
            //    ShowError("设备状态WCS上传,本地调试无需上传");
            //    return;
            //}
            //var wcsres = GlobalPara.WCSApi.UploadEquipStatus(new EquipStatusInfo
            //{
            //    SiteCode = Config.SiteCode,
            //    EquipNum = Config.EquipNum,
            //    LineCode = Config.WCSLineCode,
            //    Status = state
            //});

            //if (wcsres.code == 200)
            //{
            //    ShowMsg("设备状态WCS上传成功");
            //}
            //else
            //{
            //    ShowError("设备状态WCS上传失败，" + wcsres.msg);
            //}
        }
        /// <summary>
        /// 读取PLC报警信息
        /// </summary>
        /// <param name="dics"></param>
        /// <param name="commPLC"></param>
        protected virtual new void ReadAlarm(List<wcs_alarm_dic> dics, CommunicationBase commPLC)
        {
            if (Alarms == null || Alarms.Count == 0)
            {
                Alarms = dics;
            }

            if (dics == null || dics.Count == 0) { return; }
            ushort bytelength = (ushort)((dics.Count + 7) / 8);
            var reader1 = commPLC.Read(new ReadFormat() { Address = ConfigData.ReadAlarmAddress, Length = bytelength, TypeCode = AddressType.Byte });
            if (reader1.IsSuccess)
            {
                byte[] data = reader1.Results.OfType<byte>().ToArray();
                bool[] boolArray = new bool[dics.Count];
                for (int i = 0; i < dics.Count; i++)
                {
                    boolArray[i] = (data[i / 8] & (1 << (i % 8))) != 0;
                    if (boolArray[i])
                    {
                        if (AlarmStr.Where(a => a.ID == dics[i].ID).Count() == 0)
                        {
                            App.Current?.Dispatcher.Invoke(() =>
                            {
                                AlarmStr.Add(new AlarmData()
                                {
                                    AlarmInfo = $"{DateTime.Now:yyyy-MM-dd HH:mm:ss}:{dics[i].AlarmInfo}",
                                    ID = dics[i].ID,
                                    AlarmTime = DateTime.Now,
                                });
                                //存入数据库
                                GlobalPara.BaseDA.AlarmStart(dics[i]);
                            });
                        }
                    }
                    else
                    {
                        if (AlarmStr.Where(a => a.ID == dics[i].ID).Count() > 0)
                        {
                            App.Current?.Dispatcher.Invoke(() =>
                            {
                                AlarmStr.Remove(AlarmStr.Where(a => a.ID == dics[i].ID).First());

                            });
                            //存入数据库
                            GlobalPara.BaseDA.AlarmEnd(dics[i]);
                        }
                    }
                }
                PlcInAlarm = AlarmStr.Count > 0;
                ////获取已关闭未同步的报警信息1 已关闭 3 异常关闭
                //var list = GlobalPara.BaseDA.GetAlarm(new List<int> { 1, 3 });
                //if (list.Any())
                //{


                //}
            }
        }
        #endregion

        #region 私有方法


        #region 界面

        /// <summary>
        /// 界面组盘条码处理
        /// </summary>
        /// <param name="tray"></param>
        /// <param name="StackingTests"></param>
        void UIDataDisplay(int i, ObservableCollection<wcs_capacitystacking_test> StackingTests)
        {
            if (i == 1)
            {
                CacheData.Tray1BatteryCodes = StackingTests;
            }
            else if (i == 2)
            {
                CacheData.Tray2BatteryCodes = StackingTests;
            }
            else if (i == 3)
            {
                CacheData.Tray3BatteryCodes = StackingTests;
            }
        }


        /// <summary>
        /// 上爪更改大托盘条码
        /// </summary>
        /// <param name="clawsNo">机械爪编号</param>
        /// <param name="channel">通道数</param> 
        /// <param name="type">托盘类型</param>
        /// <param name="tray">托盘</param>
        /// <param name="test">托盘电芯条码</param>
        private void SetUPClawWithTrayCode(int clawNo, int channel, int type, int i, ObservableCollection<wcs_capacitystacking_test> test)
        {
            var code = test.Where(x => x.ChannelNo == channel).First();
            CacheData.ClawBatteryCodes[clawNo - 1] = code;

            test = new ObservableCollection<wcs_capacitystacking_test>(GlobalPara.BaseDA.ClearOneCapaStackTest(type, channel, ConfigData.ChannelCount));
            test[channel - 1].BatteryCode = "";
            test[channel - 1].TrayCode = "";
            test[channel - 1].Result = "0";
            test[channel - 1].TestTime = DateTime.Now;
            UIDataDisplay(i, test);
        }
        /// <summary>
        /// 下爪更改大托盘条码
        /// </summary>
        /// <param name="channel">通道数</param> 
        /// <param name="position">位置</param>
        /// <param name="tray">托盘</param>
        /// <param name="test">托盘电芯条码</param>
        private void SetDownClawWithTrayCode(int clawNo, int channel, int position, int i, ObservableCollection<wcs_capacitystacking_test> test)
        {
            GlobalPara.BaseDA.UpdateCapaStackTest(new wcs_capacitystacking_test
            {
                //ID = channel,
                BatteryCode = CacheData.ClawBatteryCodes[clawNo - 1].BatteryCode,
                ChannelNo = channel,
                TestTime = DateTime.Now,
                TrayCode = i == 1 ? CacheData.TrayBatteryCode1 : (i == 2 ? CacheData.TrayBatteryCode2 : CacheData.TrayBatteryCode3),
                TrayType = position,
                Result = CacheData.ClawBatteryCodes[clawNo - 1].Result,
            });
            test = new ObservableCollection<wcs_capacitystacking_test>(GlobalPara.BaseDA.GetCapaStackingTest(position, test.Count));

            CacheData.ClawBatteryCodes[clawNo - 1].BatteryCode = "";
            CacheData.ClawBatteryCodes[clawNo - 1].Result = "0";


            UIDataDisplay(i, test);

        }
        /// <summary>
        /// 上爪设置机器爪（Tray）电池码
        /// </summary>
        /// <param name="clawsNo">位置</param>
        /// <param name="tray">托盘</param> 
        /// <param name="code">电芯条码</param>
        /// <param name="configstatus">当前电芯的状态</param>
        private void SetUPClawSmallTrayCode(int clawNo, string code, int configstatus)
        {

            CacheData.ClawBatteryCodes[clawNo - 1].BatteryCode = code;
            CacheData.ClawBatteryCodes[clawNo - 1].Result = configstatus.ToString();

            ShowMsg($"机器爪上爪条码[{CacheData.ClawBatteryCodes[clawNo - 1].BatteryCode}]");

        }

        #endregion
        private void Initialzation()
        {

            PCtoPLC = new ObservableCollection<SignalItem>()
            {
                new SignalItem {Id = 1,Title = "上位机启动", Symbol = SymbolRegular.SoundWaveCircle24, Status = 0,SignalType =1 },
                new SignalItem {Id = 46, Title="托盘1扫码完成",Symbol=SymbolRegular.CheckmarkCircle16,Status = 0,SignalType=1},
                new SignalItem {Id = 47, Title="托盘2扫码完成",Symbol=SymbolRegular.CheckmarkCircle16,Status = 0,SignalType=1},
                new SignalItem {Id = 48, Title="托盘3扫码完成",Symbol=SymbolRegular.CheckmarkCircle16,Status = 0,SignalType=1},

                new SignalItem {Id = 52,Title = "托盘1组盘完成", Symbol = SymbolRegular.BarcodeScanner24, Status = 0,SignalType =1 },
                new SignalItem {Id = 54,Title = "托盘3组盘完成", Symbol = SymbolRegular.BarcodeScanner24, Status = 0,SignalType =1 },
                new SignalItem {Id = 53,Title = "托盘2组盘完成", Symbol = SymbolRegular.BarcodeScanner24, Status = 0,SignalType =1 },
            };
            PLCtoPC = new ObservableCollection<SignalItem>()
            {
                new SignalItem {Id = 1,  Title = "自动", Symbol = SymbolRegular.Connected16, Status = 0 ,SignalType =2},
                new SignalItem {Id = 2,  Title = "报警", Symbol = SymbolRegular.Warning12, Status = 0,SignalType =2 },



                new SignalItem {Id = 46, Title="托盘1扫码",Symbol=SymbolRegular.CheckmarkCircle16,Status = 0,SignalType=2},
                new SignalItem {Id = 47, Title="托盘2扫码",Symbol=SymbolRegular.CheckmarkCircle16,Status = 0,SignalType=2},
                new SignalItem {Id = 48, Title="托盘3扫码",Symbol=SymbolRegular.CheckmarkCircle16,Status = 0,SignalType=2},

                new SignalItem {Id = 52,Title = "托盘1组盘完成", Symbol = SymbolRegular.BarcodeScanner24, Status = 0,SignalType =2 },
                new SignalItem {Id = 54,Title = "托盘3组盘完成", Symbol = SymbolRegular.BarcodeScanner24, Status = 0,SignalType =2 },
                new SignalItem {Id = 53,Title = "托盘2组盘完成", Symbol = SymbolRegular.BarcodeScanner24, Status = 0,SignalType =2 },

            };
            for (int i = 0; i < ConfigData.ClawCount; i++)
            {
                PLCtoPC.Add(new SignalItem { Id = 61 + i, Title = "上爪" + (i + 1).ToString(), Symbol = SymbolRegular.ArrowUp16, Status = 0, SignalType = 2 });
                PLCtoPC.Add(new SignalItem { Id = 81 + i, Title = "下爪" + (i + 1).ToString(), Symbol = SymbolRegular.ArrowDown16, Status = 0, SignalType = 2 });

                PCtoPLC.Add(new SignalItem { Id = 61 + i, Title = "上爪" + (i + 1).ToString(), Symbol = SymbolRegular.ArrowUp16, Status = 0, SignalType = 1 });
                PCtoPLC.Add(new SignalItem { Id = 81 + i, Title = "下爪" + (i + 1).ToString(), Symbol = SymbolRegular.ArrowDown16, Status = 0, SignalType = 1 });

            }

            SystemToPC = new ObservableCollection<SignalItem>()
            {
                 new SignalItem { Id =1,Title = "MES", Symbol = SymbolRegular.CheckmarkCircle24, Status = 0 ,SignalType =2},
                 new SignalItem { Id =2, Title = "PLC", Symbol = SymbolRegular.CheckmarkCircle24, Status = 0 ,SignalType =2},

            };






            if (InDesignMode) return;


            Alarms = GlobalPara.BaseDA.GetAlarms(ConfigData.DeviceId);

            if (!CacheData.Tray3BatteryCodes.Any())
            {
                CacheData.Tray3BatteryCodes = new ObservableCollection<wcs_capacitystacking_test>(GlobalPara.BaseDA.GetCapaStackingTest(3, ConfigData.ChannelCount));
                if (!CacheData.Tray3BatteryCodes.Any())
                {
                    for (int i = 0; i < ConfigData.ChannelCount; i++)
                    {
                        GlobalPara.BaseDA.AddCapacitystackingTest(new wcs_capacitystacking_test
                        {

                            Result = "0",
                            BatteryCode = "",
                            ChannelNo = i + 1,
                            TestTime = DateTime.Now,
                            TrayCode = "",
                            TrayType = 3
                        });
                    }
                    CacheData.Tray3BatteryCodes =new ObservableCollection<wcs_capacitystacking_test>( GlobalPara.BaseDA.GetCapaStackingTest(3, ConfigData.ChannelCount));
                }
            }
            if (!CacheData.Tray1BatteryCodes.Any())
            {
                CacheData.Tray1BatteryCodes =new ObservableCollection<wcs_capacitystacking_test>( GlobalPara.BaseDA.GetCapaStackingTest(1, ConfigData.ChannelCount));
                if (!CacheData.Tray1BatteryCodes.Any())
                {
                    for (int i = 0; i < ConfigData.ChannelCount; i++)
                    {
                        GlobalPara.BaseDA.AddCapacitystackingTest(new wcs_capacitystacking_test
                        {

                            Result = "0",
                            BatteryCode = "",
                            ChannelNo = i + 1,
                            TestTime = DateTime.Now,
                            TrayCode = "",
                            TrayType = 1
                        });
                    }
                    CacheData.Tray1BatteryCodes =new ObservableCollection<wcs_capacitystacking_test>( GlobalPara.BaseDA.GetCapaStackingTest(1, ConfigData.ChannelCount));
                }
            }
            if (!CacheData.Tray2BatteryCodes.Any())
            {
                CacheData.Tray2BatteryCodes =new ObservableCollection<wcs_capacitystacking_test>( GlobalPara.BaseDA.GetCapaStackingTest(2, ConfigData.ChannelCount));
                if (!CacheData.Tray2BatteryCodes.Any())
                {
                    for (int i = 0; i < ConfigData.ChannelCount; i++)
                    {
                        GlobalPara.BaseDA.AddCapacitystackingTest(new wcs_capacitystacking_test
                        {

                            Result = "0",
                            BatteryCode = "",
                            ChannelNo = i + 1,
                            TestTime = DateTime.Now,
                            TrayCode = "",
                            TrayType = 2
                        });
                    }
                    CacheData.Tray2BatteryCodes =new ObservableCollection<wcs_capacitystacking_test>( GlobalPara.BaseDA.GetCapaStackingTest(2, ConfigData.ChannelCount));
                }
            }
            GlobalPara.BaseDA.AlarmEndFromStart();
            GlobalPara.BaseDA.ClearCapaStackH();
            LogName = "挑选机日志";




            if (CacheData.ClawBatteryCodes == null)
            {
                CacheData.ClawBatteryCodes = new ObservableCollection<wcs_capacitystacking_test>();

            }

            if (CacheData.ClawBatteryCodes.Count < ConfigData.ClawCount)
            {
                for (int i = CacheData.ClawBatteryCodes.Count; i < ConfigData.ClawCount; i++)
                {
                    CacheData.ClawBatteryCodes.Add(new wcs_capacitystacking_test { ChannelNo = i + 1, BatteryCode = "", Result = "0" });

                }

            }
            WriteCache();
        }



        #region 数据读取

        /// <summary>
        /// 读取PLC数据
        /// </summary>
        /// <returns></returns>
        private bool ReadPLC()
        {
            var readPlcToPcResult = commPLC.Read(new ReadFormat() { Address = ConfigData.PLCConfig.ReadStart, Length = ConfigData.PLCConfig.ReadLenght, TypeCode = AddressType.Int16 });
            if (!readPlcToPcResult.IsSuccess)
            {
                ShowError($"读取PLC->PC失败，{readPlcToPcResult.Message}");
                return false;
            }
            var plcValues = readPlcToPcResult.Results.OfType<short>().ToArray();
            plcAuto = plcValues[0] == 1;


            PlcInAlarm = plcValues[1] > 0;
            //位置号：1-托盘1 2-托盘2 3-托盘3 4托盘4 5-组盘上爪来料拉带/拆盘下爪OK拉带 6-NG拉带/分选拉带  
            //7-OK拉带  8-NG拉带  9-假电芯拉带
            //上下爪 
            //for (int i = 0; i < ConfigData.ClawCount; i++)
            //{
            //    CacheData.PLCReqUpClaws[i] = plcValues[60 + i];
            //    CacheData.PLCReqDownClaws[i] = plcValues[80 + i];
            //}
            ////组盘1
            //CacheData.PLCReqTrayScan1 = plcValues[45] == 1;
            //PLCReqTray1OK = plcValues[51] == 1;
            //PLCReqTray1Error = plcValues[51] == 2;
            ////组盘2
            //PLCReqTrayScan2 = plcValues[46] == 1;
            //PLCReqTray2OK = plcValues[52] == 1;
            //PLCReqTray2Error = plcValues[52] == 2;

            ////组盘3
            //PLCReqTrayScan3 = plcValues[47] == 1;
            //PLCReqTray3OK = plcValues[53] == 1;
            //PLCReqTray3Error = plcValues[53] == 2;


            //PLCReqBattMove = plcValues[13] == 1;



            for (int i = 1; i <= plcValues.Length; i++)
            {
                PLCtoPC.SetSignalStatus(i, plcValues[i - 1] > 2 ? plcValues[i - 1] > 0 ? 1 : 0 : plcValues[i - 1]);
            }

            PLCWrite(new WriteFormat() { Address = "DB151.0", Value = (short)1 });
            var readPcToPlcResult = commPLC.Read(new ReadFormat() { Address = "DB151.0", Length = 95, TypeCode = AddressType.Int16 });
            if (!readPcToPlcResult.IsSuccess)
            {
                ShowError($"读取PC-> PLC失败，{readPlcToPcResult.Message}");
                return false;
            }
            var pcValues = readPcToPlcResult.Results.OfType<short>().ToArray();

            for (int i = 1; i <= pcValues.Length; i++)
            {
                PCtoPLC.SetSignalStatus(i, pcValues[i - 1] > 2 ? pcValues[i - 1] > 0 ? 1 : 0 : pcValues[i - 1]);
            }
            return true;
        }
        #endregion
        void Main()
        {






        }

        #region 上下爪
        /// <summary>
        /// 上爪
        /// </summary>
        /// <param name="clawsNo"></param>
        /// <param name="getRobotdata"></param>
        public void MoveUpRobot(int getRobotdata, int clawNo = 1)
        {

            string name = "机械手" + clawNo;
            int position = getRobotdata / 100;
            int channel = getRobotdata % 100;
            string signal = "DB151." + (120 + (clawNo - 1) * 2);
            short mesResult = 1;
            var mesresult = true;
            if (position == 1)
            {
                //夹爪等于空 并且 托盘不等于空 正常上爪
                if (string.IsNullOrWhiteSpace(CacheData.ClawBatteryCodes[clawNo - 1].BatteryCode) && !string.IsNullOrWhiteSpace(CacheData.Tray1BatteryCodes[channel - 1].BatteryCode))
                {
                    if (channel > 0 && channel <= ConfigData.ChannelCount)
                    {
                        if (ConfigData.OfflineMode)
                        {
                            //Task.Delay(3000).Wait();
                            //Config.ClawBatteryCodeStatus[clawNo - 1] = Convert.ToInt32(Tray4BatteryCodes[channel - 1].Result);
                            //Config.ClawBatteryCode[clawNo - 1] = Tray4BatteryCodes[channel - 1].BatteryCode;
                            SetUPClawSmallTrayCode(clawNo, CacheData.Tray1BatteryCodes[channel - 1].BatteryCode, Convert.ToInt32(CacheData.Tray1BatteryCodes[channel - 1].Result));
                            var datas =new ObservableCollection<wcs_capacitystacking_test>( GlobalPara.BaseDA.ClearOneCapaStackTest(1, channel, ConfigData.ChannelCount));
                            if (position == 1)
                            {
                                CacheData.Tray1BatteryCodes[channel - 1].BatteryCode = "";
                                CacheData.Tray1BatteryCodes[channel - 1].TrayCode = "";
                                CacheData.Tray1BatteryCodes[channel - 1].Result = "0";
                                CacheData.Tray1BatteryCodes[channel - 1].TestTime = DateTime.Now;
                            }

                            UIDataDisplay(1, datas);
                            ShowMsg($"本地模式{name}挑选位4上爪成功，托盘{CacheData.TrayBatteryCode1}通道{getRobotdata},条码{CacheData.ClawBatteryCodes[clawNo - 1].BatteryCode}");

                        }
                        else
                        {
                            //if (!Config.OfflineMode)
                            //{
                            //    //fms解绑电芯
                            //    var fmsresult = GlobalPara.FMSApi.UnBindMultiCellWithTray(new fmsMultiCell
                            //    {
                            //        trayCode = TrayBreak4.GetTrayCode(),
                            //        batteryCode = new List<string> { Tray4BatteryCodes[channel - 1].BatteryCode }


                            //    });
                            //    if (fmsresult.code == 200)
                            //    {
                            //        mesresult = true;
                            //        ShowMsg($"{name}挑选位4解绑成功,通道{getRobotdata},条码{Tray4BatteryCodes[channel - 1].BatteryCode},托盘[{Config.TrayBatteryCode4}]");
                            //    }
                            //    else
                            //    {
                            //        mesresult = false;
                            //        ShowError($"{name}挑选位4解绑失败,fms提示:{fmsresult.msg},通道{getRobotdata},条码{Tray4BatteryCodes[channel - 1].BatteryCode},托盘[{Config.TrayBatteryCode4}]");
                            //    }
                            //}

                            if (mesresult)
                            {
                                SetUPClawSmallTrayCode(clawNo, CacheData.Tray1BatteryCodes[channel - 1].BatteryCode, Convert.ToInt32(CacheData.Tray1BatteryCodes[channel - 1].Result));
                                var datas =new ObservableCollection<wcs_capacitystacking_test>( GlobalPara.BaseDA.ClearOneCapaStackTest(1, channel, ConfigData.ChannelCount));
                                if (position == 1)
                                {
                                    CacheData.Tray1BatteryCodes[channel - 1].BatteryCode = "";
                                    CacheData.Tray1BatteryCodes[channel - 1].TrayCode = "";
                                    CacheData.Tray1BatteryCodes[channel - 1].Result = "0";
                                    CacheData.Tray1BatteryCodes[channel - 1].TestTime = DateTime.Now;
                                }

                                UIDataDisplay(1, datas);
                                ShowMsg($"{name}挑选位上爪成功，通道{getRobotdata},条码{CacheData.ClawBatteryCodes[clawNo - 1].BatteryCode}");
                            }

                            //SetUPClawWithTrayCode(clawNo, channel, 3, TrayBreak1, ref TrayOneBatteryCodes);
                            //ShowMsg($"{name}拆盘1上爪成功，通道{channel},条码{ClawBatteryCodes[clawsNo - 1]} PLC:{getRobotdata}");
                        }
                    }

                }
                else if (!string.IsNullOrWhiteSpace(CacheData.ClawBatteryCodes[clawNo - 1].BatteryCode) && string.IsNullOrWhiteSpace(CacheData.Tray1BatteryCodes[channel - 1].BatteryCode))
                {//夹爪有料 托盘无料
                    ShowError($"{name}挑选盘重复上爪，托盘{CacheData.TrayBatteryCode1}通道{channel} 夹爪{CacheData.ClawBatteryCodes[clawNo - 1].BatteryCode} PLC:{getRobotdata}");
                    mesResult = 1;
                    mesresult = true;

                }
                else if (!string.IsNullOrWhiteSpace(CacheData.ClawBatteryCodes[clawNo - 1].BatteryCode) && !string.IsNullOrWhiteSpace(CacheData.Tray1BatteryCodes[channel - 1].BatteryCode))
                {//夹爪和托盘都有料
                    ShowError($"[{name}]夹爪存在电芯条码[{CacheData.ClawBatteryCodes[clawNo - 1].BatteryCode}]， PLC:{getRobotdata} 禁止上爪！");
                    mesresult = false;
                    mesResult = 2;
                }
                else
                {
                    ShowError($"{name}抓取位上爪失败，通道{getRobotdata}不存在");
                    mesResult = 2;
                    mesresult = false;
                }
            }
            else
            {
                ShowError($"{name}上爪失败，位置{getRobotdata}不存在");
                mesResult = 2;
                mesresult = false;
            }

            var resultplc = PLCWrite(new WriteFormat { Address = signal, Value = mesResult });
            for (int i = 0; i < 3; i++)
            {
                if (Convert.ToInt16(commPLC.Read(new ReadFormat() { Address = signal }).Result) != (mesResult))
                {
                    PLCWrite(new WriteFormat { Address = signal, Value = mesResult });
                }
            }

            if (resultplc)
            {

                if (mesresult)
                {
                    ShowMsg($"{name}上爪结束，发送PLC成功");
                }
                else
                {
                    ShowMsg($"{name}上爪异常结束，发送PLC成功");
                }
            }
            else
            {
                if (mesresult)
                {
                    ShowError($"{name}上爪结束，发送PLC失败");
                }
                else
                {
                    ShowError($"{name}上爪异常结束，发送PLC失败");
                }
            }

        }
        /// <summary>
        /// 下爪
        /// </summary>
        /// <param name="clawsNo"></param>
        /// <param name="getRobotdata"></param>
        public void MoveDownRobot(int getRobotdata, int clawNo = 1)
        {
            string name = "机械手" + clawNo;
            int position = getRobotdata / 100;
            int channel = getRobotdata % 100;
            string signal = "DB151." + (160 + (clawNo - 1) * 2);
            int result = 0;
            int ppm = 0;
            bool mesresult = true;

            //if (CacheData.PLCReqDownClawsStep[clawNo - 1] == 0)
            {
                if (position == 3)
                {
                    if (channel > 0 && channel <= ConfigData.ChannelCount)
                    {
                        if (string.IsNullOrWhiteSpace(CacheData.ClawBatteryCodes[clawNo - 1].BatteryCode))//夹爪不存在电池
                        {
                            if (!string.IsNullOrEmpty(CacheData.Tray3BatteryCodes.FirstOrDefault(x => x.ChannelNo == channel)?.BatteryCode))//托盘存在电池
                            {
                                ShowMsg($"[组盘3[{position}]已下爪成功，电池信息{getRobotdata}，无需下爪！");
                            }
                            else
                            {
                                ShowMsg($"[组盘3[{position}]已下爪失败，不存在电池信息{getRobotdata}，下爪异常！");
                                mesresult = false;
                            }
                        }
                        else
                        {
                            if (string.IsNullOrEmpty(CacheData.TrayBatteryCode3))
                            {
                                ShowMsg($"[组盘3[{position}]没有查询到托盘信息，禁止下爪！");
                                return;
                            }
                            //if (Config.OfflineMode)
                            //{
                            //    Task.Delay(3000).Wait();
                            //}

                            if (!ConfigData.OfflineMode && !string.IsNullOrWhiteSpace(CacheData.ClawBatteryCodes[clawNo - 1].BatteryCode))
                            {
                                //int mescode = -1;
                                //string errmsg = "";
                                //var fmsresult = cMES.MiBindSFCintoTray(TrayBreak1.GetTrayCode(), "miBindSFCintoTray", Config.ClawBatteryCode[clawNo - 1], channel, out mescode, out errmsg);

                                //if (fmsresult != ResultOption.接口返回成功)
                                //{
                                //    mesresult = false;
                                //    ShowMsg($"位置{channel}，电芯{Config.ClawBatteryCode[clawNo - 1]}，错误码：{mescode}，错误信息：{errmsg}");
                                //}
                                //else
                                //{
                                //    mesresult = true;
                                //    ShowMsg($"{name}组盘1绑盘成功,{Config.TrayBatteryCode3}通道{channel},条码{Config.ClawBatteryCode[clawNo - 1]},托盘条码[{Config.TrayBatteryCode1}]");

                                //}
                            }
                            if (mesresult)
                            {
                                ShowMsg($"{name}组盘3请求下爪,托盘{CacheData.TrayBatteryCode3}通道{getRobotdata},条码{CacheData.ClawBatteryCodes[clawNo - 1].BatteryCode}");
                                if (!string.IsNullOrWhiteSpace(CacheData.ClawBatteryCodes[clawNo - 1].BatteryCode))
                                {
                                    ppm++;
                                    result = Convert.ToInt32(CacheData.ClawBatteryCodes[clawNo - 1].Result) > 1 ? 0 : 1;
                                    SetDownClawWithTrayCode(clawNo, channel, 3, 3, CacheData.Tray3BatteryCodes);
                                }
                            }

                        }
                    }
                    else
                        ShowError($"{name}组盘3下爪失败，通道{channel}不存在");
                }
                else if (position == 2)
                {
                    if (channel > 0 && channel <= ConfigData.ChannelCount)
                    {
                        if (string.IsNullOrWhiteSpace(CacheData.ClawBatteryCodes[clawNo - 1].BatteryCode))
                        {
                            if (!string.IsNullOrEmpty(CacheData.Tray1BatteryCodes.FirstOrDefault(x => x.ChannelNo == channel)?.BatteryCode))
                            {
                                ShowMsg($"[NG组盘[{position}]已下爪成功，电池信息{getRobotdata}，无需下爪！");
                            }
                            else
                            {
                                ShowMsg($"[NG组盘[{position}]已下爪失败，不存在电池信息{getRobotdata}，下爪异常！");
                                mesresult = false;
                            }
                        }
                        else
                        {
                            if (string.IsNullOrEmpty(CacheData.TrayBatteryCode2))
                            {
                                ShowMsg($"[NG组盘[{position}]没有查询到托盘信息，禁止下爪！");
                                return;
                            }

                            if (!ConfigData.OfflineMode)
                            {
                                //int mescode = -1;
                                //string errmsg = "";
                                //var fmsresult = cMES.MiBindSFCintoTray(TrayBreak2.GetTrayCode(), "miBindSFCintoTray", Config.ClawBatteryCode[clawNo - 1], channel, out mescode, out errmsg);

                                //if (fmsresult != ResultOption.接口返回成功)
                                //{
                                //    mesresult = false;
                                //    ShowMsg($"位置{channel}，电芯{Config.ClawBatteryCode[clawNo - 1]}，错误码：{mescode}，错误信息：{errmsg}");
                                //}
                                //else
                                //{
                                //    mesresult = true;
                                //    ShowMsg($"{name}组盘2绑盘成功,托盘{Config.TrayBatteryCode2}通道{channel},条码{Config.ClawBatteryCode[clawNo - 1]},托盘条码[{Config.TrayBatteryCode1}]");

                                //}

                            }
                            //if (Config.OfflineMode)
                            //{
                            //    Task.Delay(3000).Wait();
                            //}
                            if (mesresult)
                            {
                                ShowMsg($"{name}NG组盘请求下爪,托盘{CacheData.TrayBatteryCode2}通道{channel},条码{CacheData.ClawBatteryCodes[clawNo - 1].BatteryCode}");
                                if (!string.IsNullOrWhiteSpace(CacheData.ClawBatteryCodes[clawNo - 1].BatteryCode))
                                {
                                    ppm++;
                                    result = Convert.ToInt32(CacheData.ClawBatteryCodes[clawNo - 1].Result) > 1 ? 0 : 1;
                                    SetDownClawWithTrayCode(clawNo, channel, 2, 2, CacheData.Tray1BatteryCodes);
                                }
                            }
                        }

                    }
                    else
                    {
                        ShowError($"{name}NG组盘下爪失败，通道{channel}不存在");
                        mesresult = false;
                    }
                }
                else
                {
                    ShowError($"{name}下爪失败，位置{position}不存在");
                    mesresult = false;
                }
                var mesResult = mesresult ? 1 : 2;
                var resultplc = PLCWrite(new WriteFormat { Address = signal, Value = mesResult });
                //for (int i = 0; i < 3; i++)
                //{
                //    if (Convert.ToInt16(commPLC.Read(new ReadFormat() { Address = signal }).Result) != (mesResult))
                //    {
                //        resultplc = PLCWrite(new WriteFormat { Address = signal, Value = mesResult });
                //    }
                //}


            }
            if (ppm > 0)
                GlobalPara.BaseDA.InserProductionLog(new wcs_device_production_log
                {
                    Count = 1,
                    DeviceID = ConfigData.DeviceId,
                    OperationTime = DateTime.Now,
                    OperationType = "DownClaw",
                    Result = 1
                });
        }

        #endregion

        #region 扫码、出盘
        /// <summary>
        /// 托盘扫码测试流程（单方法，if顺序状态机）
        /// trayNo:1/3=组盘位(扫空盘);4=拆盘位(读取MES电芯，区分OK/复测/无电芯)
        /// commScan.Status状态定义：
        /// 0=待启动扫码
        /// 1=扫码中等待条码
        /// 2=扫码完成执行业务处理(MES/DB)
        /// 3=组盘位处理完成
        /// 4=业务完成，下发PLC电芯数据与扫码结束标记
        /// 5=扫码NG
        /// 6=MES托盘校验失败
        /// 10=异常排出
        /// </summary>
        private void TrayScan(int trayNo, ref Scanner commScan, ObservableCollection<wcs_capacitystacking_test> datas,ref int TrayScanStatus)
        {
            #region 参数初始化
            string name;
            string scanEndBlock;
            string batttypeBlock;
            string trayCode = string.Empty;

            List<wcs_capacitybreak_h> hdatas = new List<wcs_capacitybreak_h>();

            List<string> allowOperationList = new List<string>();
            if (!string.IsNullOrWhiteSpace(ConfigData.TrayStatusString))
            {
                allowOperationList = ConfigData.TrayStatusString.Split(',')
                    .Select(x => x.Trim())
                    .Where(x => !string.IsNullOrEmpty(x))
                    .ToList();
            }

            List<string> okCodeList = new List<string>();
            if (!string.IsNullOrWhiteSpace(ConfigData.CodeOKStatusString))
            {
                okCodeList = ConfigData.CodeOKStatusString.Split(',')
                    .Select(x => x.Trim())
                    .Where(x => !string.IsNullOrEmpty(x))
                    .ToList();
            }

            switch (trayNo)
            {
                case 3:
                    name = "注塑组盘3";
                    scanEndBlock = "DB151.94";
                    batttypeBlock = "DB151.600";

                    if (ConfigData.OfflineMode)
                    {
                        trayCode = CacheData.TrayBatteryCode3 = Guid.NewGuid().ToString().Replace("-", "");
                    }
                    break;
                case 1:
                    name = "拘束拆盘1";
                    scanEndBlock = "DB151.90";
                    batttypeBlock = "DB151.200";

                    if (ConfigData.OfflineMode)
                    {
                        trayCode = CacheData.TrayBatteryCode1 = Guid.NewGuid().ToString().Replace("-", "");
                    }
                    break;
                case 2:
                    name = "复测组盘2";
                    scanEndBlock = "DB151.92";
                    batttypeBlock = "DB151.400";

                    if (ConfigData.OfflineMode)
                    {
                        trayCode = CacheData.TrayBatteryCode2 = Guid.NewGuid().ToString().Replace("-", "");
                    }
                    break;
                default:
                    throw new Exception("盘号异常");
            }
            #endregion

            if (TrayScanStatus == 0)//只开始扫码
            {
                if (ConfigData.OfflineMode)
                {

                    TrayScanStatus = 2;
                }
                else
                {
                    if (commScan.Connection(out string msg))
                    {
                        commScan.Init();
                        TrayScanStatus = 1;
                        ShowMsg($"{name}扫码枪开始扫码");
                        commScan.Run();
                    }
                    else
                        ShowMsg(msg);
                }
            }

            if (TrayScanStatus == 1)//只输出托盘条码
            {
                if (commScan.ReadEnd)
                {
                    var code = commScan.Barcode;

                    if (ConfigData.BitRead > 0)
                    {
                        code = code.Length > ConfigData.BitRead ? code.Substring(0, ConfigData.BitRead) : code;
                    }
                    if (!string.IsNullOrWhiteSpace(ConfigData.IncludeStr))
                    {
                        if (!code.StartsWith(ConfigData.IncludeStr))
                        {
                            code = "";
                        }
                    }

                    if (!string.IsNullOrWhiteSpace(code))
                    {
                        ShowMsg($"{name}获取托盘条码成功[{code}]");
                        trayCode = code;
                        TrayScanStatus = 2;
                    }
                }
                else
                {
                    return;
                }
            }


            if (TrayScanStatus == 2)//托盘数据写入数据库
            {
                switch (trayNo)
                {
                    case 3:
                        CacheData.TrayBatteryCode3 = trayCode;
                        break;
                    case 1:
                        CacheData.TrayBatteryCode1 = trayCode;
                        break;
                    case 2:
                        CacheData.TrayBatteryCode2 = trayCode;
                        break;
                    default:
                        break;
                }


                WriteCache();
                if (trayNo == 2 || trayNo == 3)//2号组盘位扫空盘,3号注塑组盘空盘入盘扫码
                {
                    if (!ConfigData.OfflineMode)
                    {
                        bool checkresult = MESCheckTray(trayCode);
                        if (checkresult)
                        {
                            ShowMsg($"{name}托盘校验成功，{trayNo}号托盘条码{trayCode}");
                            for (int i = 0; i < ConfigData.ChannelCount; i++)
                            {
                                var testbatt = new wcs_capacitystacking_test
                                {

                                    ChannelNo = i + 1,
                                    TestTime = DateTime.Now,
                                    TrayCode = trayCode,
                                    Result = "0",
                                    TrayType = trayNo
                                };
                                datas[i] = testbatt;

                            }
                            foreach (var item in datas)
                            {
                                GlobalPara.BaseDA.UpdateCapaStackTest(item);
                            }
                            TrayScanStatus = 3;
                        }
                        else
                        {
                            ShowMsg($"{name}托盘{trayCode}MES校验失败!!!");
                            TrayScanStatus = 6;
                        }
                    }
                    else
                    {
                        GlobalPara.BaseDA.ClearCapaSTackTest(trayNo, ConfigData.ChannelCount);
                        TrayScanStatus = 3;
                    }

                }
                else if (trayNo == 1) // 拘束拆盘入盘扫码
                {
                    if (false)
                    {
                        string[] soperation = new string[ConfigData.ChannelCount];
                        string[] sfcs = new string[ConfigData.ChannelCount];
                        string[] results = new string[ConfigData.ChannelCount];
                        int mescode = -1;
                        string errmsg = "";
                        //待修改，拘束拆盘走复测的部分异常
                        // 调用MES接口获取当前批次工序信息
                        //var result = cMES.getCurrentProcessLotResult(trayCode, "ctiGetCurrentProcessLotResult", "", out soperation, out sfcs, out results, out mescode, out string msg);
                        ResultOption result = ResultOption.接口返回成功;
                        if (result == ResultOption.接口返回成功)
                        {
                            // 检查获取到的工序是否都在允许的配置列表中
                            bool allOpAllow = true;
                            if (allowOperationList.Count > 0)
                            {
                                allOpAllow = soperation.All(op => allowOperationList.Contains(op));
                            }
                            if (allOpAllow)
                            {
                                ShowMsg($"托盘{trayCode} getCurrentProcessLotResult获取工序成功: {string.Join("-", soperation)}");
                                // 将获取的电池数据填充到datas列表中
                                for (int i = 0; i < sfcs.Count(); i++)
                                {
                                    string rawRes = string.IsNullOrEmpty(results[i]) ? "0" : results[i];
                                    string saveResult;
                                    if (rawRes == "0")
                                    {
                                        saveResult = "0";
                                    }
                                    else if (okCodeList.Contains(rawRes))
                                    {
                                        saveResult = "1";
                                    }
                                    else
                                    {
                                        saveResult = "2";
                                    }
                                    var testcell = new wcs_capacitystacking_test
                                    {
                                        ID = i + 1,
                                        BatteryCode = sfcs[i],
                                        ChannelNo = i + 1,
                                        TrayCode = trayCode,
                                        TrayType = trayNo,
                                        Result = saveResult,
                                        TestTime = DateTime.Now
                                    };
                                    System.Windows.Application.Current.Dispatcher.BeginInvoke(new Action(() =>
                                    {
                                        if (datas.Count >= testcell.ChannelNo)
                                        {
                                            datas[testcell.ChannelNo - 1] = testcell;
                                        }
                                        else
                                        {
                                            datas.Add(testcell);
                                        }
                                    }));


                                }

                                // 保存所有通道数据到数据库 
                                foreach (var item in datas.Where(x => !string.IsNullOrWhiteSpace(x.BatteryCode)))
                                {
                                    GlobalPara.BaseDA.UpdateCapaStackTest(item);
                                    GlobalPara.BaseDA.AddCapaSTackH(item);
                                }

                                ShowMsg($"托盘{trayCode} 所有电芯结果获取成功: {string.Join("-", results)}");

                                int mescode2 = -1; string sMrg = "";
                                //var datass = cMES.ReleaseTrayId(trayCode, "ReleaseTrayId", out mescode2, out sMrg);
                                var datass = ResultOption.接口返回成功;
                                if (datass == ResultOption.接口返回成功)
                                {
                                    ShowError($"{name}[{trayCode}]拆盘机整盘MES解绑成功！！！");
                                    datas =new ObservableCollection<wcs_capacitystacking_test>( GlobalPara.BaseDA.GetCapaStackingTest(trayNo, ConfigData.ChannelCount));
                                    UIDataDisplay(1, datas);
                                    TrayScanStatus = 4;
                                }
                                else
                                {
                                    ShowError($"{name}[{trayCode}]拆盘机整盘MES解绑失败！！！原因:{sMrg}");
                                    TrayScanStatus = 10;
                                }

                                #region

                                //// ====== 🔥 核心逻辑修改（关键优化点） ======
                                //// 检查所有结果是否都为成功（"1"）
                                //bool allSuccess = datas.All(x => x.Result == "1");
                                //// 检查是否存在任何失败（"0"）
                                //bool hasFailure = datas.Any(x => x.Result == "0");
                                //// 检查是否有异常值（不是"0"也不是"1"）
                                //bool hasAbnormal = datas.Any(x => x.Result != "0" && x.Result != "1");

                                //if (allSuccess)
                                //{
                                //    // 🟢 所有电芯结果都为成功（全"1"）
                                //    ShowMsg($"托盘{trayCode} 所有电芯结果均为成功(1)");

                                //    int mescode2 = -1; string sMrg = "";
                                //    var datass = cMES.ReleaseTrayId(trayCode, "ReleaseTrayId", out mescode2, out sMrg);
                                //    if (datass == ResultOption.接口返回成功)
                                //    {
                                //        ShowError($"{name}[{trayCode}]拆盘机出盘整盘解绑成功！！！");
                                //        datas = GlobalPara.BaseDA.GetCapaStackingTest(trayNo, Config.ChannelCount);
                                //        UIDataDisplay(tray, datas);
                                //        commScan.Status = 4;
                                //    }
                                //    else
                                //    {
                                //        ShowError($"{name}[{trayCode}]拆盘机出盘整盘解绑失败！！！原因:{sMrg}");
                                //        commScan.Status = 10;
                                //    }
                                //}
                                //else if (hasFailure)
                                //{
                                //    // 🔴 存在至少一个失败电芯（结果为"0"）-> 判定失败
                                //    var failedChannels = datas.Where(x => x.Result == "0").Select(x => $"通道{x.ChannelNo}");
                                //    ShowMsg($"托盘{trayCode} 存在失败电芯，失败通道: {string.Join(", ", failedChannels)}");
                                //    TrayScanStatus = 10;
                                //}
                                //else if (hasAbnormal)
                                //{
                                //    // ⚠️ 出现了既不是"0"也不是"1"的异常值（如 null、""、"2"等）
                                //    var abnormalChannels = datas.Where(x => x.Result != "0" && x.Result != "1")
                                //                                .Select(x => $"通道{x.ChannelNo}(值:{x.Result})");
                                //    ShowMsg($"托盘{trayCode} 结果存在异常值: {string.Join(", ", abnormalChannels)}");
                                //    TrayScanStatus = 10;
                                //}
                                //else
                                //{
                                //    // 理论上不会到这里，但作为保险分支
                                //    ShowMsg($"托盘{trayCode} 结果状态未知，请检查数据");
                                //    TrayScanStatus = 10;
                                //}

                                #endregion
                            }
                            else
                            {
                                ShowMsg($"托盘{trayCode} getCurrentProcessLotResult存在异常工序: {string.Join("-", soperation)}");
                                TrayScanStatus = 10;
                            }
                        }
                        else
                        {
                            //ShowMsg($"托盘{trayCode} getCurrentProcessLotResult获取工序接口失败，返回: {msg}");
                            TrayScanStatus = 10;
                        }
                    }
                    else
                    {
                        //4号拆盘离线模式模拟数据
                        Random rand = new Random();
                        //随机0‑3个通道设置为复测2
                        int retestCount = rand.Next(0, 4); // [0,3]

                        //随机挑选retestCount个通道号(1~Config.ChannelCount)
                        HashSet<int> retestChannels = new HashSet<int>();
                        while (retestChannels.Count < retestCount)
                        {
                            int ch = rand.Next(1, ConfigData.ChannelCount + 1);
                            retestChannels.Add(ch);
                        }
                        // 将获取的电池数据填充到datas列表中
                        for (int i = 0; i < ConfigData.ChannelCount; i++)
                        {

                            var testcell = new wcs_capacitystacking_test
                            {
                                ID = i + 1,
                                BatteryCode = "OffLineOne" + DateTime.Now.ToString("yyyyMMddHH") + (i + 1).ToString("00"),
                                ChannelNo = i + 1,
                                TrayCode = trayCode,
                                TrayType = trayNo,
                                //Result = retestChannels.Contains(i + 1) ? "2" : "1",
                                Result = "1",
                                TestTime = DateTime.Now
                            };
                            int _i = testcell.ChannelNo;
                            if (datas.Count >= testcell.ChannelNo)
                            {
                                datas[_i - 1] = testcell;
                            }
                            else
                            {
                                datas.Add(testcell);
                            }

                        }

                        // 保存所有通道数据到数据库 
                        foreach (var item in datas.Where(x => !string.IsNullOrWhiteSpace(x.BatteryCode)).ToList())
                        {
                            GlobalPara.BaseDA.UpdateCapaStackTest(item);
                            GlobalPara.BaseDA.AddCapaSTackH(item);
                        }

                        ShowMsg($"{name}[{trayCode}]拆盘机生成本地电芯数据！");
                        datas =new ObservableCollection<wcs_capacitystacking_test>( GlobalPara.BaseDA.GetCapaStackingTest(trayNo, ConfigData.ChannelCount));
                        UIDataDisplay(1, datas);
                        TrayScanStatus = 4;
                    }

                }
            }

            if (TrayScanStatus == 3)//只显示数据
            {
                ShowMsg($"{name}[{trayCode}]拆盘机{name}状态清零！");
                datas =new ObservableCollection<wcs_capacitystacking_test>( GlobalPara.BaseDA.GetCapaStackingTest(trayNo, ConfigData.ChannelCount));
                UIDataDisplay(trayNo, datas);
                TrayScanStatus = 4;

            }

            if (TrayScanStatus == 4)
            {
                datas =new ObservableCollection<wcs_capacitystacking_test>( GlobalPara.BaseDA.GetCapaStackingTest(trayNo, ConfigData.ChannelCount));
                short[] plcValues = datas.Select(x =>
                {
                    if (short.TryParse(x.Result, out var val))
                        return val;
                    return (short)0;
                }).ToArray();

                if (commPLC.Write(new WriteFormat { Address = batttypeBlock, Length = (ushort)ConfigData.ChannelCount, Value = 1, Values = plcValues, TypeCode = AddressType.Int16 }).IsSuccess)
                {
                    ShowMsg($"{name}发送电芯类型至PLC成功");
                }
                else
                    ShowError($"{name}发送电芯类型至PLC失败");

                if (PLCWrite(new WriteFormat { Address = scanEndBlock, Value = (short)1 }))
                    ShowMsg($"{name}扫码结束，发送PLC指令成功");
                else
                    ShowError($"{name}扫码结束，发送PLC指令失败");
            }
            if (TrayScanStatus == 5)
            {

                if (PLCWrite(new WriteFormat { Address = scanEndBlock, Value = (short)2 }))
                    ShowMsg($"{name}扫码NG，发送PLC指令成功");
                else
                    ShowError($"{name}扫码NG，发送PLC指令失败");
            }
            if (TrayScanStatus == 6)
            {

                if (PLCWrite(new WriteFormat { Address = scanEndBlock, Value = (short)2 }))
                    ShowMsg($"{name}扫码校验失败，发送PLC指令成功");
                else
                    ShowError($"{name}扫码校验失败，发送PLC指令失败");
            }
            if (TrayScanStatus == 10)
            {
                if (PLCWrite(new WriteFormat { Address = scanEndBlock, Value = (short)3 }))
                    ShowMsg($"{name}扫码结束，异常排出");
                else
                    ShowError($"{name}扫码结束，异常排出");
            }

        }



        bool MESCheckTray(string traycode)
        {
            string mescode = "0";
            //var result = mes.miCheckProcessLot(traycode, out mescode, out string msg);
            var result = ResultOption.接口返回成功;
            if (mescode == "0")
            {
                ShowMsg($"MES托盘校验{Enum.GetName(typeof(ResultOption), result)}");
                return true;
            }
            else
            {
                ShowError($"MES托盘校验{Enum.GetName(typeof(ResultOption), result)}");
                return false;
            }
        }










        /// <summary>
        /// 单电芯解绑
        /// </summary>
        /// <param name="test"></param>
        /// <param name="tray"></param>
        /// <returns></returns>
        public ApiResult UnBindOneTaryToFMS(wcs_capacitybreak_test test, string TrayCode)
        {
            List<string> batteryCode = new List<string>();
            batteryCode.Add(test.BatteryCode);
            return GlobalPara.FMSApi.UnBindMultiCellWithTray(new fmsMultiCellWithTray
            {
                tray_code = TrayCode,

            });
        }

        /// <summary>
        /// 组盘结束
        /// </summary>
        /// <param name="trayNo">几号盘</param>
        /// <param name="endTrayStatus">托盘出盘状态</param>
        /// <param name="datas">托盘电芯条码</param>
        private void TrayEnd(int trayNo, ref int endTrayStatus, ObservableCollection<wcs_capacitystacking_test> datas)
        {
            string name = trayNo == 3 ? "组盘3" : (trayNo == 2 ? "组盘3" : "拆盘1");
            string trayEndBlock = trayNo == 2 ? "DB151.104" : (trayNo == 3 ? "DB151.106" : "DB151.102");

            string trayCode = trayNo == 3 ? CacheData.TrayBatteryCode3 : (trayNo == 2 ? CacheData.TrayBatteryCode2 : CacheData.TrayBatteryCode1);


            if (endTrayStatus == 0)
            {
                if (string.IsNullOrWhiteSpace(trayCode))
                {
                    ShowError($"{name}请求出盘结束,当前托盘条码为空！");
                    endTrayStatus = 98;
                    return;
                }

                if (trayNo == 2)
                {
                    if (ConfigData.OfflineMode)
                    {
                        endTrayStatus = 100;
                        ShowMsg($"{name}[{trayCode}]绑盘完成,本地模式");
                        //var str = trayNo == 3 ? Config.TrayBatteryCode3 = "" : (trayNo == 4 ? Config.TrayBatteryCode4 = "" : Config.TrayBatteryCode1 = "");
                        //tray.SetTrayCode(str);
                        ////foreach (var item in datas)
                        ////    GlobalPara.BaseDA.AddCapaSTackH(item);
                        //datas = GlobalPara.BaseDA.ClearCapaSTackTest(trayNo);
                        //UIDataDisplay(tray, datas);
                        //WriteConfig(Config);
                    }
                    else
                    {

                        // MES绑定 - 判断所有电芯是否都成功
                        int mescode = -1;
                        string errmsg = "";
                        bool allMESSuccess = true;
                        List<string> failedItems = new List<string>();

                        for (int i = 0; i < datas.Count; i++)
                        {
                            //var result = cMES.MiBindSFCintoTray(trayCode, "miBindSFCintoTray", datas[i].BatteryCode, datas[i].ChannelNo, out mescode, out errmsg);
                            var result = ResultOption.接口返回成功;
                            if (result != ResultOption.接口返回成功)
                            {
                                allMESSuccess = false;
                                failedItems.Add($"位置{datas[i].ChannelNo}，电芯{datas[i].BatteryCode}，错误码：{mescode}，错误信息：{errmsg}");
                            }
                        }

                        // 最终判断
                        if (allMESSuccess)
                        {
                            ShowMsg($"2号组盘完成，盘号{trayCode}所有电芯绑定成功");
                            endTrayStatus = 100;
                        }
                        else
                        {
                            string errorMsg = $"2号组盘完成但有电芯绑定失败，盘号{trayCode}：{string.Join("；", failedItems)}";
                            ShowError(errorMsg);
                            endTrayStatus = 99;
                            return;
                        }
                    }
                }
                else if (trayNo == 3)//注塑组盘
                {
                    endTrayStatus = 100;
                    //var str = trayNo == 3 ? Config.TrayBatteryCode3 = "" : (trayNo == 4 ? Config.TrayBatteryCode4 = "" : Config.TrayBatteryCode1 = "");
                    //tray.SetTrayCode(str);
                    ////foreach (var item in datas)
                    ////    GlobalPara.BaseDA.AddCapaSTackH(item);
                    //datas = GlobalPara.BaseDA.ClearCapaSTackTest(trayNo);
                    //UIDataDisplay(tray, datas);
                    //WriteConfig(Config);
                }
                else if (trayNo == 4)//拘束拆盘
                {
                    endTrayStatus = 100;
                    //var str = trayNo == 3 ? Config.TrayBatteryCode3 = "" : (trayNo == 4 ? Config.TrayBatteryCode4 = "" : Config.TrayBatteryCode1 = "");
                    //tray.SetTrayCode(str);
                    ////foreach (var item in datas)
                    ////    GlobalPara.BaseDA.AddCapaSTackH(item);
                    //datas = GlobalPara.BaseDA.ClearCapaSTackTest(trayNo);
                    //UIDataDisplay(tray, datas);
                    //WriteConfig(Config);
                }
            }
            bool bl = false;
            if (endTrayStatus == 98)
            {
                if (PLCWrite(new WriteFormat { Address = trayEndBlock, Value = (short)3 }))
                {
                    ShowMsg($"{name}[{trayCode}]出盘失败，PLC异常排出指令回复成功");
                    bl = true;
                }
                else
                    ShowError($"{name}[{trayCode}]出盘失败，PLC异常排出指令回复失败");
            }
            if (endTrayStatus == 99)
            {
                if (PLCWrite(new WriteFormat { Address = trayEndBlock, Value = (short)3 }))
                {
                    ShowMsg($"{name}[{trayCode}]出盘完成，MES绑盘失败，异常排出发送PLC指令成功");
                    bl = true;
                }
                else
                    ShowError($"{name}[{trayCode}]出盘完成，MES绑盘失败，异常排出发送PLC指令失败");
            }
            if (endTrayStatus == 100)
            {
                if (PLCWrite(new WriteFormat { Address = trayEndBlock, Value = (short)1 }))
                {


                    if (!ConfigData.OfflineMode)
                    {
                        //if (trayNo == 1)
                        //{
                        //    var updateResult = GlobalPara.FMSApi.UpdataTrayInfo(new GetTrayStatusWithBatteryRequest() { trayCode = trayCode }); //修改异常盘
                        //    ShowMsg($"{name}[{trayCode}]标记为异常盘{(updateResult.code == 200).GetBoolString()}{updateResult.msg}");
                        //}
                        //int operationStatus = datas.Any(s => s.Result != "1") ? int.Parse(config.AbnormalOperation) : int.Parse(config.Operation);

                        //var result1 = GlobalPara.FMSApi.PassStationAllTray(new PassStationAllTrayRequest() { trayCode = tray.GetTrayCode(), operation = operationStatus });
                        //if (result1.code == 200)
                        //{
                        bl = true;
                        ShowMsg($"{name}[{trayCode}]组盘完成，发送PLC指令成功");
                        //    ShowError($"{name}[{trayCode}]FMS整盘过站成功！！！");
                        //}
                        //else
                        //{
                        //    bl = false;
                        //    ShowError($"{name}[{trayCode}]FMS整盘过站失败！！！");
                        //}

                    }
                    else
                    {
                        bl = true;
                        ShowMsg($"{name}[{trayCode}]组盘完成，离线模式,发送PLC指令成功");
                    }

                }
                else
                    ShowError($"{name}[{trayCode}]组盘完成，绑盘成功，发送PLC指令失败");
            }
            if (bl)
            {

                var str = trayNo == 3 ? CacheData.TrayBatteryCode3 = "" : (trayNo == 2 ? CacheData.TrayBatteryCode2 = "" : CacheData.TrayBatteryCode1 = "");

                foreach (var item in datas.Where(x => !string.IsNullOrWhiteSpace(x.BatteryCode)))
                    GlobalPara.BaseDA.AddCapaSTackH(item);
                datas =new ObservableCollection<wcs_capacitystacking_test>( GlobalPara.BaseDA.ClearCapaSTackTest(trayNo, ConfigData.ChannelCount));
                UIDataDisplay(trayNo, datas);

            }
        }
        /// <summary>
        /// 结束拆盘的出盘
        /// </summary>
        /// <param name="trayNo">几号盘</param>
        /// <param name="endTrayStatus">流程步</param>
        /// <param name="datas">电芯条码</param>
        private void TrayEnd2(int trayNo, ref int endTrayStatus)
        {
            //string name = trayNo == 3 ? "拆盘1" : "拆盘2";
            //string trayEndBlock = trayNo == 3 ? Config.WriteDBSinganlString + ".110" : Config.WriteDBSinganlString + ".112";
            //Tray tray = trayNo == 3 ? TrayBreak1 : TrayBreak2;
            //string trayCodes = trayNo == 3 ? Config.TrayBatteryCodeOne : trayNo == 4 ? Config.TrayBatteryCodeTwo : "";

            string name = string.Empty;// trayNo == 1 ? "拆盘1" : "拆盘2";
            string trayEndBlock = string.Empty;// trayNo == 1 ? Config.WriteDBSinganlString + ".94" : Config.WriteDBSinganlString + ".96";
                                               // trayNo == 1 ? TrayBreak1 : TrayBreak2;
            string trayCodes = string.Empty;

            switch (trayNo)
            {
                case 1:
                    name = "拘束拆盘1";
                    trayEndBlock = "DB151.102";

                    trayCodes = CacheData.TrayBatteryCode1;
                    break;
                default:
                    break;
            }

            //if (trayNo == 1)
            //{
            //    endTrayStatus = 97;
            //}

            if (endTrayStatus == 0)
            {
                if (ConfigData.OfflineMode)
                {
                    endTrayStatus = 100;
                    ShowMsg($"{name}[{trayCodes}]PLC请求出盘,本地模式");
                }
                else
                {
                    //挑选出盘整盘过站
                    //var result = GlobalPara.FMSApi.PassStationAllTray(new PassStationAllTrayRequest() { trayCode = trayCodes, operation = 0, result = 0 });
                    //if (result.code == 200)
                    //{
                    //    var tmpdata = trayNo == 3 ? Tray3BatteryCodes : (trayNo == 4 ? Tray4BatteryCodes : Tray1BatteryCodes);
                    //    foreach (var item in tmpdata)
                    //        GlobalPara.BaseDA.AddCapaSTackH(item);
                    //    tmpdata = GlobalPara.BaseDA.ClearCapaSTackTest(trayNo);
                    //    tmpdata = trayNo == 3 ? Tray3BatteryCodes = tmpdata : (trayNo == 4 ? Tray4BatteryCodes = tmpdata : Tray1BatteryCodes = tmpdata);
                    //    UIDataDisplay(tray, tmpdata);
                    //    WriteConfig(Config);
                    //    endTrayStatus = 100;
                    //}
                    //else
                    //{
                    //    var result1 = GlobalPara.FMSApi.UpdataTrayInfo(new GetTrayStatusWithBatteryRequest() { trayCode = trayCodes });
                    //    endTrayStatus = 99;
                    //    ShowError($"{name}[{trayCodes}]获取MES异常，msg:{result.msg}");
                    //}

                    //var tmpdata = trayNo == 3 ? Tray3BatteryCodes : (trayNo == 4 ? Tray4BatteryCodes : Tray1BatteryCodes);
                    //foreach (var item in tmpdata)
                    //    GlobalPara.BaseDA.AddCapaSTackH(item);
                    var tmpdata =new ObservableCollection<wcs_capacitystacking_test>( GlobalPara.BaseDA.ClearCapaSTackTest(trayNo, ConfigData.ChannelCount));
                    tmpdata = trayNo == 3 ? CacheData.Tray3BatteryCodes = tmpdata : (trayNo == 2 ? CacheData.Tray2BatteryCodes = tmpdata : CacheData.Tray1BatteryCodes = tmpdata);
                    UIDataDisplay(trayNo, tmpdata);
                    WriteCache();
                    endTrayStatus = 100;
                }
            }

            //整盘解绑
            if (endTrayStatus == 97)
            {

                //var updateResult = GlobalPara.FMSApi.UpdataTrayInfo(new GetTrayStatusWithBatteryRequest() { trayCode = trayCodes }); //修改异常盘
                ShowMsg($"{name}[{trayCodes}]为异常盘");
                endTrayStatus = 98;

            }

            if (endTrayStatus == 98)
            {

                if (commPLC.Write(new WriteFormat { Address = trayEndBlock, Value = 3 }).IsSuccess)
                {
                    ShowMsg($"{name}[{trayCodes}]PLC请求上位机异常排出指令回复成功");

                }
                else
                {
                    ShowError($"{name}[{trayCodes}]PLC请求上位机异常排出指令回复失败");

                }
            }
            if (endTrayStatus == 99)
            {
                if (commPLC.Write(new WriteFormat { Address = trayEndBlock, Value = 3 }).IsSuccess)
                {
                    ShowMsg($"{name}[{trayCodes}]上位机回复PLC异常排出，发送PLC指令成功");

                }
                else
                {
                    ShowError($"{name}[{trayCodes}上位机回复PLC异常排出，发送PLC指令失败");

                }
            }
            if (endTrayStatus == 100)
            {
                string trayCode = trayCodes;
                if (commPLC.Write(new WriteFormat { Address = trayEndBlock, Value = 1 }).IsSuccess)
                {
                    var str = trayNo == 3 ? CacheData.TrayBatteryCode3 = "" : (trayNo == 2 ? CacheData.TrayBatteryCode2 = "" : CacheData.TrayBatteryCode1 = "");

                    WriteCache();
                    ShowMsg($"{name}[{trayCode}]允许出盘，发送PLC指令成功");

                }
                else
                {
                    ShowError($"{name}[{trayCode}]允许出盘，发送PLC指令失败");

                }
            }


        }
        public bool PLCWrite(string address, object value, AddressType typeCode = AddressType.Int16)
        {
            var result = PLCWrite(new WriteFormat { Address = address, Value = value, TypeCode = typeCode });
            return result;
        }
        public bool PLCWrite(WriteFormat model)
        {
            var result = commPLC.Write(model);
            ShowMsg($"{model.Address}写入:{model.Value.ToString()}");
            return result.IsSuccess;
        }
        #endregion


        #endregion
        #region UI事件 

        /// <summary>
        /// 夹爪清除
        /// </summary>
        /// <param name="sender"></param>
        /// <param name="e"></param>
        private void ClearBattCode(object sender, RoutedEventArgs e)
        {
            var num = ConfigData.ClawCount;
            if (num == 0)
            {
                //遍历全部元素清空
                for (int i = 0; i < CacheData.ClawBatteryCodes.Count; i++)
                {
                    CacheData.ClawBatteryCodes[i].BatteryCode = "";
                    CacheData.ClawBatteryCodes[i].Result = "0";
                }
                //ClawBatteryCodes[0] = "";
                //Config.ClawBatteryCodeStatus[0]  = 0;

                WriteCache();
                ShowMsg($"成功清除夹爪全部电芯条码");
            }
            else
            {
                if (CacheData.ClawBatteryCodes[num - 1].BatteryCode == "")
                {
                    GlobalPara.ShowSnackbar("提示", "该电芯条码已清除", true);
                    return;
                }
                CacheData.ClawBatteryCodes[num - 1].BatteryCode = "";
                CacheData.ClawBatteryCodes[num - 1].Result = "0";

                WriteCache();
                ShowMsg($"清除了夹爪中第{num}个电芯条码");
            }
        }

        #endregion

    }

}
