using System; 

namespace Communication.DataAnnotations
{
    [System.AttributeUsage(AttributeTargets.Property, Inherited = false, AllowMultiple = true)]
    public sealed class ReadOnlyAttribute : Attribute { }
}
