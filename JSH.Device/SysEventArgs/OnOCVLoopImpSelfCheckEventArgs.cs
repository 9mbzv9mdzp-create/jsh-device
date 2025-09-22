using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using Utility.Event;

namespace JSH.Device.SysEventArgs
{
    [DisplayName("当OCV回路阻抗自检时")]
    public class OnOCVLoopImpSelfCheckEventArgs : BaseEventArgs
    {
        public static int EventID = typeof(OnOCVLoopImpSelfCheckEventArgs).GetHashCode();

        public override int Id => EventID;
        public object TestData { get; private set; }

        public static OnOCVLoopImpSelfCheckEventArgs Create(object testData)
        {
            var args = ReferencePool.Acquire<OnOCVLoopImpSelfCheckEventArgs>();
            args.TestData = testData;
            return args;
        }
        public override void Clear()
        {
            TestData = null;
        }
    }
}
