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

                // 处理集合类型（特别是 List<T>）
                if (IsCollectionType(property.PropertyType))
                {
                    var display = property.GetCustomAttribute<System.ComponentModel.DisplayNameAttribute>();
                    var collectionDifferences = CompareCollections(oldValue, newValue, (display == null ? property.Name : display.DisplayName), property);
                    differences.AddRange(collectionDifferences);
                }
                else if (IsSimpleType(property.PropertyType))
                {
                    if (!Equals(oldValue, newValue))
                    {
                        var display = property.GetCustomAttribute<System.ComponentModel.DisplayNameAttribute>();

                        differences.Add(new PropertyDifference
                        {
                            PropertyName = (string.IsNullOrWhiteSpace(parentPath) ? "" : (parentPath + "-"))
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
                    string PropertyName = (string.IsNullOrWhiteSpace(parentPath) ? "" : (parentPath + "-"))
                                            + (display == null ? property.Name : display.DisplayName);

                    var nestedDifferences = (List<PropertyDifference>)typeof(ObjectComparer)
                        .GetMethod("CompareObjects")
                        .MakeGenericMethod(property.PropertyType)
                        .Invoke(null, new[] { oldValue, newValue, PropertyName });

                    differences.AddRange(nestedDifferences);
                }
            }

            var fields = oldObj.GetType().GetFields(BindingFlags.Public | BindingFlags.Instance);
            foreach (var field in fields)
            {
                object oldValue = field.GetValue(oldObj);
                object newValue = field.GetValue(newObj);

                string path = string.IsNullOrEmpty(parentPath) ? field.Name : $"{parentPath}.{field.Name}";

                if (!Equals(oldValue, newValue))
                {
                    var display = field.GetCustomAttribute<System.ComponentModel.DisplayNameAttribute>();

                    differences.Add(new PropertyDifference
                    {
                        PropertyName = display?.DisplayName ?? path,
                        OldValue = oldValue,
                        NewValue = newValue,
                        Path = path
                    });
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
                || type == typeof(Type)
                || (type.IsGenericType && type.GetGenericTypeDefinition() == typeof(Nullable<>));
        }

        /// <summary>
        /// 判断是否为集合类型
        /// </summary>
        /// <param name="type"></param>
        /// <returns></returns>
        private static bool IsCollectionType(Type type)
        {
            if (type == typeof(string)) return false; // 字符串不是集合

            return type.IsGenericType &&
                   (type.GetGenericTypeDefinition() == typeof(List<>) ||
                    type.GetGenericTypeDefinition() == typeof(IEnumerable<>) ||
                    type.GetGenericTypeDefinition() == typeof(ICollection<>)) ||
                   typeof(System.Collections.IEnumerable).IsAssignableFrom(type);
        }

        /// <summary>
        /// 比较集合内容
        /// </summary>
        /// <param name="oldCollection"></param>
        /// <param name="newCollection"></param>
        /// <param name="path"></param>
        /// <param name="property"></param>
        /// <returns></returns>
        private static List<PropertyDifference> CompareCollections(object oldCollection, object newCollection, string path, PropertyInfo property)
        {
            var differences = new List<PropertyDifference>();

            var oldList = oldCollection as System.Collections.IEnumerable;
            var newList = newCollection as System.Collections.IEnumerable;

            // 如果其中一个为null，另一个不为null
            if (oldList == null && newList == null) return differences;
            if (oldList == null || newList == null)
            {
                differences.Add(new PropertyDifference
                {
                    PropertyName = path,
                    OldValue = oldList,
                    NewValue = newList,
                    Path = path
                });
                return differences;
            }

            // 转换为列表进行比较
            var oldItems = oldList.Cast<object>().ToList();
            var newItems = newList.Cast<object>().ToList();

            // 比较列表长度
            if (oldItems.Count != newItems.Count)
            {
                differences.Add(new PropertyDifference
                {
                    PropertyName = $"[{path}]数量",
                    OldValue = oldItems.Count,
                    NewValue = newItems.Count,
                    Path = $"{path}.Count"
                });
            }

            // 比较每个元素
            int maxCount = Math.Max(oldItems.Count, newItems.Count);
            for (int i = 0; i < maxCount; i++)
            {
                string itemPath = $"{path}[{i}]";

                if (i < oldItems.Count && i < newItems.Count)
                {
                    // 比较相同位置的元素
                    var itemDifferences = CompareObjects(oldItems[i], newItems[i], itemPath);
                    differences.AddRange(itemDifferences);
                }
                else if (i < oldItems.Count)
                {
                    // 旧列表有，新列表没有 - 被删除
                    differences.Add(new PropertyDifference
                    {
                        PropertyName = $"[{itemPath}]删除",
                        OldValue = oldItems[i],
                        NewValue = null,
                        Path = itemPath
                    });
                }
                else
                {
                    // 新列表有，旧列表没有 - 新增
                    differences.Add(new PropertyDifference
                    {
                        PropertyName = $"[{itemPath}]新增",
                        OldValue = null,
                        NewValue = newItems[i],
                        Path = itemPath
                    });
                }
            }

            return differences;
        }
    }
}
