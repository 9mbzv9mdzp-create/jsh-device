using System;
using System.Collections.Generic;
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
        public static List<PropertyDifference> CompareObjects<T>(T oldObj, T newObj, string parentPath = "")
        {
            var differences = new List<PropertyDifference>();

            if (oldObj == null || newObj == null) return differences;

            PropertyInfo[] properties = oldObj.GetType().GetProperties(BindingFlags.Public | BindingFlags.Instance);

            foreach (PropertyInfo property in properties)
            {
                if (!property.CanRead || property.GetIndexParameters().Length > 0)
                    continue;

                object oldValue = property.GetValue(oldObj);
                object newValue = property.GetValue(newObj);

                string currentPath = string.IsNullOrEmpty(parentPath)
                    ? property.Name
                    : $"{parentPath}.{property.Name}";

                if (IsSimpleType(property.PropertyType))
                {
                    if (!Equals(oldValue, newValue))
                    {
                        var display = property.GetCustomAttribute<System.ComponentModel.DisplayNameAttribute>();
                         

                        differences.Add(new PropertyDifference
                        {
                            PropertyName =  (string.IsNullOrWhiteSpace(parentPath)? "" :( parentPath + "-")) 
                                            + (display == null ? property.Name : display.DisplayName),
                            OldValue = oldValue,
                            NewValue = newValue,
                            Path = currentPath
                        });
                    }
                }
                else
                {
                    var display = property.GetCustomAttribute<System.ComponentModel.DisplayNameAttribute>();
                    var nestedDifferences = (List<PropertyDifference>)typeof(ObjectComparer)
                        .GetMethod("CompareObjects")
                        .MakeGenericMethod(property.PropertyType)
                        .Invoke(null, new[] { oldValue, newValue, currentPath });

                    differences.AddRange(nestedDifferences);
                }
            }

            return differences;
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
