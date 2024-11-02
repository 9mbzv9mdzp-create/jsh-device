using System; 

namespace Communication.DataAnnotations
{
    /// <summary>
    /// 标记这个类依赖，type1: type ...
    /// 不能标记在抽象和接口上面
    /// </summary>
    [AttributeUsage(AttributeTargets.Class , Inherited = false, AllowMultiple = false)]
    public sealed class DependOnAttribute : Attribute
    {

        /// <summary>
        /// 标记这个类依赖，type1: 
        /// </summary>
        /// <param name="configType">依赖的类型</param> 
        public DependOnAttribute(Type configType )
        {
            Type1 = configType; 
        }
        /// <summary>
        /// 标记这个类依赖，type1，type2，type3
        /// </summary>
        /// <param name="type1"></param>
        /// <param name="type2"></param>
        public DependOnAttribute(Type type1,Type type2 )
        {
            Type1 = type1;
            Type2 = type2;
        }
        /// <summary>
        /// 标记这个类依赖，type1，type2，type3
        /// </summary>
        /// <param name="type1"></param>
        /// <param name="type2"></param>
        /// <param name="type3"></param>
        public DependOnAttribute(Type type1,Type type2, Type type3 )
        {
            Type1 = type1;
            Type2 = type2;
            Type3 = type3;
        }

        public Type Type1 { get; }
        public Type Type2 { get; }
        public Type Type3 { get; }
    }
}
