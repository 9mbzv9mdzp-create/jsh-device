using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace JSH.Device.Tools.PropertyGird
{
    /// <summary>
    /// 设定一个浮点数的区间
    /// </summary>
    [System.Serializable]
    public class RangedFloat
    {
        private float minValue;
        private float maxValue;

        public float MinValue { get => minValue; set => minValue = value; }
        public float MaxValue { get => maxValue; set => maxValue = value; }

        public RangedFloat()
        {
            this.MinValue = 0;
            this.MaxValue = 0;
        }
        public RangedFloat(float minValue, float maxValue)
        {
            this.MinValue = minValue;
            this.MaxValue = maxValue;
        }

        /// <summary> 判断进入的值是否在区间内 </summary>
        public bool IsInRange(float value) => value >= MinValue && value <= MaxValue;
    }
}
