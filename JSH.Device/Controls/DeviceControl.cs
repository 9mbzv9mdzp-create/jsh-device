using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Linq;
using System.Runtime.CompilerServices;
using System.Text;
using System.Threading;
using System.Threading.Tasks;
using System.Windows;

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
    /// <summary>
    /// 单机需要继承这个
    /// </summary>
    public abstract class DeviceControl : VMControl 
    {
        public DeviceControl():base() { }

        #region 日志处理


        StringBuilder sbInfo = new StringBuilder();
        StringBuilder sbError = new StringBuilder();

        private string infoMsg;
        private string errorMsg;
        private List<string> cahceMsg = new List<string>();
        private bool isRunning;


        public string InfoMsg
        {
            get => infoMsg; set
            {
                infoMsg = value;
                OnPropertyChanged();
            }
        }
        public string ErrorMsg
        {
            get => errorMsg; set
            {
                errorMsg = value;
                OnPropertyChanged();
            }
        }

        protected void ShowMsg(string msg)
        {
            MsgHandle(ref sbInfo, msg);
            InfoMsg = sbInfo.ToString();
        }
        protected void ShowError(string msg)
        {
            MsgHandle(ref sbError, msg);
            ErrorMsg = sbError.ToString();
        }
        private void MsgHandle(ref StringBuilder sb, string msg)
        {
            if (cahceMsg.Count > 7)
            {
                cahceMsg.RemoveAt(0);
            }
            if (cahceMsg.Contains(msg))
            {
                return;
            }
            else
            {
                cahceMsg.Add(msg);
            }
            sb.Insert(0, $"{DateTime.Now:HH:mm:ss:ff}:{msg}\n");
            if (sb.Length > 1000)
            {
                int lengthToRemove = Math.Min(1000, sb.Length - 500);
                sb.Remove(500, lengthToRemove);
            }
        }
        #endregion

        #region 自检 启动 停止 清理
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
            CTS = new CancellationTokenSource();
            var token = CTS.Token;
            Task.Run(async () =>
            {
                while (!token.IsCancellationRequested)
                {
                    try
                    {
                        Run();
                        await Task.Delay(1000);
                    }
                    catch (Exception ex)
                    {
                        ShowError($"运行时错误！停止运行\r\n{ex.Message}");
                        Stop();
                        break;
                    }

                }
            }, token);
            IsRunning = true;
        }


        #endregion



        protected abstract bool SelfCheck();
        protected abstract bool Stop();

        /// <summary>
        /// 只管实现主要逻辑，线程已经开好了
        /// </summary>
        protected abstract void Run();
    }
}
