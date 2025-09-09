using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Communication
{
    public class LDisplayNameAttribute : DisplayNameAttribute
    {
        public LDisplayNameAttribute(string resourceKey)
            : base(LanguageManager.Instance == null ? string.Empty :  LanguageManager.Instance[resourceKey] ?? resourceKey) { }
    }

    public class LCategoryAttribute : CategoryAttribute
    {
        public LCategoryAttribute(string resourceKey)
            : base(LanguageManager.Instance == null ? string.Empty : LanguageManager.Instance[resourceKey] ?? resourceKey) { }
    }

    public class LDescriptionAttribute : DescriptionAttribute
    {
        public LDescriptionAttribute(string resourceKey)
            : base(LanguageManager.Instance == null ? string.Empty : LanguageManager.Instance[resourceKey] ?? resourceKey) { }
    }
}
