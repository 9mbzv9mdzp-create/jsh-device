using Communication;
using Communication.Base;
using Communication.Configs;
using Confluent.Kafka;
using DataBase.Entity;
using DocumentFormat.OpenXml;
using JSH.Device.Caches;
using JSH.Device.Configs;
using JSH.Device.SysEventArgs;
using JSH.Device.Tools.Helper.Models;
using JSH.Device.Tools.Kafka;
using JSH.Device.Tools.ScannerBase;
using JSH.Device.View.InternalView;
using JSH.Device.ViewModel;
using System;
using System.Collections.Generic;
using System.Collections.ObjectModel;
using System.ComponentModel;
using System.IO;
using System.Linq;
using System.Runtime.CompilerServices;
using System.Text;
using System.Threading;
using System.Threading.Tasks;
using System.Web.Caching;
using System.Windows;
using System.Windows.Controls;
using Utility;
using Utility.Event;
using Utility.Extensions;
using Wpf.Ui.Controls;
using static JSH.Device.View.HandleOVCView;
using ConfigBase = JSH.Device.Configs.ConfigBase;
using MenuItem = System.Windows.Controls.MenuItem;

namespace JSH.Device.Controls
{
    /// <summary>
    /// 自动注入单例
    /// </summary>
    public interface IAutoInjectInstance
    {

    }
    /// <summary>
    /// 自动注入实例
    /// </summary>
    public interface IAutoInjectTransient
    {

    }
    public class SignalItem : ViewModelBase
    {
        public SignalItem()
        {

            GlobalPara.LanguageManager.PropertyChanged += (s, e) =>
            {
                if (!string.IsNullOrWhiteSpace(key))
                    Title = key;
            };
        }
        private string key;
        private string title;
        private SymbolRegular symbol;
        private int status;
        private string svalue;
        public int Id { get; set; }
        public string Title
        {
            get => title; set
            {
                var temp = GlobalPara.LanguageManager[value];
                if (!string.IsNullOrEmpty(temp))
                {
                    key = value;
                    value = temp;
                }
                SetProperty(ref title, value);
            }
        }
        public SymbolRegular Symbol { get => symbol; set => SetProperty(ref symbol, value); }
        public string Value { get => svalue; set => SetProperty(ref svalue, value); }
        /// <summary>
        /// 1为OK 其他为灰色
        /// </summary>
        public int Status { get => status; set => SetProperty(ref status, value); }
        /// <summary>
        /// 1 PC->PLC
        /// 2 PLC-PC
        /// </summary>
        public int SignalType { get; set; }
    }
    /// <summary>
    /// 单机需要继承这个
    /// </summary>

    public abstract class DeviceControl : VMControl
    {

        private bool isFirstLoad = true;

        public DeviceControl() : base()
        {
            if (InDesignMode) return;
          
            Loaded += (s, e) =>
            {
                return;
                if (!isFirstLoad)
                    return;
                isFirstLoad = false;
                if (DeviceCache != null)
                {
                    CachePath = $"{Directory.GetCurrentDirectory()}\\{DeviceCache.GetType().Name}.json";

                    
                    if (this.Content is Grid grid)
                    {
                        var contextMenu = new ContextMenu();
                        this.PropertyChanged += (pcs, pce) =>
                        {
                            if (pce.PropertyName == nameof(IsRunning))
                            {
                                contextMenu.IsEnabled = !IsRunning;
                            }
                        };
                        var menuItem1 = new MenuItem { Header = "打开缓存数据" };
                        var menuItem2 = new MenuItem { Header = "编辑缓存数据" };
                      
                        menuItem1.Click += (ms, me) =>
                        {
                            CacheDataView cacheDataView = new CacheDataView();
                            cacheDataView.Data = new CacheDataViewData()
                            {
                                Cache = JsonHelper.ReadJson(CachePath,DeviceCache.GetType()) as CacheBase,
                                Path = CachePath,
                                CanSave = false
                            }; 
                            cacheDataView.ShowDialog();
                
                        };
                        menuItem2.Click += (ms, me) =>
                        {
                            CacheDataView cacheDataView = new CacheDataView();
                            cacheDataView.Data = new CacheDataViewData()
                            {
                                Cache = JsonHelper.ReadJson(CachePath, DeviceCache.GetType()) as CacheBase,
                                Path = CachePath,
                                CanSave = true
                            };
                            cacheDataView.ShowDialog();
                        };
                        contextMenu.Items.Add(menuItem1);
                        contextMenu.Items.Add(menuItem2);
                        grid.ContextMenu = contextMenu;
                    }
                }
                new Thread(() =>
                {
                    while (true)
                    {
                        try
                        {
                            BackWork();
                            Thread.Sleep(5000);
                        }
                        catch (SqlSugar.SqlSugarException) { }
                        catch (Exception ex)
                        {
                            ShowError($"数据处理错误:{ex.GetExceptionString()}");
                            Thread.Sleep(5000);
                        }

                    }
                }).Start();
                Task.Run(async () =>
                {

                    while (true)
                    {
                        try
                        {
                            BackWorkT();
                            await Task.Delay(1000);
                        }
                        catch (SqlSugar.SqlSugarException) { }
                        catch (Exception ex)
                        {
                            ShowError($"温度读取错误:{ex.GetExceptionString()}");
                            await Task.Delay(5000);
                        }

                    }
                });
                Task.Run(async () =>
                {
                    while (true)
                    {
                        try
                        {
                            UploadWCS();
                            await Task.Delay(3000);
                        }
                        catch (Exception ex)
                        {
                            ShowError($"上传WCS数据处理错误:{ex.GetExceptionString()}");
                            await Task.Delay(5000);
                        }
                    }
                });
                Task.Run(async () =>
                {
                    while (true)
                    {
                        try
                        {
                            BackWorkYield();
                            await Task.Delay(5000);
                        }
                        catch (Exception ex)
                        {
                            ShowError($"读取数据优率处理错误:{ex.GetExceptionString()}");
                            await Task.Delay(5000);
                        }
                    }
                });
                 
                GlobalPara.EventManager.Subscribe(OnConfigChangedEventArgs.EventID, OnEvnet);
                GlobalPara.EventManager.Subscribe(OnOCVLoopImpSelfCheckEventArgs.EventID, OnEvnet);

            };
         
        }

   



        #region 自检 启动 停止 清理
        private bool isRunning;
        /*
         
         这个区域内的内容都基本是固定！
         */
        public bool IsRunning { get => isRunning; set { isRunning = value; OnPropertyChanged(); } }
        protected CancellationTokenSource CTS { get; set; } = new CancellationTokenSource();

        public Shifts CurrentShift
        {
            get => currentShift; set { SetProperty(ref currentShift, value);

                 CurrentShiftStr = value.ToString();
                ShiftStr = value.ToString();
            }
        }

        public string CurrentShiftStr
        {
            get => currentShiftStr;
            set 
            {
                var temp = GlobalPara.LanguageManager[value];
                if (!string.IsNullOrEmpty(temp))
                {
                    value = temp;
                }
                currentShiftStr = value;
                SetProperty(ref currentShiftStr, value);
            }
        }
        public string ShiftStr
        {
            get => shiftStr;
            set
            {
                var temp = GlobalPara.LanguageManager[value];
                if (!string.IsNullOrEmpty(temp))
                {
                    value = temp;
                }
                SetProperty(ref shiftStr, value);
            }
        }
        public int DeviceId { get => deviceId; set => SetProperty(ref deviceId, value); }
        protected void BtnStop_Click(object sender, RoutedEventArgs e)
        {

            if (!IsRunning)
            {
                return;
            }
            cahceMsg.Clear();
            CTS.Cancel();
            CTS.Dispose();
            IsRunning = false;
            Stop();
        }

        protected void BtnStart_Click(object sender, RoutedEventArgs e)
        {
            if (IsRunning)
            {
                return;
            }
            if (!SelfCheck())
            {
                Stop();
                return;
            }
            recordTime = DateTime.Now;
            CTS = new CancellationTokenSource();
            var token = CTS.Token;
            Task.Run(async () =>
            {
                while (!token.IsCancellationRequested)
                {
                    try
                    {
                        Run();
                        UpdateProductionInfo();
                        ClearProductionH();
                        await Task.Delay(800, token);
                    }
                    catch (SqlSugar.SqlSugarException) { }
                    catch (OperationCanceledException) { }
                    catch (Exception ex)
                    {
                        ShowError($"运行时错误！停止运行\r\n{ex.GetExceptionString()}");
                        Stop();
                        IsRunning = false;
                        break;
                    }

                }
            }, token);
            IsRunning = true;
        }


        #endregion
        private int deviceId;
        /*信号点*/
        private ObservableCollection<SignalItem> pCtoPLC;
        private ObservableCollection<SignalItem> pLCtoPC;
        private ObservableCollection<SignalItem> systemToPC;
        private double runDuration;
        private DateTime recordTime;
        private double goodCount;
        private double badCount;
        private double pPM;
        private int lastDayCount;
        private Shifts currentShift;
        private ObservableCollection<AlarmData> alarmStr = new ObservableCollection<AlarmData>();
        private bool plcInAlarm;
        /// <summary>
        /// PC写入PLC数据点
        /// </summary>
        public virtual ObservableCollection<SignalItem> PCtoPLC { get => pCtoPLC; set => SetProperty(ref pCtoPLC, value); }
        /// <summary>
        /// PLC给PC数据点
        /// </summary>
        public virtual ObservableCollection<SignalItem> PLCtoPC { get => pLCtoPC; set => SetProperty(ref pLCtoPC, value); }
        /// <summary>
        /// 其他系统跟PC连接
        /// </summary>
        public virtual ObservableCollection<SignalItem> SystemToPC { get => systemToPC; set => SetProperty(ref systemToPC, value); }
        public ObservableCollection<AlarmData> AlarmStr { get => alarmStr; set => SetProperty(ref alarmStr, value); }
        public abstract string ConfigPath { get; }

        public string CachePath { get; private set; }

        /// <summary>
        /// 继承的单机需要重写这个
        /// <code>
        /// 
        ///  public override CacheBase DeviceCache => prCache;
        ///  
        ///  private PalletRobotCache prCache;
        ///      
        /// </code>
        /// </summary>
        public virtual CacheBase DeviceCache { get; }
        /// <summary>
        /// 运行时间
        /// </summary>
        public double RunDuration { get => runDuration; set => SetProperty(ref runDuration, value); }
        public double PPM { get => pPM; set => SetProperty(ref pPM, value); }
        public double GoodCount { get => goodCount; set => SetProperty(ref goodCount, value); }
        public double BadCount { get => badCount; set => SetProperty(ref badCount, value); }
        public int LastDayCount { get => lastDayCount; set => SetProperty(ref lastDayCount, value); }
        public bool PlcInAlarm { get => plcInAlarm; set => SetProperty(ref plcInAlarm, value); }
        protected abstract bool SelfCheck();
        protected abstract bool Stop();

        /// <summary>
        /// 只管实现主要逻辑，线程已经开好了
        /// </summary>
        protected abstract void Run();
        #region 设备连接
        protected Result<T> ConnectTarget<T>(Communication.Configs.ConfigBase configBase) where T : CommunicationBase, new()
        {
            Result<T> result = new Result<T>();
            try
            {
                var value = Activator.CreateInstance(typeof(T), configBase) as T;
                if (!configBase.Enanble)
                {
                    result.Content = value;
                    result.Message = $"[{configBase.DeviceName}]未启用，连接失败！";
                    result.IsSuccess = true;
                    return result;
                }
                var cntResult = value.Connect();
                result.IsSuccess = value.IsConnected;
                result.Message = $"[{configBase.DeviceName}]连接{value.IsConnected.GetBoolString()},{cntResult.Message}";
                result.Content = value;
                return result;
            }
            catch (Exception ex)
            {
                result.IsSuccess = false;
                result.Message = $"与{configBase.DeviceName}通信出现未知错误,'{ex.Message}'";
                return result;
            }
        }
        protected bool ConnectDevice<T>(ref CommunicationBase comm, Communication.Configs.ConfigBase configBase) where T : CommunicationBase, new()
        {
            var connect = ConnectTarget<T>(configBase);
            if (!connect.IsSuccess)
            {
                ShowMsg($"{connect.Message} ");
                return false;
            }
            ShowMsg($"{connect.Message} ");
            comm = connect.Content;
            return true;
        }
        protected bool ConnectScan<T>(ref BarcodeReader reader, TCPConfig config) where T : BarcodeReader
        {
            reader = Activator.CreateInstance(typeof(T), config) as T;
            if (!reader.Connection(out string msg))
            {
                ShowMsg($"{config}{msg} ");
                return false;
            }
            ShowMsg($"{config}{msg} ");
            return true;
        }
        #endregion
        protected void UpdateProductionInfo()
        {

            {
                var time = Math.Round((DateTime.Now - recordTime).TotalHours, 1);
                var good = GlobalPara.BaseDA.GetProductionCount(DeviceId, 1);
                var bad = GlobalPara.BaseDA.GetProductionCount(DeviceId, 0);
                var ppm = GlobalPara.BaseDA.GetLastMinDevicePPMById(DeviceId, 1);
                PPM = ppm;
                GoodCount = good;
                BadCount = bad;
                RunDuration = time < 0.1 ? 0.1 : time;
            }

        }
        protected void ClearProductionH()
        {
            GlobalPara.BaseDA.ClearProductionAndTestAndAlarmH();
        }
        protected bool FMSHeart()
        {
            try
            {
                var s = GlobalPara.FMSApi.GetHeart();
                if (s.code == 200)
                {
                    return true;
                }
                else
                {
                    return false;
                }
            }
            catch (Exception)
            {
                ShowError($"FMS心跳断开");
                return false;
            }
        }
        #region kfk数据上传

        readonly List<UploadHandle> UploadHandles = new List<UploadHandle>();

        private void OnEvnet(object sender, BaseEventArgs e)
        { 
            //获取所有使用触发上传的配置
            var ubt = UploadHandles.Where(a => a.CsConfig.UploadByTrigger).ToList();
            foreach (var handle in ubt)
            {
                //判断触发的名称 与事件产生的名称一致
                if (!string.IsNullOrWhiteSpace(handle.CsConfig.TriggerName)
                    && handle.CsConfig.TriggerName.Split('_')[1] == e.GetType().FullName)
                { 
                    handle.Send(handle.CsConfig.TopicType, new CcsData()
                    {
                        time = DateTime.Now.ToString("yyyy-MM-dd HH:mm:ss"),
                        site = handle.CsConfig.site,
                        line = handle.CsConfig.line,
                        deviceCode = handle.CsConfig.deviceCode,
                        processCode = handle.CsConfig.processCode,
                        deviceData = GetDeviceData(e)
                    }); 
                }
            } 
        }
        private object GetDeviceData(BaseEventArgs e)
        {
            if(e is OnConfigChangedEventArgs args)
            {
                return args.ConfigData.ToDeviceDataByObject();//这里需要替换成实际需要传给监控系统的配置数据
            }

            else if(e is OnOCVLoopImpSelfCheckEventArgs args2)
            {
                return args2.TestData.ToDeviceDataByObject();//这里需要替换成实际需要传给监控系统的配置数据
            }
            return string.Empty;
        }
        protected void LoadUploadStatus(List<CStatusUploadConfig> configs)
        {
            foreach (var item in UploadHandles)
            {
                item.ShutDown();
            }
            UploadHandles.Clear();
            foreach (var config in configs)
            {
                if (!config.Enable) continue;
                UploadHandle up = new UploadHandle(config);
                up.GetUploadData += Up_GetUploadData;
                //up.Kafka.Log +=  需要的话 这里注册内部日志 打出卡夫卡的日志
                UploadHandles.Add(up);
            }
        }  
        protected virtual CcsData Up_GetUploadData(CStatusUploadConfig type)
        {
            CcsData cd = new CcsData
            {
                time = DateTime.Now.ToString("yyyy-MM-dd HH:mm:ss"),
                site = type.site,
                line = type.line,
                deviceCode = type.deviceCode,
                processCode = type.processCode
            }; 
            return cd;
        }

        #endregion
        /// <summary>
        /// 上传设备信息
        /// </summary>
        /// <param name="data"></param>
        protected void UploadDeviceInfo(DeviceInfo data)
        {
            var s = GlobalPara.WCSApi.UploadUploadDeviceInfo(data);
        }
        /// <summary>
        /// 在报警结束时上传至WCS
        /// </summary>
        /// <param name="data"></param>
        protected void UploadAlarmInfo(wcs_alarm_h data)
        {
            GlobalPara.WCSApi.UploadUploadDeviceAlarm(data);
        }
        /// <summary>
        /// 在扫码时上传信息
        /// </summary>
        /// <param name="data"></param>
        protected void UploadScannData(wcsScannerH data)
        {
            GlobalPara.WCSApi.UploadScanHistory(data);
        }
        protected virtual void UploadWCS()
        {

        }
        /// <summary>
        /// 达到设置时间自动切换班次
        /// </summary>
        protected void AutoSwitchShifts(ConfigBase config)
        {
            var currentTime = new TimeSpan(DateTime.Now.Hour, DateTime.Now.Minute, 0);
            if (CheckInTime(currentTime, config.DayShift, config.DayShiftInsertTime))
            {
                //当前时间和换班设置的时间一致 ，并且已经插入的时间不为空 或 当前日期不和插入日期一致，才进入
                GlobalPara.BaseDA.InsertUploadOutput(config.DayShift.ToString());

                config.CurrentShift = CurrentShift = Shifts.夜班;
                config.DayShiftInsertTime = DateTime.Now.ToString("yyyy-MM-dd");
                WriteConfig(config);
            }
            else if (CheckInTime(currentTime, config.NightShift, config.NightShiftInsertTime))
            {
                GlobalPara.BaseDA.InsertUploadOutput(config.NightShift.ToString());
                config.CurrentShift = CurrentShift = Shifts.白班;
                config.NightShiftInsertTime = DateTime.Now.ToString("yyyy-MM-dd");
                WriteConfig(config);
            }
        }

        protected bool CheckInTime(string current, string startTime, string insterTime)
        {
            if (string.IsNullOrWhiteSpace(current) || string.IsNullOrWhiteSpace(startTime)) return false;
            return current == startTime && (string.IsNullOrWhiteSpace(insterTime) || DateTime.Now.ToString("yyyy-MM-dd") != DateTime.Parse(insterTime).ToString("yyyy-MM-dd"));

        }

        protected bool CheckInTime(TimeSpan? current, TimeSpan? startTime, string insterTime)
        {
            if (current == null || startTime == null) return false;
            return current >= startTime && (string.IsNullOrWhiteSpace(insterTime) || DateTime.Now.ToString("yyyy-MM-dd") != DateTime.Parse(insterTime).ToString("yyyy-MM-dd"));

        } 

        protected void WriteConfig(ConfigBase config)
        {
            JsonHelper.WriteJson(config, ConfigPath);
        }

        protected void WriteCache()
        {
            JsonHelper.WriteJson(DeviceCache, CachePath);
        }

        /// <summary>
        /// 后台线程数据处理线程
        /// 间隔5秒执行一次
        /// </summary>
        protected virtual void BackWork() { }

        /// <summary>
        /// 后台线程读取温度
        /// 间隔1秒执行一次
        /// </summary>
        protected virtual void BackWorkT() { }
        /// <summary>
        /// 后台线程读取优率
        /// 间隔5秒执行一次
        /// </summary>
        protected virtual void BackWorkYield() { }

        #region 读取报警
        private List<wcs_alarm_dic> Alarms;
        private string currentShiftStr;
        private string shiftStr;

        /// <summary>
        /// 读取PLC报警信息
        /// </summary>
        /// <param name="dics"></param>
        /// <param name="commPLC"></param>
        protected void ReadAlarm(List<wcs_alarm_dic> dics, CommunicationBase commPLC)
        {
            if (Alarms == null || Alarms.Count == 0)
            {
                Alarms = dics;
            }

            if (dics == null || dics.Count == 0) { return; }
            ushort bytelength =(ushort)((dics.Count + 7) / 8);
            var reader1 = commPLC.Read(new ReadFormat() { Address = "DB150.64", Length = bytelength, TypeCode = AddressType.Byte });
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
            }
            //foreach (var item in dics)
            //{
            //    var reader = commPLC.Read(new ReadFormat() { Address = item.SignalDB, Length = 1, TypeCode = AddressType.Boolean });
            //    if (!reader.IsSuccess)
            //    {
            //        ShowError(reader.Message);
            //        continue;
            //    }
            //    if ((bool)reader.Result)
            //    {
            //        if (AlarmStr.Where(a => a.ID == item.ID).Count() == 0)
            //        {
            //            App.Current?.Dispatcher.Invoke(() =>
            //            {
            //                AlarmStr.Add(new AlarmData()
            //                {
            //                    AlarmInfo = $"{DateTime.Now:yyyy-MM-dd HH:mm:ss}:{item.AlarmInfo}",
            //                    ID = item.ID,
            //                    AlarmTime = DateTime.Now,
            //                });
            //                //存入数据库
            //                GlobalPara.BaseDA.AlarmStart(item);
            //            });
            //        }
            //    }
            //    else
            //    {
            //        if (AlarmStr.Where(a => a.ID == item.ID).Count() > 0)
            //        {
            //            App.Current?.Dispatcher.Invoke(() =>
            //            {
            //                AlarmStr.Remove(AlarmStr.Where(a => a.ID == item.ID).First());
            //            });
            //            //存入数据库
            //            GlobalPara.BaseDA.AlarmEnd(item);
            //        }
            //    }
            //    PlcInAlarm = AlarmStr.Count > 0;
            //}

            //var groupDB = Alarms.GroupBy(a =>
            //{
            //    var parts = a.SignalDB.Split('.');
            //    return parts.Length > 2 ? $"{parts[0]}.{parts[1]}" : parts[0];
            //}).ToDictionary(g => g.Key, g => g.ToList());

            //foreach (var db in groupDB)
            //{

            //    var reader = commPLC.Read(new ReadFormat() { Address = db.Key, TypeCode = AddressType.Byte });
            //    if (!reader.IsSuccess)
            //    {
            //        ShowError(reader.Message);
            //        continue;
            //    }
            //    byte byteValue = reader.Result.CastTo<byte>(0); 

            //    for (int j = 0; j < db.Value.Count; j++)
            //    {
            //        var alarmInfo = db.Value[j];
            //        bool isAlarm = ((byteValue >> j) & 0x01) == 1;
            //        if (isAlarm)
            //        {
            //            if (AlarmStr.Where(a => a.ID == alarmInfo.ID).Count() == 0)
            //            {
            //                App.Current?.Dispatcher.Invoke(() =>
            //                {
            //                    AlarmStr.Add(new AlarmData()
            //                    {
            //                        AlarmInfo = $"{DateTime.Now:yyyy-MM-dd HH:mm:ss}:{alarmInfo.AlarmInfo}",
            //                        ID = alarmInfo.ID,
            //                        AlarmTime = DateTime.Now,
            //                    });
            //                    //存入数据库
            //                    GlobalPara.BaseDA.AlarmStart(alarmInfo);
            //                });
            //            }
            //        }
            //        else
            //        {
            //            if (AlarmStr.Where(a => a.ID == alarmInfo.ID).Count() > 0)
            //            {
            //                App.Current?.Dispatcher.Invoke(() =>
            //                {
            //                    AlarmStr.Remove(AlarmStr.Where(a => a.ID == alarmInfo.ID).First());
            //                });
            //                //存入数据库
            //                GlobalPara.BaseDA.AlarmEnd(alarmInfo);
            //            }
            //        }
            //    }

            //    PlcInAlarm = AlarmStr.Count > 0;
            //}
        }
        #endregion

    }
    public static class SingalOCExtension
    {
        public static void SetSignalStatus(this ObservableCollection<SignalItem> items, int id, int status)
        {
            var item = items.Where(a => a.Id == id).FirstOrDefault();
            if (item != null)
            {
                item.Status = status == 1 ? 1 : 0;
            }
        }

        public static void SetAllStatus(this ObservableCollection<SignalItem> items, int status)
        {
            foreach (var item in items)
            {
                item.Status = status;
            }
        }
    }
}
