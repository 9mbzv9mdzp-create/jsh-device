using System;

namespace Communication.DataAnnotations
{
    /// <summary>
    ///  对字段或者属性 允许直接实例化操作
    /// </summary>
    [AttributeUsage(AttributeTargets.Property | AttributeTargets.Field, Inherited = false, AllowMultiple = false)]
    public class InstanceAttribute : Attribute { }
}
