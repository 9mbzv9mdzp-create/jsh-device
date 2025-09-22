using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using Utility.Event;

namespace JSH.Device.SysEventArgs
{
    [DisplayName("当配置发生变化时")]
    public class OnConfigChangedEventArgs : BaseEventArgs
    {
        public static int EventID = typeof(OnConfigChangedEventArgs).GetHashCode();

        public override int Id => EventID;

        public object ConfigData { get; set; }
        public static OnConfigChangedEventArgs Create(object data)
        {
            var args = ReferencePool.Acquire<OnConfigChangedEventArgs>();
            args.ConfigData = data; 
            return args;
        }
        public override void Clear()
        {
            ConfigData = null;
        }
    }
}
