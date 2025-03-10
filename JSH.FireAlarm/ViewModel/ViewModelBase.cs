using Communication.Interface;
using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Linq;
using System.Runtime.CompilerServices;
using System.Text;
using System.Threading.Tasks;
using System.Windows;
using System.Windows.Input;

namespace JSH.FireAlarm.ViewModel
{
    public class ViewModelBase : INotifyPropertyChanged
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

        public string MsgInfo { get => msgInfo; set => SetProperty(ref msgInfo, value);  }

        #region 日志处理 
        StringBuilder sbInfo = new StringBuilder();
        protected List<string> cahceMsg = new List<string>();
        protected int logCacheMaxCount = 2;
        private string msgInfo;

        public string LogName { get; set; }
        public void ShowMsg(string msg)
        {
            MsgHandle(ref sbInfo, msg, InfoLevel.Information);
            MsgInfo = sbInfo.ToString();
        }

        private void MsgHandle(ref StringBuilder sb, string msg, InfoLevel level)
        {
            //if (cahceMsg.Count > logCacheMaxCount)
            //{
            //    cahceMsg.RemoveAt(0);
            //}
            //if (cahceMsg.Contains(msg))
            //{
            //    return;
            //}
            //else
            //{
            //    cahceMsg.Add(msg);
            //}
            sb.Insert(0, $"{DateTime.Now:HH:mm:ss:ff}:{msg}\n");
            if (sb.Length > 1000)
            {
                int lengthToRemove = Math.Min(1000, sb.Length - 500);
                sb.Remove(500, lengthToRemove);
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
}
