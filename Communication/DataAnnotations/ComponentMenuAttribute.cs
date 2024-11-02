using System;

namespace Communication.DataAnnotations
{

    [AttributeUsage(AttributeTargets.Class, Inherited = false, AllowMultiple = false)]
    public class ComponentMenuAttribute : Attribute
    {
        public ComponentMenuAttribute(string path)
        {
            Path = path;
        }

        public string Path { get;  }
    }
}
