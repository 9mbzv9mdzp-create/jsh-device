using Communication.Base;
using Communication.Configs;
using Communication;
using ControlzEx.Standard;
using DataBase.DAL;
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
using static JSH.Device.View.HandleOVCView;
using ConfigBase = JSH.Device.Configs.ConfigBase;
using Utility.Extensions;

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

        public DeviceViewModel():base()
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
        private DateTime recordTime;
        private double goodCount;
        private double badCount;
        private double pPM;
        private int lastDayCount;
        private Shifts currentShift;
        private ObservableCollection<AlarmData> alarmStr = new ObservableCollection<AlarmData>();
        private bool plcInAlarm;
        private int deviceId; 
        public DataAccess DA { get;private set; }
        public Config ConfigData { get;private set; }   
        public Cache CacheData { get;private set; }
  
        public bool IsRunning { get => isRunning; set { isRunning = value; OnPropertyChanged(); } }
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
        public bool PlcInAlarm { get => plcInAlarm; set => SetProperty(ref plcInAlarm, value);}
        public int DeviceId { get => deviceId; set => SetProperty(ref deviceId, value); }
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

        /// <summary>
        /// 只管实现主要逻辑，线程已经开好了
        /// </summary>
        protected abstract void Run();
        protected abstract bool SelfCheck();
        protected abstract bool Stop();
        private void Init()
        {
            DA = CreateInstance<DataAccess>(new object[] { GlobalPara.Config.LocalDBConfig });
            ConfigData = CreateInstance<Config>();
            CacheData = CreateInstance<Cache>();
            ConfigPath = $"{Directory.GetCurrentDirectory()}\\Config_{ConfigData.GetType().Name}.json";
            CachePath = $"{Directory.GetCurrentDirectory()}\\Cache_{CacheData.GetType().Name}.json";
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
        private void FirstLoad(object sender)
        {
            if (ConfigData == null)
                return;
            if (!(sender is Grid grid)) return;
            var cacheType = CacheData.GetType();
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
                    Cache = JsonHelper.ReadJson(CachePath, cacheType) as CacheBase,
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
                    Cache = JsonHelper.ReadJson(CachePath, cacheType) as CacheBase,
                    Path = CachePath,
                    CanSave = true
                };
                cacheDataView.ShowDialog();
            };
            contextMenu.Items.Add(menuItem1);
            contextMenu.Items.Add(menuItem2);
            grid.ContextMenu = contextMenu;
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
            IsRunning = true;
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

        }

        #endregion
        [AutoRunTask(1000,false)]
        protected virtual void BackWork(){ }
    
        protected void WriteCache()
        {
            JsonHelper.WriteJson(CacheData, CachePath);
        }

        private void WriteConfig()
        {
            JsonHelper.WriteJson(ConfigData, ConfigPath);
        }

        [AutoRunTask(10000)]
        protected void AutoSwitchShifts()
        {
            var config = ConfigData; 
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
     


        private T CreateInstance<T>( object[] objs = null)
        {
            var t =typeof(T);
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
