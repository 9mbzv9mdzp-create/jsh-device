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
    
    public static class SingalOCExtension
    {
        public static void SetSignalStatus(this ObservableCollection<SignalItem> items, int id, int status)
        {
            System.Windows.Application.Current.Dispatcher.BeginInvoke(new Action(() =>
            {
                var item = items.Where(a => a.Id == id).FirstOrDefault();
                if (item != null)
                {
                    item.Status = status == 1 ? 1 : 0;
                }
            }));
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
