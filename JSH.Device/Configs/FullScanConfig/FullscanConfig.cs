using JSH.Device.Tools.PropertyGird;
using PropertyTools;
using PropertyTools.DataAnnotations;
using System;
using System.Collections.Generic; 
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace JSH.Device.Configs.FullScanConfig
{
    public class FullscanConfig :ConfigBase, System.ComponentModel.IDataErrorInfo
    {
        [AutoUpdateText]
        public string Name { get; set; }
        [AutoUpdateText]    
        public int MaxValue { get; set; }
        [AutoUpdateText]
        public int MinValue { get; set; }

 
        public List<OCVConfig> OCVConfigs { get; } = new List<OCVConfig>(); 



        [Browsable(false)]
        public string this[string columnName]
        {
            get
            {
                switch (columnName)
                { 
                    case nameof(Name):
                        if (string.IsNullOrWhiteSpace(Name))
                            return "名称不能为空！";
                        return null;
                    case nameof(MaxValue):
                        if (MaxValue > 120)
                        {
                            //也可以在这里做最大数量限制
                            MaxValue = 120;
                            return "超出上限120";
                        }
                          
                        if (MaxValue < MinValue)
                            return "最大数量不能低于最小数量";
                        if (MaxValue < 0)
                            return "最大数量不能低于0";
                        return null;
                    case nameof(MinValue):
                            //同最大数量，在这里加自己要的判断
                            return null;
                    default:
                        break;
                }

                return null;
            }
        } 
        [Browsable(false)]
        public string Error
        {
            get
            {

                var o = (System.ComponentModel.IDataErrorInfo)this;
                return o[nameof(this.MaxValue)] ?? o[nameof(this.MinValue)]  ?? o[nameof(Name)];
            }
        }
    }

    public class OCVConfig 
    {
        public int Id { get; set; }
 
        public bool Enable { get; set; }

        public string ConfigName { get; set; } = "测试配方1";

        [Category("参数设置|上下限")]
        [DisplayName("负极壳体最小最大值(Vm)")]
        public RangedFloat NVMinMax { get; set; } = new RangedFloat() { maxValue = 3200, minValue = 2000 };
    }
}
