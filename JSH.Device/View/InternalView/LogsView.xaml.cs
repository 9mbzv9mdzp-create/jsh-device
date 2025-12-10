using ICSharpCode.AvalonEdit.Document;
using JSH.Device.Controls;
using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Text;
using System.Threading;
using System.Threading.Tasks;
using System.Windows;
using System.Windows.Controls;
using System.Windows.Data;
using System.Windows.Documents;
using System.Windows.Input;
using System.Windows.Markup;
using System.Windows.Media;
using System.Windows.Media.Imaging;
using System.Windows.Navigation;
using System.Windows.Shapes; 
namespace JSH.Device.View.InternalView
{ 
    public class LogsConfigData
    { 
        public string FilePath { get; set; }
    }
    /// <summary>
    /// LogsView.xaml 的交互逻辑
    /// </summary>
    public partial class LogsView : VMControl, IAutoInjectTransient
    {
        private LogsConfigData logsconfig;
        public LogsConfigData LogsConfig { get => logsconfig; set => SetProperty(ref logsconfig, value); }
        public LogsView()
        {
            InitializeComponent();
            Loaded += (s, e) =>
            {
                if (!(Tag is LogsConfigData data))
                {
                    ShowError("加载失败,传入的DataContext不是 `LogsConfigData`");
                    return;
                }
                if (data.FilePath == null)
                {
                    ShowError("加载失败,传入空的配置对象");
                    return;
                }
                LogsConfig = data;
                LoadMenu();
            };
        }

        void LoadMenu()
        {
            // 判断路径是否存在
            if (Directory.Exists(logsconfig.FilePath))
            {
                // 清空文件树视图
                FileTreeView.Items.Clear();
                // 创建根节点
                var root = new TreeViewItem { Header = logsconfig.FilePath };
                // 将根节点添加到文件树视图中
                FileTreeView.Items.Add(root);
                // 加载文件
                LoadFiles(root, logsconfig.FilePath);
            }
            else
                // 路径不存在，显示提示信息
                GlobalPara.ShowSnackbar("提示", "路径不存在！", false);
        }
        void LoadFiles(TreeViewItem parent, string path)
        {
            // 获取指定路径下的所有子目录
            foreach (var directory in Directory.GetDirectories(path))
            {
                // 创建目录节点
                var dirItem = new TreeViewItem { Header = System.IO.Path.GetFileName(directory) };
                // 将目录节点添加到父节点中
                parent.Items.Add(dirItem);
                // 递归加载子目录
                LoadFiles(dirItem, directory);
            }

            // 获取指定路径下的所有文件
            foreach (var file in Directory.GetFiles(path))
            {
                // 创建文件节点
                parent.Items.Add(new TreeViewItem { Header = System.IO.Path.GetFileName(file), Tag = file });
            }
        }
        private CancellationTokenSource _cts;
        private const int MaxFileSizeMB = 20; // 设置最大文件大小限制
        private DateTime _lastClickTime = DateTime.MinValue;
        private const int MinIntervalMs = 500; // 设置最小点击间隔为500ms

        private async void FileTreeView_SelectedItemChanged(object sender, RoutedPropertyChangedEventArgs<object> e)
        {
            var currentTime = DateTime.Now;
            if ((currentTime - _lastClickTime).TotalMilliseconds < MinIntervalMs)
                return;

            _lastClickTime = currentTime;
            _cts?.Cancel();
            _cts = new CancellationTokenSource();

            try
            {
                var selectedItem = e.NewValue as TreeViewItem;
                if (selectedItem?.Tag is string filePath)
                {
                    if (System.IO.Path.GetExtension(filePath).Equals(".txt", StringComparison.OrdinalIgnoreCase))
                    {
                        await LoadFileContentAsync(filePath, _cts.Token);
                    }
                    else
                    {
                        AvalonEditor.Text = "非文本文件，无法显示内容。";
                    }
                }
            }
            catch (OperationCanceledException) { }
            catch (Exception ex)
            {
                AvalonEditor.Text = $"错误: {ex.Message}";
            }
        }
        private async Task LoadFileContentAsync(string filePath, CancellationToken ct)
        {
            try
            {
                var fileInfo = new FileInfo(filePath);
                if (fileInfo.Length > MaxFileSizeMB * 1024 * 1024)
                {
                    AvalonEditor.Text = $"文件过大，超过{MaxFileSizeMB}MB限制";
                    return;
                }
                string content = await Task.Run(() =>
                {
                    ct.ThrowIfCancellationRequested();
                    return File.ReadAllText(filePath);
                }, ct);

                await Dispatcher.InvokeAsync(() =>
                {
                    ct.ThrowIfCancellationRequested();
                    AvalonEditor.Document = null;
                    GC.Collect();
                    AvalonEditor.Document = new TextDocument(content);
                });
            }
            catch (OperationCanceledException)
            {
                Dispatcher.Invoke(() =>
                    AvalonEditor.Document = new TextDocument("操作已取消"));
            }
            catch (OutOfMemoryException)
            {
                Dispatcher.Invoke(() =>
                    AvalonEditor.Document = new TextDocument("内存不足，无法加载大文件"));
            }
            catch (Exception ex)
            {
                Dispatcher.Invoke(() =>
                    AvalonEditor.Document = new TextDocument($"错误: {ex.Message}"));
            }
        }
        private int _lastFoundIndex = -1; 
        private void SearchButton_Click(object sender, RoutedEventArgs e)
        {
            // 获取搜索框中的内容
            string selectedSuggestion = TextContent.Text;
            if (!string.IsNullOrEmpty(selectedSuggestion))
            {
                // 获取文本框中的内容
                string content = AvalonEditor.Text;
                // 在文本框中查找匹配内容
                int index = content.IndexOf(selectedSuggestion, _lastFoundIndex + 1, StringComparison.OrdinalIgnoreCase);
                if (index >= 0)
                {
                    // 将文本框设置为焦点
                    AvalonEditor.Focus();
                    // 计算匹配内容的行号
                    int lineNumber = content.Substring(0, index).Count(c => c == '\n') + 1;
                    // 滚动到匹配内容的行
                    AvalonEditor.ScrollToVerticalOffset(GetVerticalOffsetForLine(content, lineNumber));
                    // 选中匹配内容
                    AvalonEditor.Select(index, selectedSuggestion.Length);
                    // 更新布局
                    AvalonEditor.UpdateLayout();
                    // 更新上次匹配位置的索引
                    _lastFoundIndex = index + selectedSuggestion.Length;
                }
                else
                {
                    // 未找到匹配内容，显示提示信息
                    _lastFoundIndex = -1;
                    GlobalPara.ShowSnackbar("提示", "未找到匹配内容！", false);
                }
            }
        }
        private double GetVerticalOffsetForLine(string text, int lineNumber)
        {
            // 计算文本框中的总行数
            int lineCount = text.Split(new[] { "\r\n", "\r", "\n" }, StringSplitOptions.None).Length;
            // 计算文本框的可滚动高度
            double scrollableHeight = AvalonEditor.ExtentHeight;
            // 计算匹配内容的行偏移量
            double lineOffset = (lineNumber > 2 ? lineNumber - 2 : lineNumber - 1) * (scrollableHeight / lineCount);
            // 返回行偏移量
            return lineOffset;
        }

        private void TextContent_KeyDown(object sender, KeyEventArgs e)
        {
            // 按下回车键时，触发搜索按钮的点击事件
            if (e.Key == Key.Enter)
            {
                SearchButton_Click(null, null);
            }
        }
    }
}
