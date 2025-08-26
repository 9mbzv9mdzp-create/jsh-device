using System;

namespace Communication.DataAnnotations
{
    [AttributeUsage(AttributeTargets.Property | AttributeTargets.Method | AttributeTargets.Field, Inherited = false, AllowMultiple = true)]
    public class ButtonAttribute : Attribute
    {
        private readonly string name;
        private readonly string methodName;
        private readonly string memberName;
        private readonly Type tragetType;
        /// <summary>
        /// 创建一个按钮
        /// </summary>
        /// <param name="Name">按钮名称</param>
        /// <param name="MethodName">方法名称</param>
        /// <param name="MemberName">将方法的返回结果赋值给指定字段</param>
        /// <param name="tragetType">指定的解析的类型</param>
        public ButtonAttribute(string Name, string MethodName, string MemberName = null, Type tragetType = null)
        {
            name = Name;
            methodName = MethodName;
            this.memberName = MemberName;
            this.tragetType = tragetType;
        }
        public string Name => name;
        public string MethodName => methodName;

        public string MemberName => memberName;

        public Type TargetType => tragetType;
    }
}
