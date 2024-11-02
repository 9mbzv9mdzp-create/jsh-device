using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Globalization;
using System.Runtime.InteropServices;
using System.Security;
using System.Text;

namespace Utility.FileHelper
{
    public class IniFile
    {
        [SuppressUnmanagedCodeSecurity]
        private static class NativeMethods
        {
            [DllImport("kernel32.dll", CharSet = CharSet.Auto)]
            public static extern int GetPrivateProfileSectionNames(IntPtr lpszReturnBuffer, uint nSize, string lpFileName);

            [DllImport("kernel32.dll", CharSet = CharSet.Auto)]
            public static extern uint GetPrivateProfileString(string lpAppName, string lpKeyName, string lpDefault, StringBuilder lpReturnedString, int nSize, string lpFileName);

            [DllImport("kernel32.dll", CharSet = CharSet.Auto)]
            public static extern uint GetPrivateProfileString(string lpAppName, string lpKeyName, string lpDefault, [In][Out] char[] lpReturnedString, int nSize, string lpFileName);

            [DllImport("kernel32.dll", CharSet = CharSet.Auto)]
            public static extern int GetPrivateProfileString(string lpAppName, string lpKeyName, string lpDefault, IntPtr lpReturnedString, uint nSize, string lpFileName);

            [DllImport("kernel32.dll", CharSet = CharSet.Auto)]
            public static extern int GetPrivateProfileInt(string lpAppName, string lpKeyName, int lpDefault, string lpFileName);

            [DllImport("kernel32.dll", CharSet = CharSet.Auto)]
            public static extern int GetPrivateProfileSection(string lpAppName, IntPtr lpReturnedString, uint nSize, string lpFileName);

            [DllImport("kernel32.dll", CharSet = CharSet.Auto, SetLastError = true)]
            public static extern bool WritePrivateProfileString(string lpAppName, string lpKeyName, string lpString, string lpFileName);
        }

        public const int MaxSectionSize = 32767;

        private string m_path;

        public string Path => m_path;

        public IniFile(string path)
        {
            m_path = System.IO.Path.GetFullPath(path);
        }

        public string GetString(string sectionName, string keyName, string defaultValue)
        {
            if (sectionName == null)
            {
                throw new ArgumentNullException("sectionName");
            }

            if (keyName == null)
            {
                throw new ArgumentNullException("keyName");
            }

            StringBuilder stringBuilder = new StringBuilder(32767);
            NativeMethods.GetPrivateProfileString(sectionName, keyName, defaultValue, stringBuilder, 32767, m_path);
            return stringBuilder.ToString();
        }

        public int GetInt16(string sectionName, string keyName, short defaultValue)
        {
            int @int = GetInt32(sectionName, keyName, defaultValue);
            return Convert.ToInt16(@int);
        }

        public int GetInt32(string sectionName, string keyName, int defaultValue)
        {
            if (sectionName == null)
            {
                throw new ArgumentNullException("sectionName");
            }

            if (keyName == null)
            {
                throw new ArgumentNullException("keyName");
            }

            return NativeMethods.GetPrivateProfileInt(sectionName, keyName, defaultValue, m_path);
        }

        public double GetDouble(string sectionName, string keyName, double defaultValue)
        {
            string @string = GetString(sectionName, keyName, "");
            if (@string == null || @string.Length == 0)
            {
                return defaultValue;
            }

            return Convert.ToDouble(@string);
        }

        public List<KeyValuePair<string, string>> GetSectionValuesAsList(string sectionName)
        {
            if (sectionName == null)
            {
                throw new ArgumentNullException("sectionName");
            }

            IntPtr intPtr = Marshal.AllocCoTaskMem(32767);
            string[] array;
            try
            {
                int privateProfileSection = NativeMethods.GetPrivateProfileSection(sectionName, intPtr, 32767u, m_path);
                array = ConvertNullSeperatedStringToStringArray(intPtr, privateProfileSection);
            }
            finally
            {
                Marshal.FreeCoTaskMem(intPtr);
            }

            List<KeyValuePair<string, string>> list = new List<KeyValuePair<string, string>>(array.Length);
            for (int i = 0; i < array.Length; i++)
            {
                int num = array[i].IndexOf('=');
                string key = array[i].Substring(0, num);
                string value = array[i].Substring(num + 1, array[i].Length - num - 1);
                list.Add(new KeyValuePair<string, string>(key, value));
            }

            return list;
        }

        public Dictionary<string, string> GetSectionValues(string sectionName)
        {
            List<KeyValuePair<string, string>> sectionValuesAsList = GetSectionValuesAsList(sectionName);
            Dictionary<string, string> dictionary = new Dictionary<string, string>(sectionValuesAsList.Count);
            foreach (KeyValuePair<string, string> item in sectionValuesAsList)
            {
                if (!dictionary.ContainsKey(item.Key))
                {
                    dictionary.Add(item.Key, item.Value);
                }
            }

            return dictionary;
        }

        public string[] GetKeyNames(string sectionName)
        {
            if (sectionName == null)
            {
                throw new ArgumentNullException("sectionName");
            }

            IntPtr intPtr = Marshal.AllocCoTaskMem(32767);
            try
            {
                int privateProfileString = NativeMethods.GetPrivateProfileString(sectionName, null, null, intPtr, 32767u, m_path);
                return ConvertNullSeperatedStringToStringArray(intPtr, privateProfileString);
            }
            finally
            {
                Marshal.FreeCoTaskMem(intPtr);
            }
        }

        public string[] GetSectionNames()
        {
            IntPtr intPtr = Marshal.AllocCoTaskMem(32767);
            try
            {
                int privateProfileSectionNames = NativeMethods.GetPrivateProfileSectionNames(intPtr, 32767u, m_path);
                return ConvertNullSeperatedStringToStringArray(intPtr, privateProfileSectionNames);
            }
            finally
            {
                Marshal.FreeCoTaskMem(intPtr);
            }
        }

        private static string[] ConvertNullSeperatedStringToStringArray(IntPtr ptr, int valLength)
        {
            if (valLength == 0)
            {
                return new string[0];
            }

            string text = Marshal.PtrToStringAuto(ptr, valLength - 1);
            char[] separator = new char[1];
            return text.Split(separator);
        }

        private void WriteValueInternal(string sectionName, string keyName, string value)
        {
            if (!NativeMethods.WritePrivateProfileString(sectionName, keyName, value, m_path))
            {
                throw new Win32Exception();
            }
        }

        public void WriteValue(string sectionName, string keyName, string value)
        {
            if (sectionName == null)
            {
                throw new ArgumentNullException("sectionName");
            }

            if (keyName == null)
            {
                throw new ArgumentNullException("keyName");
            }

            if (value == null)
            {
                throw new ArgumentNullException("value");
            }

            WriteValueInternal(sectionName, keyName, value);
        }

        public void WriteValue(string sectionName, string keyName, short value)
        {
            WriteValue(sectionName, keyName, (int)value);
        }

        public void WriteValue(string sectionName, string keyName, int value)
        {
            WriteValue(sectionName, keyName, value.ToString(CultureInfo.InvariantCulture));
        }

        public void WriteValue(string sectionName, string keyName, float value)
        {
            WriteValue(sectionName, keyName, value.ToString(CultureInfo.InvariantCulture));
        }

        public void WriteValue(string sectionName, string keyName, double value)
        {
            WriteValue(sectionName, keyName, value.ToString(CultureInfo.InvariantCulture));
        }

        public void DeleteKey(string sectionName, string keyName)
        {
            if (sectionName == null)
            {
                throw new ArgumentNullException("sectionName");
            }

            if (keyName == null)
            {
                throw new ArgumentNullException("keyName");
            }

            WriteValueInternal(sectionName, keyName, null);
        }

        public void DeleteSection(string sectionName)
        {
            if (sectionName == null)
            {
                throw new ArgumentNullException("sectionName");
            }

            WriteValueInternal(sectionName, null, null);
        }
    }
}
