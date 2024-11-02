using System;

namespace Communication.DataAnnotations
{
    /// <summary>
    /// 权限管理
    /// </summary>
    [AttributeUsage(AttributeTargets.Property, AllowMultiple = false, Inherited = true)]
    public class PermissionAttribute:Attribute
    {
        public PermissionAttribute()
        {

        } 
    }
}
