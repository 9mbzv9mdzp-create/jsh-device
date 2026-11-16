using System;
using System.Collections;
using System.Collections.Generic;
using System.Globalization;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Windows.Data;
using System.Windows.Media;
using System.Windows;
using Utility;
using JSH.Device.Configs.GradingMachineConfig;

namespace JSH.Device.Conveter
{
    public class ListCountToVisiableConvert : IValueConverter
    {
        public object Convert(object value, Type targetType, object parameter, CultureInfo culture)
        {
            if (value is IList v && v.Count > 0)
            {
                return Visibility.Visible;
            }
            return Visibility.Collapsed;
        }

        public object ConvertBack(object value, Type targetType, object parameter, CultureInfo culture)
        {
            throw new NotSupportedException();
        }
    }
    public class ListCountToDisiableConvert : IValueConverter
    {
        public object Convert(object value, Type targetType, object parameter, CultureInfo culture)
        {
            if (value is IList v && v.Count > 0)
            {
                return Visibility.Collapsed;
            }
            return Visibility.Visible;
        }

        public object ConvertBack(object value, Type targetType, object parameter, CultureInfo culture)
        {
            throw new NotSupportedException();
        }

    }

    public class NameSpaceToStringConvert : IValueConverter
    {
        public object Convert(object value, Type targetType, object parameter, CultureInfo culture)
        {
            if (value is string str)
            {
                return str.Split('.').Last().Split(',')[0];
            }
            return value;
        }

        public object ConvertBack(object value, Type targetType, object parameter, CultureInfo culture)
        {
            return value;
        }
    }
    public class ListToListStringConvert : IValueConverter
    {
        public object Convert(object value, Type targetType, object parameter, CultureInfo culture)
        {
            if (value is IList list)
            {
                List<string> strings = new List<string>();
                foreach (var item in list)
                {
                    strings.Add(item?.ToString());
                }

                return strings;
            }
            return value;
        }

        public object ConvertBack(object value, Type targetType, object parameter, CultureInfo culture)
        {
            return value;
        }
    }

    public class NegativeValueConverter : IValueConverter
    {
        public object Convert(object value, Type targetType, object parameter, CultureInfo culture)
        {
            if (value is double v)
            {
                return -v;
            }
            return value;
        }

        public object ConvertBack(object value, Type targetType, object parameter, CultureInfo culture)
        {
            throw new NotSupportedException();
        }
    }
    public class BoolToColorConverter : IValueConverter
    {
        public object Convert(object value, Type targetType, object parameter, CultureInfo culture)
        {
            if (value is bool v)
            {
                return v ? Brushes.Cyan : Brushes.Red;
            }
            return value;
        }

        public object ConvertBack(object value, Type targetType, object parameter, CultureInfo culture)
        {
            throw new NotSupportedException();
        }
    }

    public class BoolReverseConverter : IValueConverter
    {
        public object Convert(object value, Type targetType, object parameter, CultureInfo culture)
        {
            if (value is bool v)
            {
                return !v;
            }
            return value;
        }

        public object ConvertBack(object value, Type targetType, object parameter, CultureInfo culture)
        {
            throw new NotSupportedException();
        }
    }


    public class EmptyToDefaultConverter : IValueConverter
    {
        public object Convert(object value, Type targetType, object parameter, CultureInfo culture)
        {
            // 使用 ConverterParameter 作为默认值
            var defaultValue = parameter?.ToString() ?? "默认值"; // 如果没有参数，使用通用默认值

            if (value == null || string.IsNullOrWhiteSpace(value.ToString()))
            {
                return defaultValue;
            }

            return value;
        }

        public object ConvertBack(object value, Type targetType, object parameter, CultureInfo culture)
        {
            var stringValue = value as string;
            // 若值等于默认值时，回写为 null 或者其他设定值
            if (stringValue == parameter as string)
            {
                return null; // 或者设置为某一指定值
            }

            return stringValue;
        }
    }
    public class ResultToBackgroundConverter : IValueConverter
    {        public object Convert(object value, Type targetType, object parameter, CultureInfo culture)
        {
            if (value is string results)
            {
                if (results == "" || results == " ")
                {
                    return Brushes.Gray;
                }
                else if (results.Contains("NG"))
                {
                    return Brushes.Red;
                }
                else if (results.Contains("OK"))
                {
                    return Brushes.LawnGreen;
                }
            }
            else if (value is null)
            {
                return Brushes.Gray;
            }
            if (int.Parse(value.ToString()) is int result)
            {
                if (result == 0)
                {
                    return Brushes.Gray;
                }
                else if (result == 1)
                {
                    return Brushes.LawnGreen;
                }
                else if (result == 2)
                {
                    return Brushes.Red;
                }
                else if (result == 3)
                {
                    return Brushes.Yellow;
                }
            }
            return Brushes.White;
        }

        public object ConvertBack(object value, Type targetType, object parameter, CultureInfo culture)
        {
            throw new NotImplementedException();
        }
    }

    /// <summary>
    /// 托盘电芯结果 → 格子背景色：0-5 用固定配色，101及以上按“分档配置”里配置的颜色    //2026-11-16
    /// </summary>
    public class GradeResultToBrushConvert : IValueConverter
    {
        private static readonly object ColorLock = new object();
        private static List<GradeConfigItem> gradeConfigs;
        private static DateTime configTime;
        private static readonly Dictionary<string, SolidColorBrush> BrushCache = new Dictionary<string, SolidColorBrush>();

        public object Convert(object value, Type targetType, object parameter, CultureInfo culture)
        {
            var result = value?.ToString();

            // 通用状态色，与原托盘 DataTrigger 保持一致
            switch (result)
            {
                case "0": return Brushes.White;
                case "1": return Brushes.Lime;
                case "2": return Brushes.Orange;
                case "3": return Brushes.Red;
                case "4": return Brushes.Purple;
                case "5": return Brushes.Red;
            }

            var color = GetGradeColor(result);
            return CreateBrush(color);
        }

        public object ConvertBack(object value, Type targetType, object parameter, CultureInfo culture)
        {
            throw new NotSupportedException();
        }

        /// <summary>按PLC档位值从“分档配置”里取颜色（配置改动后自动重新读取）</summary>
        private static string GetGradeColor(string plcGrade)
        {
            if (string.IsNullOrWhiteSpace(plcGrade)) return null;

            try
            {
                var path = System.IO.Path.Combine(System.IO.Directory.GetCurrentDirectory(), "Config_GradingMachineConfig.json");
                if (!System.IO.File.Exists(path)) return null;

                var writeTime = System.IO.File.GetLastWriteTime(path);
                lock (ColorLock)
                {
                    if (gradeConfigs == null || writeTime != configTime)
                    {
                        var config = JsonHelper.ReadJson<JSH.Device.Configs.GradingMachineConfig.GradingMachineConfig>(path, false);
                        gradeConfigs = config?.GradeConfigs;
                        configTime = writeTime;
                    }
                }
                return gradeConfigs?.FirstOrDefault(g => g.PlcGrade == plcGrade)?.Color;
            }
            catch
            {
                return null;
            }
        }

        private static SolidColorBrush CreateBrush(string color)
        {
            if (string.IsNullOrWhiteSpace(color)) return Brushes.White;
            lock (ColorLock)
            {
                if (BrushCache.TryGetValue(color, out var brush)) return brush;
                try
                {
                    brush = new SolidColorBrush((Color)ColorConverter.ConvertFromString(color));
                }
                catch
                {
                    brush = Brushes.White;
                }
                BrushCache[color] = brush;
                return brush;
            }
        }
    }
}
