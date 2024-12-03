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
using Wpf.Ui.Controls;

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
        public DeviceControl() : base() { }



        #region 自检 启动 停止 清理
        private bool isRunning;
        /*
         
         这个区域内的内容都基本是固定！
         */
        public bool IsRunning { get => isRunning; set { isRunning = value; OnPropertyChanged(); } }
        protected CancellationTokenSource CTS { get; set; } = new CancellationTokenSource();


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
        public double PPM { get => pPM; set => SetProperty(ref pPM,value); }
        public double GoodCount { get => goodCount; set => SetProperty(ref goodCount,value); }
        public double BadCount { get => badCount; set => SetProperty(ref badCount,value); }
        protected abstract bool SelfCheck();
        protected abstract bool Stop();

        /// <summary>
        /// 只管实现主要逻辑，线程已经开好了
        /// </summary>
        protected abstract void Run();

        protected  void   UpdateProductionInfo()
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
    }

    public static class SingalOCExtension
    {
        public static void SetSignalStatus(this ObservableCollection<SignalItem> items,int id,int status)
        {
            var item = items.Where(a=> a.Id == id).FirstOrDefault();
            if (item != null)
            {
                item.Status = status;
            }
        }

        public static void SetAllStatus(this ObservableCollection<SignalItem> items,   int status)
        {
            foreach (var item in items)
            {
                item.Status = status;
            }
        }
    }
}
