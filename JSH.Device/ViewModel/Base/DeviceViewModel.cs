using Communication;
using Communication.Base;
using Communication.Configs;
using Communication.PLC;
using ControlzEx.Standard;
using DataBase.DAL;
using DataBase.Entity;
using JSH.Device.Caches;
using JSH.Device.Configs;
using JSH.Device.Controls;
using JSH.Device.Tools.ScannerBase;
using JSH.Device.View.InternalView;
using Microsoft.Xaml.Behaviors;
using System;
using System.Collections.Generic;
using System.Collections.ObjectModel;
using System.IO;
using System.Linq;
using System.Reflection;
using System.Security.AccessControl;
using System.Text;
using System.Threading;
using System.Threading.Tasks;
using System.Windows.Controls;
using System.Windows.Input;
using Utility;
using Utility.Extensions;
using ConfigBase = JSH.Device.Configs.ConfigBase;

namespace JSH.Device.ViewModel
{
    /// <summary>
    /// 所有设备的基类
    /// </summary>
    /// <typeparam name="DataAccess">数据库访问类型</typeparam>
    /// <typeparam name="Config">配置类型</typeparam>
    /// <typeparam name="Cache">缓存类型</typeparam>
    public abstract class DeviceViewModel<DataAccess, Config, Cache> : ViewModelLogBase
        where DataAccess : BaseDataAccess, new()
        where Config : ConfigBase, new()
        where Cache : CacheBase, new()
    {

        public DeviceViewModel() : base()
        {
            if (InDesignMode)
                return;
            Init();
            RegisterEvent();
        }
        private bool isFirstLoad = true;
        private string currentShiftStr;
        private string shiftStr;
        private bool isRunning;
        private ObservableCollection<SignalItem> pCtoPLC;
        private ObservableCollection<SignalItem> pLCtoPC;
        private ObservableCollection<SignalItem> systemToPC;
        private double runDuration;
        private DateTime recordTime = DateTime.Now;
        private double goodCount;
        private double badCount;
        private double pPM;
        private int lastDayCount;
        private Shifts currentShift;
        private ObservableCollection<AlarmData> alarmStr = new ObservableCollection<AlarmData>();
        private bool plcInAlarm;
        private int deviceId;
        public DataAccess DA { get; private set; }
        private Config configData;
        public Config ConfigData { get => configData; private set => SetProperty(ref configData, value); }

        private Cache cacheData;
        public Cache CacheData { get => cacheData; private set => SetProperty(ref cacheData, value); }

        public bool IsRunning { get => isRunning; set { isRunning = value; OnPropertyChanged(); if (value) { recordTime = DateTime.Now; } } }
        public ObservableCollection<AlarmData> AlarmStr { get => alarmStr; set => SetProperty(ref alarmStr, value); }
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
        /// <summary>
        /// 运行时间
        /// </summary>
        public double RunDuration { get => runDuration; set => SetProperty(ref runDuration, value); }
        public double PPM { get => pPM; set => SetProperty(ref pPM, value); }
        public double GoodCount { get => goodCount; set => SetProperty(ref goodCount, value); }
        public double BadCount { get => badCount; set => SetProperty(ref badCount, value); }
        public int LastDayCount { get => lastDayCount; set => SetProperty(ref lastDayCount, value); }
        public bool PlcInAlarm { get => plcInAlarm; set => SetProperty(ref plcInAlarm, value); }
        public int DeviceId { get => deviceId; set => SetProperty(ref deviceId, value); }

        public bool plcAuto;
        public bool PlcAuto { get => plcAuto; set => SetProperty(ref plcAuto, value); }
        public Shifts CurrentShift
        {
            get => currentShift; set
            {
                SetProperty(ref currentShift, value);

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
        protected CancellationTokenSource CTS { get; set; }
        public string CachePath { get; private set; }
        public string ConfigPath { get; private set; }
        #region 前端事件
        public ICommand LoadCommmand { get; set; }
        public ICommand StartCommand { get; set; }
        public ICommand StopCommand { get; set; }
        public ICommand ConfigCommand { get; set; }
        public ICommand LogCommand { get; set; }

        public ICommand DataCommand { get; set; }
        public ICommand FirstLoadCommand { get; set; }
        public ICommand OpenCacheCommand { get; set; }
        public ICommand EditCacheCommand { get; set; }
        /// <summary>
        /// 只管实现主要逻辑，线程已经开好了
        /// </summary>
        protected abstract void Run();
        protected abstract bool SelfCheck();
        protected abstract bool Stop();
        private void Init()
        {
            DA = CreateInstance<DataAccess>(new object[] { GlobalPara.Config.SqliteDBConfig });
            ConfigData = CreateInstance<Config>();
            CacheData = CreateInstance<Cache>();
            ConfigPath = $"{Directory.GetCurrentDirectory()}\\Config_{ConfigData.GetType().Name}.json";
            CachePath = $"{Directory.GetCurrentDirectory()}\\Cache_{CacheData.GetType().Name}.json";
            ConfigData = JsonHelper.ReadJson<Config>(ConfigPath, true);
            CacheData = JsonHelper.ReadJson<Cache>(CachePath, true);
        }
        protected void CreateConfigInDesignMode()
        {
            if (!InDesignMode) return;
            ConfigData = CreateInstance<Config>();
            CacheData = CreateInstance<Cache>();
        }
        private void RegisterEvent()
        {
            LoadCommmand = new RelayCommand(Load);
            StartCommand = new RelayCommand(BtnStart);
            StopCommand = new RelayCommand(BtnStop);
            ConfigCommand = new RelayCommand(BtnConfig);
            LogCommand = new RelayCommand(BtnLog);
            DataCommand = new RelayCommand(BtnData);
            FirstLoadCommand = new RelayCommand(FirstLoad);
            OpenCacheCommand = new RelayCommand(OpenCache);
            EditCacheCommand = new RelayCommand(EditCache);
        }

        /// <summary>
        /// xaml的load 事件调用
        /// </summary>
        /// <param name="sender"></param>
        private void Load(object sender)
        {
            ConfigData = JsonHelper.ReadJson<Config>(ConfigPath, true);
            CacheData = JsonHelper.ReadJson<Cache>(CachePath, true);
        }
        /// <summary>
        /// xaml的load 事件调用
        /// </summary>
        /// <param name="sender"></param>
        private void OpenCache(object sender)
        {
            if (IsRunning)
            {
                return;
            }
            var cacheType = CacheData.GetType();
            CacheDataView cacheDataView = new CacheDataView();
            cacheDataView.Data = new CacheDataViewData()
            {
                Cache = JsonHelper.ReadJson(CachePath, cacheType) as CacheBase,
                Path = CachePath,
                CanSave = false
            };
            cacheDataView.ShowDialog();
        }
        /// <summary>
        /// xaml的load 事件调用
        /// </summary>
        /// <param name="sender"></param>
        private void EditCache(object sender)
        {
            if (IsRunning)
            {
                return;
            }
            var cacheType = CacheData.GetType();
            CacheDataView cacheDataView = new CacheDataView();
            cacheDataView.Data = new CacheDataViewData()
            {
                Cache = JsonHelper.ReadJson(CachePath, cacheType) as CacheBase,
                Path = CachePath,
                CanSave = true,
                SaveCallback = () => { CacheData = JsonHelper.ReadJson<Cache>(CachePath, true); }
            };
            cacheDataView.ShowDialog();
        }
        private void FirstLoad(object sender)
        {
            if (ConfigData == null)
                return;


        }
        protected void BtnStart(object sender)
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
            CTS = new CancellationTokenSource();
            RunTask();
            IsRunning = true;
        }
        /// <summary>
        /// 开始运行执行的逻辑 默认是轮询的方式执行Run里面的逻辑
        /// </summary>
        public virtual void RunTask()
        {

            var token = CTS.Token;
            Task.Run(async () =>
            {
                while (!token.IsCancellationRequested)
                {
                    try
                    {
                        Run();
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
        }
        protected void BtnStop(object sender)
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

        protected void BtnConfig(object sender)
        {
            GlobalPara.NavigateViewPara("12", new View.InternalView.DeviceConfigData()
            {
                Config = ConfigData,
                FilePath = ConfigPath,
            });
        }

        protected void BtnLog(object sender)
        {
            GlobalPara.NavigateViewPara("14", new View.InternalView.LogsConfigData()
            {
                FilePath = "d:/data/device",
            });
        }

        protected void BtnData(object sender)
        {
            GlobalPara.NavigateViewPara("11", SelectData());
        }
        protected abstract DeviceData SelectData();
        #endregion
        [AutoRunTask(1000, false)]
        protected virtual void BackWork() { }

        /// <summary>缓存文件写入锁(PLC监听线程/扫码回调/UI线程可能同时写同一个json)    //2026-11-16</summary>
        private static readonly object cacheWriteLock = new object();

        protected void WriteCache()
        {
            //File.WriteAllText 不是线程安全的，多线程同时写会抛 IOException(文件正由另一进程使用)，这里串行化并重试    //2026-11-16
            lock (cacheWriteLock)
            {
                for (int i = 0; i < 20; i++)
                {
                    try
                    {
                        JsonHelper.WriteJson(CacheData, CachePath);
                        return;
                    }
                    catch (IOException)
                    {
                        if (i == 19) throw;
                        System.Threading.Thread.Sleep(50);
                    }
                }
            }
        }

        private void WriteConfig()
        {
            JsonHelper.WriteJson(ConfigData, ConfigPath);
        }

        [AutoRunTask(10000)]
        protected void AutoSwitchShifts()
        {
            var config = ConfigData;
            if (config == null)
            {
                return;
            }
            var currentTime = new TimeSpan(DateTime.Now.Hour, DateTime.Now.Minute, 0);
            if (CheckInTime(currentTime, config.DayShift, config.DayShiftInsertTime))
            {
                //当前时间和换班设置的时间一致 ，并且已经插入的时间不为空 或 当前日期不和插入日期一致，才进入
                GlobalPara.BaseDA.InsertUploadOutput(config.DayShift.ToString());
                config.CurrentShift = CurrentShift = Shifts.夜班;
                config.DayShiftInsertTime = DateTime.Now.ToString("yyyy-MM-dd");
                WriteConfig();


            }
            else if (CheckInTime(currentTime, config.NightShift, config.NightShiftInsertTime))
            {
                GlobalPara.BaseDA.InsertUploadOutput(config.NightShift.ToString());
                config.CurrentShift = CurrentShift = Shifts.白班;
                config.NightShiftInsertTime = DateTime.Now.ToString("yyyy-MM-dd");
                WriteConfig();
            }
        }
        [AutoRunTask(5000)]
        protected void UpdateProductionInfo()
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

        #region 信号事件驱动监控（通用：DeviceViewModel / PCtoPLC / PLCtoPC / SystemToPC）

        /// <summary>
        /// 创建 PLC 信号监控器（事件驱动，替代轮询式信号处理）
        /// <para>内部按 DB 块分组合并读取、检测值变化后触发事件，业务通过 AddListener 手动创建监听</para>
        /// </summary>
        /// <param name="plc">已连接的 PLC 通信对象</param>
        protected SignalMonitor CreateSignalMonitor(PLCBase plc)
        {
            return new SignalMonitor(plc);
        }

        /// <summary>
        /// 通用信号点监控绑定：从数据库加载 DB 块信号配置 → 手动创建事件监听
        /// <para>
        /// 信号变化时：先回调自定义处理（后台线程），再自动同步 SignalItem.Value（自动切回 UI 线程），
        /// PCtoPLC / PLCtoPC / SystemToPC 三类信号点集合均可用同一方法绑定。
        /// </para>
        /// </summary>
        /// <param name="monitor">信号监控器（<see cref="CreateSignalMonitor"/> 创建）</param>
        /// <param name="items">UI 信号点集合（PCtoPLC / PLCtoPC / SystemToPC）</param>
        /// <param name="deviceName">设备标识（与 SignalConfig.DeviceName 匹配，空串查询全部）</param>
        /// <param name="direction">方向：1=PC→PLC，2=PLC→PC</param>
        /// <param name="signalHandler">自定义信号变化处理（可选，后台线程调用）</param>
        /// <returns>绑定的信号点数量</returns>
        protected int BindSignalMonitor(SignalMonitor monitor, ObservableCollection<SignalItem> items,
            string deviceName, int direction, Action<SignalChangedEventArgs> signalHandler = null)
        {
            if (monitor == null || items == null) return 0;

            var configs = DA.GetSignalConfigs(deviceName, direction);
            var dispatcher = System.Windows.Application.Current?.Dispatcher;

            foreach (var c in configs)
            {
                var point = new SignalPoint
                {
                    Id = c.ID,
                    Name = c.SignalName,
                    DeviceName = c.DeviceName,
                    Direction = c.Direction,
                    DbNumber = c.DbNumber,
                    ByteOffset = c.ByteOffset,
                    BitOffset = c.BitOffset,
                    DataType = (AddressType)c.DataType,
                    Length = c.Length,
                    SignalItemId = c.SignalItemId,
                    Unit = c.Unit
                };
                var item = c.SignalItemId > 0 ? items.FirstOrDefault(i => i.Id == c.SignalItemId) : null;

                monitor.AddListener(point, (s, e) =>
                {
                    signalHandler?.Invoke(e);

                    if (item == null) return;
                    var text = e.NewValue == null ? "" : e.NewValue.ToString();
                    if (!string.IsNullOrEmpty(point.Unit)) text += $" {point.Unit}";

                    if (dispatcher != null && !dispatcher.CheckAccess())
                        dispatcher.BeginInvoke(new Action(() => item.Value = text));
                    else
                        item.Value = text;
                });
            }
            return configs.Count;
        }

        #endregion
        public SignalMonitor MO { get; private set; }
        public void InitMO(PLCBase plc)
        {
            MO = CreateSignalMonitor(plc);


        }
        /// <summary>
        /// 手动创建事件监听：注册信号点变化回调
        /// </summary>
        /// <param name="point">信号点（可由数据库 SignalConfig 映射生成）</param>
        /// <param name="handler">信号变化处理回调（首次读取也会触发，IsFirst=true）</param>
        public void MOAddListener(SignalPoint point, Action<object, SignalChangedEventArgs> handler)
        {
            if (MO == null)
            {
                throw new Exception("MO未初始化");
            }
            MO.AddListener(point, (s, e) =>
            {
                System.Windows.Application.Current.Dispatcher.BeginInvoke(new Action(() =>
                {
                    if (plcAuto && !plcInAlarm)
                    {
                        try
                        {
                            handler(s, e);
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
                }));
            });
        }
        /// <summary>
        /// 手动创建事件监听：注册信号点变化回调
        /// </summary>
        /// <param name="ByteOffset"></param>
        /// <param name="handler"></param>
        /// <param name="DbNumber"></param>
        /// <param name="DataType"></param>
        public void MOAddListener(int ByteOffset, Action<object, SignalChangedEventArgs> handler, int DbNumber = 150, AddressType DataType = AddressType.Int16)
        {
            MOAddListener(new SignalPoint
            {
                DbNumber = DbNumber,
                ByteOffset = ByteOffset,
                DataType = DataType,
            }, handler);
        }


        private T CreateInstance<T>(object[] objs = null)
        {
            var t = typeof(T);
            if (t.IsAbstract)
            {
                throw new InvalidOperationException($"类型 {typeof(T).Name} 是抽象类，不允许使用");
            }
            return (T)Utility.Utility.Reflection.CreateObjectShortName(t, t.Name, objs);
        }
    }
    public class AlarmData
    {
        public int ID { get; set; }
        public string AlarmInfo { get; set; }
        public DateTime AlarmTime { get; set; }
    }

    public class OneTimeEventTrigger : EventTrigger
    {
        private bool _invoked;

        protected override void OnEvent(EventArgs eventArgs)
        {
            if (_invoked) return;
            _invoked = true;
            base.OnEvent(eventArgs);
        }
    }
}
