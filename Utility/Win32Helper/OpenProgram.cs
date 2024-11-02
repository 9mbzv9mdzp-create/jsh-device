using System;
using System.Collections.Generic;
using System.Diagnostics;
using System.Linq;
using System.Runtime.InteropServices;
using System.Text;
using System.Threading.Tasks;
using System.Windows;

namespace Utility.Win32Helper
{
    public class OpenProgram
    {

        [DllImport("User32.dll")]
        static extern bool MoveWindow(IntPtr handle, int x, int y, int width, int height, bool redraw);

        internal delegate int WindowEnumProc(IntPtr hwnd, IntPtr lparam);
        [DllImport("user32.dll")]
        internal static extern bool EnumChildWindows(IntPtr hwnd, WindowEnumProc func, IntPtr lParam);

        [DllImport("user32.dll")]
        static extern int SendMessage(IntPtr hWnd, int msg, IntPtr wParam, IntPtr lParam);

        private Process process;
        private IntPtr programHWND = IntPtr.Zero;
        private IntPtr lparam = IntPtr.Zero;

        private const int WM_ACTIVATE = 0x0006;
        private readonly IntPtr WA_ACTIVE = new IntPtr(1);
        private readonly IntPtr WA_INACTIVE = new IntPtr(0);
        // 定义 SetWindowPos 函数中的参数
        private const uint SWP_NOSIZE = 0x0001;
        private const uint SWP_NOZORDER = 0x0004;

        public IntPtr Depend { get; private set; }

        public string ProgramPath { get; private set; }
        public int Width { get; private set; }
        public int Height { get; private set; }
        public OpenProgram(IntPtr depend, string path)
        {
            Depend = depend;
            ProgramPath = path;
            if (depend == IntPtr.Zero)
            {
                throw new Exception($"'{depend}'不能为空！");
            }

            process = new Process();
    
        }

        public void Start()
        {
            var handle = Depend;
            process.StartInfo.FileName = ProgramPath;
            process.StartInfo.Arguments = "-parentHWND " + handle.ToInt32() + " " + Environment.CommandLine;
            process.StartInfo.UseShellExecute = true;
            process.StartInfo.CreateNoWindow = true;
            process.Start();
            process.WaitForInputIdle();
            EnumChildWindows(handle, WindowEnum, IntPtr.Zero);
            ActivateWindow(500, 500);
            SetPosition(300, 10);
        }
        public void Kill()
        {
            process.Kill();
        }
        private int WindowEnum(IntPtr hwnd, IntPtr lparam)
        {
            programHWND = hwnd; 
            return 0;
        }
        public void ActivateWindow(int width,int height)
        {
            Width = width; Height = height;
            ActivateWindow();
        }
        internal void ActivateWindow()
        { 
            _ = SendMessage(programHWND, WM_ACTIVATE, WA_ACTIVE, IntPtr.Zero);
            SetBounds(Width, Height); 
        }
        public void DeactivateWindow()
        {
            _= SendMessage(programHWND, WM_ACTIVATE, WA_INACTIVE, IntPtr.Zero);
        }
        public void SetBounds(int width, int height)
        {
            if (process == null)
                return;

            if (programHWND == IntPtr.Zero)
                return;

            if (width <= 0 || height <= 0)
                return;
            Width = width; Height = height;
            MoveWindow(programHWND, 5, 5, Width, Height, true); 
        }

        public void SetPosition(int x, int y)
        {
            if (process == null)
                return;
         
            if (programHWND == IntPtr.Zero)
                return;

            if (x <= 0 || y <= 0)
                return; 
            MoveWindow(programHWND,x, y, Width, Height, true);
        }
    }
}
