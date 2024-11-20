using System;
using System.Collections.Generic;
using System.Diagnostics;
using System.Linq; 
using System.Runtime.InteropServices;
using System.Text;
using System.Threading.Tasks;

namespace JSH.Device.Controls
{
    public class UnityApp:System.Windows.Forms.Control
    {
        private Process _process;
        [DllImport("User32.dll")]
        static extern bool MoveWindow(IntPtr handle, int x, int y, int width, int height, bool redraw);

        internal delegate int WindowEnumProc(IntPtr hwnd, IntPtr lparam);
        [DllImport("user32.dll")]
        internal static extern bool EnumChildWindows(IntPtr hwnd, WindowEnumProc func, IntPtr lParam);

        [DllImport("user32.dll")]
        static extern int SendMessage(IntPtr hWnd, int msg, IntPtr wParam, IntPtr lParam);
        private IntPtr programHWND = IntPtr.Zero;
        private IntPtr lparam = IntPtr.Zero;

        private const int WM_ACTIVATE = 0x0006;
        private readonly IntPtr WA_ACTIVE = new IntPtr(1);
        private readonly IntPtr WA_INACTIVE = new IntPtr(0);
        // 定义 SetWindowPos 函数中的参数
        private const uint SWP_NOSIZE = 0x0001;
        private const uint SWP_NOZORDER = 0x0004;
    
        public UnityApp()
        { 
            
        }

        private void UnityApp_SizeChanged(object sender, EventArgs e)
        {
            MoveWindow(programHWND, 0, 0, Width, Height, true);
        }

        public void StartUnityApp()
        { 
            //var path = @"D:\u3d\Digital6000Release\Digital6000.exe";
            var path = @"D:\u3d\Debug\Warehouse\Warehouse.exe";
            _process = new Process
            {
                StartInfo =
                {
                    FileName = path,
                    Arguments = "-parentHWND " + Handle.ToInt32() + " " + Environment.CommandLine,
                    UseShellExecute = true,
                    CreateNoWindow = true,
                    //WindowStyle = ProcessWindowStyle.Hidden
                }
            };
            _process.Start();
            _process.WaitForInputIdle();
            EnumChildWindows(Handle, WindowEnum, IntPtr.Zero);

            SizeChanged -= UnityApp_SizeChanged;
            SizeChanged += UnityApp_SizeChanged;
            Task.Run(async () =>
            {

                await Task.Delay(500);
                MoveWindow(programHWND, 0, 0, Width, Height, true);
            });
        }

        public void Kill()
        {
            _process?.Kill();
            _process?.Dispose();
            _process = null;
        }

        public void DeactivateWindow()
        {
            _ = SendMessage(programHWND, WM_ACTIVATE, WA_INACTIVE, IntPtr.Zero);
        }

        public void ActivateWindow()
        {
            _ = SendMessage(programHWND, WM_ACTIVATE, WA_ACTIVE, IntPtr.Zero);
        
        }
        private int WindowEnum(IntPtr hwnd, IntPtr lparam)
        {
            programHWND = hwnd;
            return 0;
        }
        protected override void Dispose(bool disposing)
        {
            if (_process != null)
            {
                _process.Kill();
                _process.Dispose();
                _process = null;
            }

            base.Dispose(disposing);
        }
    }
}
