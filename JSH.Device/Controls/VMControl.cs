using Communication.Interface;
using JSH.Device.View;
using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Linq;
using System.Resources;
using System.Runtime.CompilerServices;
using System.Text;
using System.Threading.Tasks;
using System.Windows;
using System.Windows.Controls;
using System.Windows.Input;
using System.Windows.Media;

namespace JSH.Device.Controls
{
    public class ViewModelBase: INotifyPropertyChanged
    {
        public event PropertyChangedEventHandler PropertyChanged;
        /// <summary>
        /// 用于区分是否在编辑界面
        /// </summary>  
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
    public abstract class VMControl : UserControl, INotifyPropertyChanged, ILog
    {
        public string this[string name]
        {
            get
            {
                if (name == null)
                {
                    throw new ArgumentNullException(nameof(name));
                }
                return GlobalPara.LanguageManager[name];
            }
        }
        public event PropertyChangedEventHandler PropertyChanged;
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
            MsgHandle(ref sbInfo, msg,InfoLevel.Information);
            InfoMsg = sbInfo.ToString();
        }
        protected void ShowError(string msg)
        {
            MsgHandle(ref sbError, msg,InfoLevel.Alarm);
            ErrorMsg = sbError.ToString();
        }
        private void MsgHandle(ref StringBuilder sb, string msg,InfoLevel level)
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
        public VMControl() : base()
        {
            DataContext = this;
            Background = (SolidColorBrush)FindResource("BackColor");
            if (string.IsNullOrWhiteSpace(LogName))
                LogName = ToString();
            Loaded += (s, e) =>
            {
               PropertyTools.Wpf.RoleHelper.LoadRole(this);
            };
            GlobalPara.LanguageManager.PropertyChanged += (s, e) =>
            {
                // 通知所有绑定属性更新
                PropertyChanged?.Invoke(this, new PropertyChangedEventArgs(null));
            };
        }
        public ICommand BackCommand { get; set; } = new RelayCommand(Back);
        private static void Back(object obj)
        {
            GlobalPara.NagigateBack?.Invoke();
        }

    
        /// <summary>
        /// 用于区分是否在编辑界面
        /// </summary>  
        public bool InDesignMode => (bool)(DesignerProperties.IsInDesignModeProperty.GetMetadata(typeof(DependencyObject)).DefaultValue);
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
}
