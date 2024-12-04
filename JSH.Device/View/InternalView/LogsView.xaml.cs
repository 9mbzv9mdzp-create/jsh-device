using JSH.Device.Controls;
using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Text;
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
            if (Directory.Exists(logsconfig.FilePath))
            {
                FileTreeView.Items.Clear();
                var root = new TreeViewItem { Header = logsconfig.FilePath };
                FileTreeView.Items.Add(root);
                LoadFiles(root, logsconfig.FilePath);
            }
            else
                GlobalPara.ShowSnackbar("提示", "路径不存在！");
        }
        void LoadFiles(TreeViewItem parent, string path)
        {
            foreach (var directory in Directory.GetDirectories(path))
            {
                var dirItem = new TreeViewItem { Header = System.IO.Path.GetFileName(directory) };
                parent.Items.Add(dirItem);
                LoadFiles(dirItem, directory);
            }

            foreach (var file in Directory.GetFiles(path))
            {
                parent.Items.Add(new TreeViewItem { Header = System.IO.Path.GetFileName(file), Tag = file });
            }
        }
        private void FileTreeView_SelectedItemChanged(object sender, RoutedPropertyChangedEventArgs<object> e)
        {
            var selectedItem = e.NewValue as TreeViewItem;
            if (selectedItem != null && selectedItem.Tag is string filePath)
            {
                if (System.IO.Path.GetExtension(filePath).Equals(".txt", StringComparison.OrdinalIgnoreCase))
                {
                    ContentTextBox.Text = File.ReadAllText(filePath);
                }
                else
                {
                    ContentTextBox.Text = "非文本文件，无法显示内容。";
                }
            }
        }
        private int _lastFoundIndex = -1; 
        private void SearchButton_Click(object sender, RoutedEventArgs e)
        {
            string selectedSuggestion = TextContent.Text;
            if (!string.IsNullOrEmpty(selectedSuggestion))
            {
                string content = ContentTextBox.Text;
                int index = content.IndexOf(selectedSuggestion, _lastFoundIndex + 1, StringComparison.OrdinalIgnoreCase);
                if (index >= 0)
                {
                    ContentTextBox.Focus();
                    int lineNumber = content.Substring(0, index).Count(c => c == '\n') + 1;
                    ContentTextBox.ScrollToVerticalOffset(GetVerticalOffsetForLine(content, lineNumber));
                    ContentTextBox.Select(index, selectedSuggestion.Length);
                    ContentTextBox.UpdateLayout();
                    _lastFoundIndex = index + selectedSuggestion.Length;
                }
                else
                {
                    _lastFoundIndex = -1;
                    GlobalPara.ShowSnackbar("提示", "未找到匹配内容！");
                }
            }
        }
        private double GetVerticalOffsetForLine(string text, int lineNumber)
        {
            int lineCount = text.Split(new[] { "\r\n", "\r", "\n" }, StringSplitOptions.None).Length;
            double scrollableHeight = ContentTextBox.ExtentHeight;
            double lineOffset = (lineNumber > 2 ? lineNumber - 2 : lineNumber - 1) * (scrollableHeight / lineCount);
            return lineOffset;
        }

        private void TextContent_KeyDown(object sender, KeyEventArgs e)
        {
            if (e.Key == Key.Enter)
            {
                SearchButton_Click(null, null);
            }
        }
    }
}
