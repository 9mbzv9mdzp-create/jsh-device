using System;
using System.Collections;
using System.Collections.Generic;
using System.Linq;
using System.Reflection;
using System.Text;
using System.Threading.Tasks;

namespace Utility.Extensions
{
    public static class TypeExtension
    {
        public static bool IsList(this Type type)
        {
            if (null == type)
                throw new ArgumentNullException("type");

            if (typeof(System.Collections.IList).IsAssignableFrom(type))
                return true;

            if (typeof(IEnumerable).IsAssignableFrom(type)) return true;
            foreach (var it in type.GetInterfaces())
                if (it.IsGenericType && typeof(IList<>) == it.GetGenericTypeDefinition())
                    return true;
            return false;
        }

        public static bool IsCustomObject(this Type type)
        {
            if (type == null) return false;

            var fullName = type.FullName;
            var nameResult = !(fullName == "mscorlib" ||
                   fullName == "System.Private.CoreLib" ||
                   fullName.StartsWith("System.") ||
                   fullName.StartsWith("Microsoft."));

            return nameResult && Type.GetTypeCode(type) == TypeCode.Object;
        }
        /// <summary>
        /// 获取泛型集合中的泛型类型，如果有嵌套的泛型则返回最里面的泛型类型
        /// </summary>
        /// <param name="list"></param>
        /// <returns></returns>
        public static Type GetInnerMostGenericType(this IList list)
        {
            var genericArguments = list.GetType().GetGenericArguments();
            var innerType = genericArguments.Length > 0 ? genericArguments[0] : null;

            if (innerType != null && innerType.IsGenericType)
            {
                var innerGenericArguments = innerType.GetGenericArguments();
                var innerMostType = genericArguments.Length > 0 ? innerGenericArguments[0] : null;
                return innerMostType;
            }

            return innerType;
        }

      
        public static T GetAttribute<T>(this Type type) where T : Attribute
        {
            return type.GetCustomAttribute<T>();
        }
       
    }
}
