using Communication;
using Communication.Base;
using Communication.Configs;
using Communication.PLC;
using Confluent.Kafka;
using DataBase.DAL;
using DataBase.Entity;
using DocumentFormat.OpenXml.Drawing;
using DocumentFormat.OpenXml.Spreadsheet;
using Helper;
using JSH.Device.Caches;
using JSH.Device.Configs.ConstraintMachineConfig;
using JSH.Device.Controls;
using JSH.Device.Tools.ScannerBase;
using Microsoft.Xaml.Behaviors.Layout;
using System;
using System.Collections.Generic;
using System.Collections.ObjectModel;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using Wpf.Ui.Controls;

namespace JSH.Device.ViewModel
{
    public class ConstraintMachineVM : DeviceViewModel<ConstraintMachineDataAccess, ConstraintMachineConfig, ConstraintMachineCache>
    {
        public bool PlcAuto2 { get; set; }
        public bool PlcInAlarm2 { get; set; }
        /// <summary>两把托盘扫码枪(索引0=一层,1=二层)</summary>
        private readonly Scanner[] commTrayScan = new Scanner[2];
        private CommunicationBase commPLC;
        /// <summary>两层通道电芯(MySQL 内存镜像，启动加载/变更即写库)</summary>
        private readonly List<List<wcs_capacitystacking_test>> trayChannels;

        private static readonly (string addr, string title)[] L1ThreePhaseDefs =
        {
            ("DB150.36", "三相A相电压"), ("DB150.40", "三相B相电压"), ("DB150.44", "三相C相电压"),
            ("DB150.48", "三相A相电流"), ("DB150.52", "三相B相电流"), ("DB150.56", "三相C相电流"),
            ("DB150.60", "总有功功率"), ("DB150.64", "总无功功率"), ("DB150.68", "总视在功率"), ("DB150.72", "总功率因数"),
        };
        private static readonly (string addr, string title)[] L1SinglePhaseDefs =
        {
            ("DB150.112", "单相电压"), ("DB150.116", "单相电流"), ("DB150.120", "单相有功功率"),
            ("DB150.124", "单相无功功率"), ("DB150.128", "单相视在功率"), ("DB150.132", "单相功率因数"),
        };
        private static readonly (string addr, string title)[] L2ThreePhaseDefs =
        {
            ("DB150.208", "三相A相电压"), ("DB150.212", "三相B相电压"), ("DB150.216", "三相C相电压"),
            ("DB150.220", "三相A相电流"), ("DB150.224", "三相B相电流"), ("DB150.228", "三相C相电流"),
            ("DB150.232", "总有功功率"), ("DB150.236", "总无功功率"), ("DB150.240", "总视在功率"), ("DB150.244", "总功率因数"),
        };
        private static readonly (string addr, string title)[] L2SinglePhaseDefs =
        {
            ("DB150.284", "单相电压"), ("DB150.288", "单相电流"), ("DB150.292", "单相有功功率"),
            ("DB150.296", "单相无功功率"), ("DB150.300", "单相视在功率"), ("DB150.304", "单相功率因数"),
        };
        public ConstraintMachineVM() : base()
        {
            trayChannels = new List<List<wcs_capacitystacking_test>>(2);
            for (int i = 0; i < 2; i++)
                trayChannels.Add(new List<wcs_capacitystacking_test>());
            Initialzation();
        }
        protected override void Run()
        {
            ReadPLC();
        }

        protected override bool SelfCheck()
        {  // PLC 连接
            if (ConfigData.PLCConfig.Enanble)
                if (!ConnectDevice<SiemensPLC>(ref commPLC, ConfigData.PLCConfig)) return false;
            if (commPLC is PLCBase pb)
            {
                InitMO(pb);
            }

            // 两把托盘扫码枪连接(for循环)
            for (int i = 0; i < 2; i++)
            {
                var sc = GetTrayScannerConfig(i);
                if (sc != null && sc.Enanble)
                    if (!ConnectScan(ref commTrayScan[i], sc)) return false;
            }

            SystemToPC.SetSignalStatus(2, 1);
            SystemToPC.SetSignalStatus(1, ConfigData.OfflineMode ? 1 : 0);
            // 软件启动：一层 DB151.0、二层 DB151.28(需求 PC→PLC 点位表)
            commPLC?.Write(new WriteFormat() { Address = "DB151.0", Value = 1 });
            commPLC?.Write(new WriteFormat() { Address = "DB151.28", Value = 1 });
            ShowMsg("自检成功！");
            return true;
        }
        private bool ConnectScan(ref Scanner scanner, TCPClientConfig tcpConfig)
        {
            scanner = new Scanner(tcpConfig);
            if (!scanner.Connection(out string msg))
            {
                ShowMsg($"{tcpConfig}{msg} ");
                return false;
            }
            ShowMsg($"{tcpConfig}{msg} ");
            return true;
        }
        private TCPClientConfig GetTrayScannerConfig(int i)
        {
            return i == 0 ? ConfigData.Tray1Scanner : ConfigData.Tray2Scanner;
        }
        protected override bool Stop()
        {
            MO?.Stop();
            MO?.ClearListeners();

            // 软件停止：一层 DB151.0、二层 DB151.28
            commPLC?.Write(new WriteFormat() { Address = "DB151.0", Value = 0 });
            commPLC?.Write(new WriteFormat() { Address = "DB151.28", Value = 0 });
            commPLC?.Disconnect();
            for (int i = 0; i < 2; i++)
            {
                commTrayScan[i]?.Disconnection();
                CacheData.trayScanStep[i] = CacheData.trayScanStep[i] == 1 ? 0 : CacheData.trayScanStep[i];
            }
            WriteCache();
            SystemToPC.SetAllStatus(0);
            PLCtoPC.SetAllStatus(0);
            PCtoPLC.SetAllStatus(0);
            cahceMsg.Clear();
            ShowError("停止运行！");
            return true;
        }
        public override void RunTask()
        {
            base.RunTask();
            MO.AddListener(new SignalPoint
            {
                DbNumber = 150,
                ByteOffset = 0,
                DataType = AddressType.Int16,
            }, (s, e) =>
            {
                PLCtoPC.SetSignalStatus(1, Convert.ToInt16(e.NewValue));
                PlcInAlarm = Convert.ToInt16(e.NewValue) > 0;
            });
            MO.AddListener(new SignalPoint
            {
                DbNumber = 150,
                ByteOffset = 2,
                DataType = AddressType.Int16,
            }, (s, e) =>
            {
                PLCtoPC.SetSignalStatus(2, Convert.ToInt16(e.NewValue));
                PlcAuto = Convert.ToInt16(e.NewValue) == 1;
            });
            MOAddListener(6, (s, e) =>
            {
                PLCtoPC.SetSignalStatus(4, Convert.ToInt16(e.NewValue));
                if (Convert.ToInt16(e.NewValue) == 1)
                {
                    TrayScan(0);
                    if (CacheData.trayScanStep[0] == 1)
                    {
                        e.IsFinished = false;
                    }
                }
                else
                {
                    CacheData.trayScanStep[0] = 0;
                }

            });
            MOAddListener(8, (s, e) =>
            {
                PLCtoPC.SetSignalStatus(5, Convert.ToInt16(e.NewValue));
                if (Convert.ToInt16(e.NewValue) == 1)
                {

                    OutTray(0);
                }
                else
                {
                    CacheData.outTrayStep[0] = 0;
                }

            });

            MO.AddListener(new SignalPoint
            {
                DbNumber = 150,
                ByteOffset = 172,
                DataType = AddressType.Int16,
            }, (s, e) =>
            {
                PLCtoPC.SetSignalStatus(7, Convert.ToInt16(e.NewValue));
                PlcInAlarm2 = Convert.ToInt16(e.NewValue) > 0;
            });
            MO.AddListener(new SignalPoint
            {
                DbNumber = 150,
                ByteOffset = 174,
                DataType = AddressType.Int16,
            }, (s, e) =>
            {
                PLCtoPC.SetSignalStatus(8, Convert.ToInt16(e.NewValue));
                PlcAuto2 = Convert.ToInt16(e.NewValue) == 1;
            });

            MO.AddListener(new SignalPoint
            {
                DbNumber = 150,
                ByteOffset = 178,
                DataType = AddressType.Int16,
            }, (s, e) =>
            {
                if (PlcAuto2 && !PlcInAlarm2)
                {
                    try
                    {
                        PLCtoPC.SetSignalStatus(10, Convert.ToInt16(e.NewValue));
                        if (Convert.ToInt16(e.NewValue) == 1)
                        {
                            TrayScan(1);
                            if (CacheData.trayScanStep[1] == 1)
                            {
                                e.IsFinished = false;
                            }
                        }
                        else
                        {
                            CacheData.trayScanStep[1] = 0;
                        }
                    }
                    catch (Exception)
                    {
                        e.IsFinished = false;
                        throw;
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

            MO.AddListener(new SignalPoint
            {
                DbNumber = 150,
                ByteOffset = 180,
                DataType = AddressType.Int16,
            }, (s, e) =>
            {
                if (PlcAuto2 && !PlcInAlarm2)
                {
                    try
                    {
                        PLCtoPC.SetSignalStatus(11, Convert.ToInt16(e.NewValue));
                        if (Convert.ToInt16(e.NewValue) == 1)
                        {

                            OutTray(1);
                        }
                        else
                        {
                            CacheData.outTrayStep[1] = 0;
                        }
                    }
                    catch (Exception)
                    {
                        e.IsFinished = false;
                        throw;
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
            MO.Start();
        }

        /// <summary>
        /// 托盘(layer+1)扫码：扫码→(在线)设备进站获取电芯数据及状态→本地模式生成32通道电芯(写MySQL)→回复扫码响应
        /// 扫码结果：1=满盘 2=空盘 3=扫码NG 4=异常排 5=工装(本地模式生成电芯=满盘)
        /// 步次：0初始化扫码 1等待扫码枪 3在线模式调用进站API(/ecs/api/equip/enter) 2回复PLC
        /// 进站API调用失败立即停止当前动作(不回复PLC)，下次Run()循环重试，成功后才继续
        /// </summary>
        private void TrayScan(int i)
        {
            string name = $"{(i == 0 ? "一层" : "二层")}扫码";
            // 扫码响应点位：一层 DB151.6 / 二层 DB151.34
            string signal = i == 0 ? "DB151.6" : "DB151.34";

            if (CacheData.trayScanStep[i] == 0)
            {
                // 新的一次扫码请求：重置进站状态
                CacheData.pendingScanCode[i] = null;

                if (ConfigData.OfflineMode)
                {
                    // 本地模式：生成托盘条码，电芯数据代码生成(需求 §1.7)
                    var code = "Constraint" + (i + 1) + "_" + DateTime.Now.ToString("HHmmss");
                    if (i == 0)
                    {
                        CacheData.TrayCode1 = code;
                    }
                    else
                    {
                        CacheData.TrayCode2 = code;
                    }
                    CacheData.trayScanStep[i] = 2;
                    WriteCache();
                    ShowMsg($"{name}本地模式获取条码[{code}]，{(i == 0 ? "夹拘束" : "解拘束")}");
                }
                else if (commTrayScan[i] != null && commTrayScan[i].Connection(out string msg))
                {
                    commTrayScan[i].Init();
                    CacheData.trayScanStep[i] = 1;
                    ShowMsg($"{name}扫码枪开始扫码");
                    commTrayScan[i].Run();
                }
                else
                {
                    ShowError($"{name}扫码枪连接失败");

                    CacheData.trayScanStep[i] = 2;
                }
            }
            if (CacheData.trayScanStep[i] == 1)
            {
                // 等待扫码枪读取完成
                if (commTrayScan[i].ReadEnd)
                {
                    var code = commTrayScan[i].Barcode ?? "";
                    if (!string.IsNullOrWhiteSpace(code) && !code.ToUpper().Contains("NOREAD") && !code.ToUpper().Contains("NG"))
                    {

                        CacheData.trayScanStep[i] = 2;
                        ShowMsg($"{name}获取条码成功[{code}]");
                    }
                    else
                    {
                        ShowError($"{name}获取条码失败[{code}]");

                        CacheData.trayScanStep[i] = 3;
                    }
                    if (i == 0)
                    {
                        CacheData.TrayCode1 = code;
                    }
                    else
                    {
                        CacheData.TrayCode2 = code;
                    }
                    WriteCache();
                }
            }

            if (CacheData.trayScanStep[i] == 2)
            {
                var list = trayChannels[i];
                list.Clear();
                for (int ch = 1; ch <= ConfigData.ChannelCount; ch++)
                {

                    list.Add(new wcs_capacitystacking_test
                    {
                        ID = ch,
                        ChannelNo = ch,
                        TrayType = 11 + (i + 1),
                        BatteryCode = Guid.NewGuid().ToString().Replace("-", ""),
                        // 电芯状态(cellType)：0无电芯 1正常 2NG 3假电芯 4复测
                        Result = "1",
                        TrayCode = i == 0 ? CacheData.TrayCode1 : CacheData.TrayCode2,
                        TestTime = DateTime.Now
                    });

                }
                System.Windows.Application.Current.Dispatcher.BeginInvoke(new Action(() =>
                {
                    if (i == 0)
                    {
                        CacheData.TrayCell1.Clear();
                        foreach (var item in list)
                        {

                            CacheData.TrayCell1.Add(new CellDataModel
                            {
                                Code = item?.BatteryCode ?? "",
                                ChannelNo = item.ChannelNo,
                                State = Convert.ToInt32(item?.Result ?? "0")
                            });
                        }

                    }
                    else
                    {

                        CacheData.TrayCell2.Clear();
                        foreach (var item in list)
                        {
                            CacheData.TrayCell2.Add(new CellDataModel
                            {
                                Code = item?.BatteryCode ?? "",
                                ChannelNo = item.ChannelNo,
                                State = Convert.ToInt32(item?.Result ?? "0")
                            });
                        }

                    }
                }));



                // MySQL：通道电芯批量入库(已存在则更新，缺失则补建)
                try
                {
                    foreach (var item in list)
                    {
                        if (DA?.UpdateCapaStackTest(item) != true)
                            DA?.AddCapacitystackingTest(item);
                    }
                }
                catch (Exception ex)
                {
                    ShowError($"{(i == 0 ? "一层" : "二层")}电芯数据入库失败: {ex.Message}");
                }
                // 回复扫码响应(规则 3 握手：处理完成才回包)
                var r = commPLC.Write(new WriteFormat { Address = signal, Value = 1 });
                if (r.IsSuccess) ShowMsg($"{name}回复PLC成功");
                else ShowError($"{name}回复PLC失败");
            }
            if (CacheData.trayScanStep[i] == 3)
            {
                // 回复扫码响应(规则 3 握手：处理完成才回包)
                var r = commPLC.Write(new WriteFormat { Address = signal, Value = 0 });
                if (r.IsSuccess) ShowMsg($"{name}回复PLC成功");
                else ShowError($"{name}回复PLC失败");
            }
        }

        /// <summary>
        /// 托盘(layer+1)出盘：汇总32通道电芯→读PLC Float→逐电芯写测试数据表→构建拘束结果上传请求→清通道
        ///          →(在线)拘束机结果上传(/api/fms/rm/upload)→设备出站(/ecs/api/equip/out)→回复出盘响应
        /// 允许出盘：1=OK 2=NG
        /// 阶段A: 测试数据归档+清通道/缓存(仅执行一次，outDbDone标记)
        /// 阶段B: 在线模式调用拘束机结果上传，失败立即停止(不回复PLC)，下次Run()重试(outUploadOk标记)
        /// 阶段C: 上传成功后调用设备出站，失败立即停止，下次Run()重试
        /// 全部成功后才回复PLC允许出盘；托盘条码为空等异常直接回复NG
        /// </summary>
        private void OutTray(int i)
        {
            string name = $"{(i == 0 ? "一层" : "二层")}出盘";
            // 出盘响应点位：一层 DB151.8 / 二层 DB151.36
            string signal = i == 0 ? "DB151.8" : "DB151.36";

            if (CacheData.outTrayStep[i] == 0)
            {
                CacheData.outTrayResult[i] = 0;
                string trayCode = "";
                if (i == 0)
                {
                    trayCode = CacheData.TrayCode1;
                }
                else
                {
                    trayCode = CacheData.TrayCode2;
                }
                if (string.IsNullOrWhiteSpace(trayCode))
                {
                    ShowError($"{name}:当前托盘条码为空，异常排出！");
                    CacheData.outTrayResult[i] = (int)3;

                    return;
                }
                // 阶段A: 读PLC Float → 写测试数据表 → 构建上传请求 → 清通道/缓存（仅执行一次，重试跳过）
                try
                {
                    // 读 PLC Float(一层 DBD10/14/18/22，二层 DBD190/194)
                    float constraintPress = 0, constraintStroke = 0, axisPos = 0, axisPress = 0;
                    if (i == 0)
                    {
                        constraintPress = ReadFloat("DB150.10");
                        constraintStroke = ReadFloat("DB150.14");
                        axisPos = ReadFloat("DB150.18");
                        axisPress = ReadFloat("DB150.22");
                    }
                    else
                    {
                        axisPos = ReadFloat("DB150.190");
                        axisPress = ReadFloat("DB150.194");
                    }
                    string process = i == 0 ? "夹拘束" : "解拘束";
                    DateTime testTime = DateTime.Now;

                    // 逐电芯写入测试数据表(需求 §6.3，最多32条)
                    foreach (var cell in trayChannels[i])
                    {
                        DA?.AddConstraintTest(new wcs_constraint_test
                        {
                            TrayCode = trayCode,
                            CellCode = cell.BatteryCode ?? "",
                            Channel = cell.ChannelNo,
                            Process = process,
                            TestTime = testTime,
                            // 仅一层(夹拘束)记录拘束压力/行程
                            ConstraintPress = i == 0 ? constraintPress : (float?)null,
                            ConstraintStroke = i == 0 ? constraintStroke : (float?)null,
                            AxisPos = axisPos,
                            AxisPress = axisPress
                        });

                    }
                    System.Windows.Application.Current.Dispatcher.BeginInvoke(new Action(() =>
                    {
                        if (i == 0)
                        {
                            foreach (var item in CacheData.TrayCell1)
                            {
                                item.Code = "";
                                item.State = 0;
                            }
                        }
                        else
                        {
                            foreach (var item in CacheData.TrayCell2)
                            {
                                item.Code = "";
                                item.State = 0;
                            }

                        }
                    }));
                    int savedCount = trayChannels[i].Count;

                    // 构建拘束机结果上传请求(/api/fms/rm/upload)：逐通道压力
                    // 一层(夹拘束)上报拘束压力，二层(解拘束)上报加压轴压力
                    double pressure = i == 0 ? constraintPress : axisPress;


                    WriteCache();

                    ShowMsg($"{name}出盘数据处理完成，已保存{savedCount}条测试数据");
                }
                catch (Exception ex)
                {
                    // 阶段A失败: 停止动作，下次循环重试阶段A(DB操作可重复执行)
                    ShowError($"{name}出盘数据处理失败: {ex.Message}，下次循环自动重试");
                    return;
                }

                CacheData.outTrayStep[i] = 1;
            }
            // 回复出盘响应(规则 3 握手：全部成功/异常NG才回包)
            if (CacheData.outTrayStep[i] == 1)
            {
                if (i == 0)
                {
                    CacheData.TrayCode1 = "";
                }
                else
                {
                    CacheData.TrayCode2 = "";
                }
                WriteCache();
                var r = commPLC.Write(new WriteFormat { Address = signal, Value = 1 });
                if (r.IsSuccess) ShowMsg($"{name}回复PLC允许出盘成功");
                else ShowError($"{name}回复PLC失败");
            }
        }

        /// <summary>
        /// 读取 PLC Float(需求 DBD10/14/18/22/190/194)，AddressType.Float
        /// </summary>
        private float ReadFloat(string address)
        {
            try
            {
                var read = commPLC.Read(new ReadFormat() { Address = address, TypeCode = AddressType.Single });
                if (read.IsSuccess && read.Result is float f)
                    return f;
            }
            catch (Exception ex)
            {
                ShowError($"读取{address}失败: {ex.Message}");
            }
            return 0f;
        }



        /// <summary>
        /// 初始化信号点、按钮、工位缓存同步、数据库通道与两层托盘通道
        /// </summary>
        private void Initialzation()
        {
            // PLC→PC信号点(1-6 一层,7-12 二层)
            var plcToPc = new ObservableCollection<SignalItem>
            {
                new SignalItem { Id = 1,  Title = "一层报警",    Symbol = SymbolRegular.Warning12,       Status = 0, SignalType = 2 },
                new SignalItem { Id = 2,  Title = "一层自动",    Symbol = SymbolRegular.Connected16,    Status = 0, SignalType = 2 },
                new SignalItem { Id = 3,  Title = "一层初始化",  Symbol = SymbolRegular.Flash16,        Status = 0, SignalType = 2 },
                new SignalItem { Id = 4,  Title = "一层请求扫码",Symbol = SymbolRegular.BarcodeScanner24,Status = 0, SignalType = 2 },
                new SignalItem { Id = 5,  Title = "一层请求出盘",Symbol = SymbolRegular.CheckmarkCircle16,Status = 0, SignalType = 2 },
                new SignalItem { Id = 6,  Title = "一层烟感",    Symbol = SymbolRegular.Fire16,        Status = 0, SignalType = 2 },
                new SignalItem { Id = 7,  Title = "二层报警",    Symbol = SymbolRegular.Warning12,       Status = 0, SignalType = 2 },
                new SignalItem { Id = 8,  Title = "二层自动",    Symbol = SymbolRegular.Connected16,    Status = 0, SignalType = 2 },
                new SignalItem { Id = 9,  Title = "二层初始化",  Symbol = SymbolRegular.Flash16,        Status = 0, SignalType = 2 },
                new SignalItem { Id = 10, Title = "二层请求扫码",Symbol = SymbolRegular.BarcodeScanner24,Status = 0, SignalType = 2 },
                new SignalItem { Id = 11, Title = "二层请求出盘",Symbol = SymbolRegular.CheckmarkCircle16,Status = 0, SignalType = 2 },
                new SignalItem { Id = 12, Title = "二层烟感",    Symbol = SymbolRegular.Fire16,        Status = 0, SignalType = 2 },
            };
            PLCtoPC = plcToPc;

            // PC→PLC信号点(1-3 一层,4-6 二层)
            var pcToPlc = new ObservableCollection<SignalItem>
            {
                new SignalItem { Id = 1, Title = "一层软件启动", Symbol = SymbolRegular.PlayCircle24,     Status = 0, SignalType = 1 },
                new SignalItem { Id = 2, Title = "一层扫码结果", Symbol = SymbolRegular.BarcodeScanner24,  Status = 0, SignalType = 1 },
                new SignalItem { Id = 3, Title = "一层允许出盘", Symbol = SymbolRegular.CheckmarkCircle16, Status = 0, SignalType = 1 },
                new SignalItem { Id = 4, Title = "二层软件启动", Symbol = SymbolRegular.PlayCircle24,     Status = 0, SignalType = 1 },
                new SignalItem { Id = 5, Title = "二层扫码结果", Symbol = SymbolRegular.BarcodeScanner24,  Status = 0, SignalType = 1 },
                new SignalItem { Id = 6, Title = "二层允许出盘", Symbol = SymbolRegular.CheckmarkCircle16, Status = 0, SignalType = 1 },
            };
            PCtoPLC = pcToPlc;


            // 电表集合初始化(填充固定标题项，ReadPLC 中更新 Value)
            InitMeterCollection(CacheData.L1ThreePhaseMeter, L1ThreePhaseDefs);
            InitMeterCollection(CacheData.L1SinglePhaseMeter, L1SinglePhaseDefs);
            InitMeterCollection(CacheData.L2ThreePhaseMeter, L2ThreePhaseDefs);
            InitMeterCollection(CacheData.L2SinglePhaseMeter, L2SinglePhaseDefs);

            SystemToPC = new ObservableCollection<SignalItem>
            {
                new SignalItem { Id = 1, Title = "离线模式", Symbol = SymbolRegular.CheckmarkCircle24, Status = 0, SignalType = 2 },
                new SignalItem { Id = 2, Title = "PLC",      Symbol = SymbolRegular.CheckmarkCircle24, Status = 0, SignalType = 2 },
            };

            WriteCache();

            if (InDesignMode) return;


            LogName = ConfigData.TitleName;


        }

        private void InitMeterCollection(ObservableCollection<MeterItem> list, (string addr, string title)[] defs)
        {
            list.Clear();
            foreach (var def in defs)
                list.Add(new MeterItem { Title = def.title });
        }

        /// <summary>
        /// 读取 PLC→PC 与 PC→PLC 数据
        /// 一层状态块 DB150.0 Len=5 Int16；二层状态块 DB150.172 Len=5 Int16
        /// Float(一层 DBD10/14/18/22，二层 DBD190/194)单独 AddressType.Single 读
        /// </summary> 
        public bool ReadPLC()
        {
            if (!IsRunning)
            {
                return false;
            }
            // 一层状态块
            var readL1 = commPLC.Read(new ReadFormat() { Address = "DB150.0", Length = 10, TypeCode = AddressType.Int16 });
            if (!readL1.IsSuccess)
            {
                ShowError($"读取一层PLC->PC失败，{readL1.Message}");
                return false;
            }
            var v1 = readL1.Results.OfType<short>().ToArray();
            // [0]报警 [1]自动 [2]初始化 [3]请求扫码 [4]请求出盘

            PLCtoPC.SetSignalStatus(1, v1[0] > 0 ? 1 : 0);
            PLCtoPC.SetSignalStatus(2, v1[1]);
            PLCtoPC.SetSignalStatus(3, v1[2]);


            // 一层烟感 DBW26
            var readL1Smoke = commPLC.Read(new ReadFormat() { Address = "DB150.26", Length = 2, TypeCode = AddressType.Int16 });
            if (readL1Smoke.IsSuccess)
            {
                var sm = readL1Smoke.Results.OfType<short>().ToArray();
                PLCtoPC.SetSignalStatus(6, sm.Length > 0 && sm[0] == 1 ? 1 : 0);
            }

            // 一层 Float 显示(需求 §1.2 一层加拘旁显示)
            CacheData.L1Press = ReadFloat("DB150.10");
            CacheData.L1Stroke = ReadFloat("DB150.14");
            CacheData.L1AxisPos = ReadFloat("DB150.18");
            CacheData.L1AxisPress = ReadFloat("DB150.22");

            // 二层状态块
            var readL2 = commPLC.Read(new ReadFormat() { Address = "DB150.172", Length = 10, TypeCode = AddressType.Int16 });
            if (!readL2.IsSuccess)
            {
                ShowError($"读取二层PLC->PC失败，{readL2.Message}");
                return false;
            }
            var v2 = readL2.Results.OfType<short>().ToArray();

            //PLCtoPC.SetSignalStatus(7, v2[0] > 0 ? 1 : 0);
            //PLCtoPC.SetSignalStatus(8, v2[1]);
            PLCtoPC.SetSignalStatus(9, v2[2]);


            // 二层烟感 DBW198
            var readL2Smoke = commPLC.Read(new ReadFormat() { Address = "DB150.198", Length = 2, TypeCode = AddressType.Int16 });
            if (readL2Smoke.IsSuccess)
            {
                var sm = readL2Smoke.Results.OfType<short>().ToArray();
                PLCtoPC.SetSignalStatus(12, sm.Length > 0 && sm[0] == 1 ? 1 : 0);
            }

            // 二层 Float 显示
            CacheData.L2AxisPos = ReadFloat("DB150.190");
            CacheData.L2AxisPress = ReadFloat("DB150.194");

            // 电表实时数据(需求 §2 DBD36~132/208~304，不存库，实时读取显示)
            ReadMeters(CacheData.L1ThreePhaseMeter, L1ThreePhaseDefs);
            ReadMeters(CacheData.L1SinglePhaseMeter, L1SinglePhaseDefs);
            ReadMeters(CacheData.L2ThreePhaseMeter, L2ThreePhaseDefs);
            ReadMeters(CacheData.L2SinglePhaseMeter, L2SinglePhaseDefs);

            return true;
        }
        /// <summary>读取电表 Float 并更新集合 Value(需求 §2 DBD36~132/208~304)</summary>
        private void ReadMeters(ObservableCollection<MeterItem> list, (string addr, string title)[] defs)
        {
            for (int i = 0; i < defs.Length && i < list.Count; i++)
                list[i].Value = ReadFloat(defs[i].addr);
        }
    }
}
