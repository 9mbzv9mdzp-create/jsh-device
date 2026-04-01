using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Linq;
using System.Reflection;
using System.Text;
using System.Threading.Tasks;

namespace Utility.Extensions
{
    public class PropertyDifference
    {
        public string PropertyName { get; set; }
        public object OldValue { get; set; }
        public object NewValue { get; set; }
        public string Path { get; set; } = string.Empty;
    }

    public static class ObjectComparer
    {
        public static List<PropertyDifference> CompareObjects<T>( T oldObj, T newObj, string parentPath = "")
        {
            var differences = new List<PropertyDifference>();

            if (oldObj == null || newObj == null)
                return differences;

            var type = oldObj.GetType();

            // ⭐ 集合处理
            if (IsCollectionType(type))
            {
                var oldList = ((System.Collections.IEnumerable)oldObj).Cast<object>().ToList();
                var newList = ((System.Collections.IEnumerable)newObj).Cast<object>().ToList();

                int count = Math.Min(oldList.Count, newList.Count);

                for (int i = 0; i < count; i++)
                {
                    var itemPath = $"{parentPath}[{i}]";

                    differences.AddRange(
                        CompareObjects(oldList[i], newList[i], itemPath)
                    );
                }

                return differences;
            }

            // ⭐ 普通对象处理
            var properties = type.GetProperties(BindingFlags.Public | BindingFlags.Instance);

            foreach (var property in properties)
            {
                if (!property.CanRead || property.GetIndexParameters().Length > 0)
                    continue;

                var oldValue = property.GetValue(oldObj);
                var newValue = property.GetValue(newObj);

                var display = property.GetCustomAttribute<DisplayNameAttribute>();
                string displayName = display?.DisplayName ?? property.Name;

                string currentPath = string.IsNullOrEmpty(parentPath)
                    ? property.Name
                    : $"{parentPath}.{property.Name}";

                if (IsSimpleType(property.PropertyType))
                {
                    if (!Equals(oldValue, newValue))
                    {
                        differences.Add(new PropertyDifference
                        {
                            PropertyName = string.IsNullOrEmpty(parentPath)
                                ? displayName
                                : $"{parentPath}-{displayName}",

                            OldValue = oldValue,
                            NewValue = newValue,
                            Path = currentPath
                        });
                    }
                }
                else
                {
                    differences.AddRange(
                        CompareObjects(oldValue, newValue, currentPath)
                    );
                }
            }

            return differences;
        }
        private static bool IsCollectionType(Type type)
        {
            return typeof(System.Collections.IEnumerable).IsAssignableFrom(type)
                   && type != typeof(string);
        }

        private static bool IsSimpleType(Type type)
        {
            return type.IsPrimitive
                || type.IsEnum
                || type == typeof(string)
                || type == typeof(decimal)
                || type == typeof(DateTime)
                || type == typeof(DateTimeOffset)
                || type == typeof(TimeSpan)
                || type == typeof(Guid)
                || (type.IsGenericType && type.GetGenericTypeDefinition() == typeof(Nullable<>));
        } 
    }
}
