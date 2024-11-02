using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Communication.DataAnnotations
{
    [AttributeUsage(AttributeTargets.Property |  AttributeTargets.Field, Inherited = false, AllowMultiple = true)]
    public class MultiTextAttribute:Attribute
    {
    }
}
