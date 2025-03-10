using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace JSH.FireAlarm.Tools.PropertyGird
{
    [AttributeUsage(AttributeTargets.Property)]
    public class ButtonAttribute : Attribute
    {
        private readonly string name;
        private readonly string methodName; 
        /// <summary>
        /// 创建一个按钮
        /// </summary>
        /// <param name="Name">按钮名称</param>
        /// <param name="MethodName">方法名称</param> 
        public ButtonAttribute(string Name, string MethodName, Type targetType  )
        {
            name = Name;
            methodName = MethodName;
            TargetType = targetType;
        }
        public string Name => name;
        public string MethodName => methodName;
         
        public Type TargetType { get; }
    }
}
