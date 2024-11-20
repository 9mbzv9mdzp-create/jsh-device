using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Communication.DataAnnotations
{
    /// <summary>
    /// 自动生成组合框，并且数据源从指定的方法获取
    /// </summary>
    [AttributeUsage(AttributeTargets.Property, Inherited = false, AllowMultiple = false)]
    public sealed class CombBindsAttribute : Attribute
    {
        /// <summary>
        /// 
        /// </summary>
        /// <param name="funcName">当前类方法的名称,方法返回类型为string[]</param>
        public CombBindsAttribute(string funcName)
        {
            FuncName = funcName;
        }

        public string FuncName { get; }
    }
}
