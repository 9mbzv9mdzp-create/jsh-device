using Communication;
using Communication.Base;
using Communication.Configs;
using DataBase.Entity;
using JSH.Device.Configs;
using JSH.Device.Tools.Helper.Models;
using System;
using System.Collections.Generic;
using System.Collections.ObjectModel;
using System.ComponentModel;
using System.Linq;
using System.Runtime.CompilerServices;
using System.Text;
using System.Threading;
using System.Threading.Tasks;
using System.Windows;
using Utility;
using Wpf.Ui.Controls;
using static JSH.Device.View.HandleOVCView;
using ConfigBase = JSH.Device.Configs.ConfigBase;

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
        private string title;
        private SymbolRegular symbol;
        private int status;
        private string svalue;
        public int Id { get; set; }
        public string Title { get => title; set => SetProperty(ref title, value); }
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
        public DeviceControl() : base()
        {
            if (InDesignMode) return;
            Task.Run(async () =>
            {

                while (true)
                {
                    try
                    {
                        BackWork();
                        await Task.Delay(5000);
                    }
                    catch (SqlSugar.SqlSugarException) { }
                    catch (Exception ex)
                    {
                        ShowError($"数据处理错误:{ex.GetExceptionString()}");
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
                        await Task.Delay(1000);
                    }
                    catch (Exception ex)
                    {
                        ShowError($"上传WCS数据处理错误:{ex.GetExceptionString()}");
                        await Task.Delay(5000);
                    }
                }
            });

        }



        #region 自检 启动 停止 清理
        private bool isRunning;
        /*
         
         这个区域内的内容都基本是固定！
         */
        public bool IsRunning { get => isRunning; set { isRunning = value; OnPropertyChanged(); } }
        protected CancellationTokenSource CTS { get; set; } = new CancellationTokenSource();

        public Shifts CurrentShift { get => currentShift; set => SetProperty(ref currentShift, value); }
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
                        await Task.Delay(800);
                    }
                    catch (SqlSugar.SqlSugarException) { }
                    catch (Exception ex)
                    {
                        ShowError($"运行时错误！停止运行\r\n{ex.Message}");
                        Stop();
                        IsRunning = false;
                        break;
                    }

                }
            }, token);
            IsRunning = true;
        }


        #endregion

        /*信号点*/
        private ObservableCollection<SignalItem> pCtoPLC;
        private ObservableCollection<SignalItem> pLCtoPC;
        private ObservableCollection<SignalItem> systemToPC;
        private double runDuration;
        private DateTime recordTime;
        private double goodCount;
        private double badCount;
        private double pPM;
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
        /// <summary>
        /// 运行时间
        /// </summary>
        public double RunDuration { get => runDuration; set => SetProperty(ref runDuration, value); }
        public double PPM { get => pPM; set => SetProperty(ref pPM, value); }
        public double GoodCount { get => goodCount; set => SetProperty(ref goodCount, value); }
        public double BadCount { get => badCount; set => SetProperty(ref badCount, value); }
        public bool PlcInAlarm { get => plcInAlarm; set => SetProperty(ref plcInAlarm, value); }
        protected abstract bool SelfCheck();
        protected abstract bool Stop();

        /// <summary>
        /// 只管实现主要逻辑，线程已经开好了
        /// </summary>
        protected abstract void Run();

        protected void UpdateProductionInfo()
        {

            {
                var time = Math.Round((DateTime.Now - recordTime).TotalHours, 1);
                var good = GlobalPara.BaseDA.GetProductionCount(1, 1);
                var bad = GlobalPara.BaseDA.GetProductionCount(1, 2);
                var ppm = GlobalPara.BaseDA.GetLastMinDevicePPMById(1);
                PPM = ppm;
                GoodCount = good;
                BadCount = bad;
                RunDuration = time < 0.1 ? 0.1 : time;
            }

        }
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

        /// <summary>
        /// 后台线程数据处理线程
        /// 间隔5秒执行一次
        /// </summary>
        protected virtual void BackWork() { }

        #region 读取报警
        private List<wcs_alarm_dic> Alarms;
        /// <summary>
        /// 读取PLC报警信息
        /// </summary>
        /// <param name="dics"></param>
        /// <param name="commPLC"></param>
        protected void ReadAlarm(List<wcs_alarm_dic> dics, CommunicationBase commPLC)
        {
            if(Alarms == null || Alarms.Count == 0)
            {
                Alarms = dics;
            }
            if(dics == null || dics.Count == 0) { return; }
            var groupDB = Alarms.GroupBy(a => a.SignalStartDB)
                            .ToDictionary(g => g.Key, g => g.ToList());

            foreach (var db in groupDB)
            {
                ushort readLength = (ushort)db.Value.First().ReadLength;
                var reader = commPLC.Read(new ReadFormat() { Address = db.Key, TypeCode = AddressType.Byte, Length = readLength });
                if (!reader.IsSuccess)
                {
                    ShowError(reader.Message);
                    continue;
                }

                byte[] bytes = new byte[reader.Results.Count];
                ((IList<byte>)reader.Results).CopyTo(bytes, 0);

                for (int i = 0; i < readLength; i++)
                {
                    var byteValue = bytes[i];
                    var alarmInfo = db.Value[i]; 
                    for (int j = 0; j < 8; j++)
                    {
                        bool isAlarm = ((byteValue >> j) & 0x01) == 1;
                        if (isAlarm)
                        {
                            if (AlarmStr.Where(a => a.ID == alarmInfo.ID).Count() == 0)
                            {
                                App.Current?.Dispatcher.Invoke(() =>
                                {
                                    AlarmStr.Add(new AlarmData()
                                    {
                                        AlarmInfo = $"{DateTime.Now:yyyy-MM-dd HH:mm:ss}:{alarmInfo.AlarmInfo}",
                                        ID = alarmInfo.ID,
                                        AlarmTime = DateTime.Now,
                                    });
                                    //存入数据库
                                    GlobalPara.BaseDA.AlarmStart(alarmInfo);
                                });
                            }
                        }
                        else
                        {
                            if (AlarmStr.Where(a => a.ID == alarmInfo.ID).Count() > 0)
                            {
                                App.Current?.Dispatcher.Invoke(() =>
                                {
                                    AlarmStr.Remove(AlarmStr.Where(a => a.ID == alarmInfo.ID).First());
                                });
                                //存入数据库
                                GlobalPara.BaseDA.AlarmEnd(alarmInfo); 
                            } 
                        }
                    }

                }
                PlcInAlarm = AlarmStr.Count > 0; 
            }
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
                item.Status = status;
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
