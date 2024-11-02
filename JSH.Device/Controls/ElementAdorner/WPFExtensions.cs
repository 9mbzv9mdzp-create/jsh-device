using System;
using System.Collections.Generic;
using System.Windows;
using System.Windows.Interop;
using System.Windows.Media;

namespace Controls
{
    public static class WPFExtensions
    {
        public static void ToggleUIVisable(this FrameworkElement fe)
        {
            if (fe == null) return;
            fe.Visibility = fe.Visibility == Visibility.Visible ? Visibility.Collapsed : Visibility.Visible;
        }
        public static IEnumerable<T> FindVisualChildren<T>(this DependencyObject depObj) where T : DependencyObject
        {
            if (depObj != null)
            {
                for (int i = 0; i < VisualTreeHelper.GetChildrenCount(depObj); i++)
                {
                    DependencyObject child = VisualTreeHelper.GetChild(depObj, i);
                    if (child != null && child is T t)
                    {
                        yield return t;
                    }

                    foreach (T childOfChild in FindVisualChildren<T>(child))
                    {
                        yield return childOfChild;
                    }
                }
            }
        }
        public static Window FindParentWindow(this DependencyObject control)
        {
            var parent = VisualTreeHelper.GetParent(control);

            // 如果找到了父级并且父级是窗口，返回该窗口
            if (parent is Window window)
            {
                return window;
            }
            // 如果未找到父级或者父级不是窗口，则继续递归查找
            else if (parent != null)
            {
                return FindParentWindow(parent);
            }
            else
            {
                return null; // 如果递归到顶层仍未找到窗口，则返回null
            }
        }

        /// <summary>
        /// 获取这个控件的句柄
        /// </summary>
        /// <param name="control"></param>
        /// <returns></returns>
        public static IntPtr GetControlHandle(this FrameworkElement control)
        {
            var source = (HwndSource)PresentationSource.FromVisual(control);
            return source?.Handle ?? IntPtr.Zero;
        }
    }
}
