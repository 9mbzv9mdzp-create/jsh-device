using Newtonsoft.Json;
using Newtonsoft.Json.Linq;
using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Linq;
using System.Reflection;
using System.Text;
using System.Threading.Tasks;

namespace Utility.JConverter
{
    public class AttributeBasedJsonConverter : JsonConverter
    {
        public override bool CanConvert(Type objectType)
        {
            //return objectType == typeof(T);
            return true;
        }

        public override object ReadJson(JsonReader reader, Type objectType, object existingValue, JsonSerializer serializer)
        {
            throw new NotImplementedException();
        }

        public override void WriteJson(JsonWriter writer, object value, JsonSerializer serializer)
        {
            var obj = JObject.FromObject(value);
            var type = value.GetType();

            foreach (var property in type.GetProperties())
            {
                var displayName = property.GetCustomAttribute<DisplayNameAttribute>()?.DisplayName;
                var description = property.GetCustomAttribute<DescriptionAttribute>()?.Description;

                if (displayName != null || description != null)
                {
                    var propertyName = property.Name;
                    var additionalInfo = new JObject
                    {
                        ["Value"] = obj[propertyName],
                        ["DisplayName"] = displayName ?? string.Empty,
                        ["Description"] = description ?? string.Empty
                    };

                    obj[propertyName] = additionalInfo;
                }
            }

            obj.WriteTo(writer);
        }
    }
}
