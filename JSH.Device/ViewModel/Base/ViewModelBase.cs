using Communication.Interface;
using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Linq;
using System.Reflection;
using System.Runtime.CompilerServices;
using System.Text;
using System.Threading;
using System.Threading.Tasks;
using System.Windows;
using System.Windows.Input;
using Utility;
using static System.Runtime.CompilerServices.RuntimeHelpers;

namespace JSH.Device.ViewModel
{
    public class ViewModelBase : INotifyPropertyChanged
    {
        public event PropertyChangedEventHandler PropertyChanged;
        /// <summary>
        /// 用于区分是否在编辑界面
        /// </summary>  
        [Browsable(false)]
        public bool InDesignMode => (bool)DesignerProperties.IsInDesignModeProperty.GetMetadata(typeof(DependencyObject)).DefaultValue;
        protected void OnPropertyChanged([CallerMemberName] string propertyName = null)
        {
            PropertyChanged?.Invoke(this, new PropertyChangedEventArgs(propertyName));
        }
        protected virtual bool SetProperty<T>(ref T member, T value, [CallerMemberName] string propertyName = null)
        {
            if (EqualityComparer<T>.Default.Equals(member, value))
            {
                return false;
            }

            member = value;
            OnPropertyChanged(propertyName);
            return true;
        }
    }
    public class ViewModelLogBase : ViewModelBase
    {
        public ViewModelLogBase()
        {
            if (InDesignMode)
                return;
            ScanAndStartTasks();
            if (string.IsNullOrWhiteSpace(LogName))
                LogName = ToString();
            Log += App.WriteDeviceLog;
        }
        public event Action<object, LogEventArgs> Log;
        #region 日志处理


        StringBuilder sbInfo = new StringBuilder();
        StringBuilder sbError = new StringBuilder();

        private string infoMsg;
        private string errorMsg;
        protected List<string> cahceMsg = new List<string>();
        protected int logCacheMaxCount = 2;
        public string LogName { get; set; }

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
            MsgHandle(ref sbInfo, msg, InfoLevel.Information);
            InfoMsg = sbInfo.ToString();
        }
        protected void ShowError(string msg)
        {
            MsgHandle(ref sbError, msg, InfoLevel.Alarm);
            ErrorMsg = sbError.ToString();
        }
        private void MsgHandle(ref StringBuilder sb, string msg, InfoLevel level)
        {
            if (cahceMsg.Count > logCacheMaxCount)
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
                Log?.Invoke(this, new LogEventArgs()
                {
                    Level = level,
                    LogName = LogName,
                    Message = msg
                });
            }
            sb.Insert(0, $"{DateTime.Now:HH:mm:ss:ff}:{msg}\n");
            if (sb.Length > 1000)
            {
                int lengthToRemove = Math.Min(1000, sb.Length - 500);
                sb.Remove(500, lengthToRemove);
            }
        }
        #endregion

        public ICommand BackCommand { get; set; } = new RelayCommand(Back);
        private static void Back(object obj)
        {
            GlobalPara.NagigateBack?.Invoke();
        }

        #region 自动创建线程
        // 记录正在运行的任务状态
        private class TaskWrapper
        {
            public MethodInfo TargetMethod { get; set; }
            public AutoRunTaskAttribute Attr { get; set; }
            public Task RunningTask { get; set; }
            public CancellationTokenSource Cts { get; set; }
        }

        private readonly List<TaskWrapper> _taskWrappers = new List<TaskWrapper>();
        private bool _disposed;


        private void ScanAndStartTasks()
        {
            Type realType = GetType();
            var methods = realType.GetMethods(BindingFlags.Instance | BindingFlags.Public | BindingFlags.NonPublic);

            foreach (var method in methods)
            {
                var attr = method.GetCustomAttribute<AutoRunTaskAttribute>();
                if (attr is null) continue;

                if (method.GetParameters().Length != 0)
                {
                    throw new InvalidOperationException($"方法 {method.Name} 标记AutoRunTaskAttribute，必须为无参方法");
                }

                var cts = new CancellationTokenSource();
                var wrapper = new TaskWrapper
                {
                    TargetMethod = method,
                    Attr = attr,
                    Cts = cts
                };

                // 启动循环任务，不等待，扔到线程池执行
                wrapper.RunningTask = Task.Run(() => TaskLoopAsync(wrapper, cts.Token), cts.Token);
                _taskWrappers.Add(wrapper);
            }
        }

        /// <summary>任务循环主体</summary>
        private async Task TaskLoopAsync(TaskWrapper wrapper, CancellationToken token)
        {
            var method = wrapper.TargetMethod;
            var attr = wrapper.Attr;

            while (!token.IsCancellationRequested)
            {
                try
                {
                    // 执行子类业务方法
                    method.Invoke(this, null);
                }
                catch (Exception ex)
                {
                    // 捕获反射调用异常（包含业务内部抛出的异常）
                    ShowError($"[AutoTask] {method.Name} 执行异常：{ex.GetExceptionString()}");

                    if (attr.StopOnError)
                    {
                        ShowError($"[AutoTask] {method.Name} 因异常配置停止任务");
                        break;
                    }
                }

                try
                {
                    // 等待间隔；token取消时会立刻抛出 OperationCanceledException
                    await Task.Delay(attr.IntervalMs, token);
                }
                catch (OperationCanceledException)
                {
                    // 外部触发取消，正常退出循环
                    break;
                }
            }
        }

        /// <summary>停止全部自动任务，并等待全部任务结束</summary>
        public async Task StopAllTasksAsync()
        {
            List<Task> taskList;
            lock (_taskWrappers)
            {
                if (_disposed) return;
                taskList = new List<Task>();
                foreach (var wrap in _taskWrappers)
                {
                    wrap.Cts.Cancel();
                    taskList.Add(wrap.RunningTask);
                }
            }

            // 等待所有循环任务完整退出
            await Task.WhenAll(taskList);

            lock (_taskWrappers)
            {
                foreach (var wrap in _taskWrappers)
                {
                    wrap.Cts.Dispose();
                }
                _taskWrappers.Clear();
            }
        }

        public void Dispose()
        {
            Dispose(true);
            GC.SuppressFinalize(this);
        }

        protected virtual void Dispose(bool disposing)
        {
            if (_disposed) return;
            _disposed = true;

            if (disposing)
            {
                // Dispose是同步方法，这里不能await；发起取消即可，实际业务建议优先调用 StopAllTasksAsync()
                lock (_taskWrappers)
                {
                    foreach (var wrap in _taskWrappers)
                    {
                        wrap.Cts.Cancel();
                        wrap.Cts.Dispose();
                    }
                    _taskWrappers.Clear();
                }
            }
        }

        #endregion
    }


    public class RelayCommand : ICommand
    {
        private readonly Action<object> _execute;
        private readonly Func<object, bool> _canExecute;

        public RelayCommand(Action<object> execute, Func<object, bool> canExecute = null)
        {
            _execute = execute ?? throw new ArgumentNullException(nameof(execute));
            _canExecute = canExecute;
        }

        public event EventHandler CanExecuteChanged
        {
            add { CommandManager.RequerySuggested += value; }
            remove { CommandManager.RequerySuggested -= value; }
        }

        public bool CanExecute(object parameter)
        {
            return _canExecute == null || _canExecute(parameter);
        }

        public void Execute(object parameter)
        {
            _execute(parameter);
        }
    }


    // 自定义任务标记特性
    [AttributeUsage(AttributeTargets.Method, AllowMultiple = false)]
    public class AutoRunTaskAttribute : Attribute
    {
        /// <summary>
        /// 执行间隔 毫秒
        /// </summary>
        public int IntervalMs { get; }

        /// <summary>
        /// 发生异常后是否停止该任务
        /// </summary>
        public bool StopOnError { get; }

        /// <summary>
        /// 
        /// </summary>
        /// <param name="intervalMs">执行间隔 毫秒</param>
        /// <param name="stopOnError">发生异常后是否停止该任务</param>
        public AutoRunTaskAttribute(int intervalMs, bool stopOnError = false)
        {
            IntervalMs = intervalMs;
            StopOnError = stopOnError;
        }


    }

    public class CellDataModel: ViewModelBase
    {
        private int channelNo;
        public int ChannelNo { get { return channelNo; } set { SetProperty(ref channelNo, value); } }
 
        private string code;
        public string Code { get { return code; } set { SetProperty(ref code, value); } }
        private int state;
        public int State { get { return state; } set { SetProperty(ref state, value); } }
    }
}
