using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace JSH.Device.Tools.PropertyGird
{
    /// <summary>
    /// 创建一个下拉框 获取一个超类下的所有继承的名称
    /// </summary>
    public class ComboBoxBySPAttribute:Attribute
    {
        public ComboBoxBySPAttribute(Type targetType)
        {
            TargetType = targetType;
        }

        public Type TargetType { get; }
    }
}
