using Communication;
using DocumentFormat.OpenXml.Bibliography;
using JSH.Device.Controls;
using JSH.Device.ViewModel;
using Newtonsoft.Json.Linq;
using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Dynamic;
using System.Linq;
using System.Reflection;
using System.Reflection.Emit;
using System.Text;
using System.Threading.Tasks;
using System.Windows;
using System.Windows.Controls;
using System.Windows.Data;
using System.Windows.Documents;
using System.Windows.Input;
using System.Windows.Media;
using System.Windows.Media.Imaging;
using System.Windows.Navigation;
using System.Windows.Shapes;
using static JSH.Device.View.InternalView.FormulaEngine;

namespace JSH.Device.View.InternalView
{
    /// <summary>
    /// CalculateConfigView.xaml 的交互逻辑
    /// </summary>
    public partial class CalculateConfigView : VMControl
    {
        public List<char> Signs { get; set; } = new List<char>() { '+', '-', '*', '/', '%' };
        public List<string> Brackes { get; set; } = new List<string>() { "(", ")" };
        public List<string> CalcObjects { get => calcObjects; set => calcObjects = value; }
        public string SelectedObj { get; set; }
        public string CalcSign { get; set; } = "+";
        public string Bracket { get; set; }
        public string ConstValue { get; set; } = "0";
        public string FinalFormula { get => finalFormula; set => SetProperty(ref finalFormula, value); }
        public ICommand OnAddObj { get; set; }
        public ICommand OnAddSign { get; set; }
        public ICommand OnAddBracket { get; set; }
        public ICommand OnAddConst { get; set; }
        public ICommand OnRemovePart { get; set; }
        public ICommand OnCalculate { get; set; }

        public double ResultValue { get => reulstValue; set => SetProperty(ref reulstValue,value); }

        public object InstanceObj { get => instanceObj; set => SetProperty(ref instanceObj, value); }
        private Type targetType;
        private List<string> formualPart;
        private string finalFormula = "(A+b)% c";
        private List<string> calcObjects = new List<string> { "计算对象1", "计算对象2" };
        private object instanceObj;
        private double reulstValue;

        public CalculateConfigView()
        {
            InitializeComponent();
        }
        public CalculateConfigView(Type type,string formual)
        {
            targetType = type;
            FinalFormula = formual;
            CalcObjects = targetType.GetNumericPropertyNames();
            OnAddObj = new RelayCommand(AddObj);
            OnAddSign = new RelayCommand(AddSign);
            OnAddBracket = new RelayCommand(AddBracket);
            OnAddConst = new RelayCommand(AddConst);
            OnRemovePart = new RelayCommand(RemovePart);
            OnCalculate = new   RelayCommand(Calculate);
            formualPart = formual.Split(' ').ToList();  
            DataContext = this;
            InstanceObj = targetType.CreateRuntimeObject();
            InitializeComponent();
        }

        private void RemovePart(object obj)
        {
            if (formualPart.Count > 0)
            { 
                formualPart.RemoveAt(formualPart.Count - 1);
            }
            FinalFormula = string.Join(" ", formualPart.ToArray());
        }

        private void AddConst(object obj)
        {
            AddToFormula(ConstValue);
        }

        private void AddBracket(object obj)
        {
            AddToFormula(Bracket);
        }

        public void AddObj(object sender)
        {
            AddToFormula(SelectedObj);
        }
        public void AddSign(object sender)
        {
            AddToFormula(CalcSign);
        }

        private void AddToFormula(string value)
        {
            formualPart.Add(value);
            FinalFormula = string.Join(" ", formualPart.ToArray());
        }

        public void Calculate(object sender)
        {
            try
            {
                var tokens = Tokenize(FinalFormula);
                ValidateTokens(tokens, targetType);
                var rpn = ToRpn(tokens);
                ResultValue = EvaluateRpn(rpn, InstanceObj);
            }
            catch (FormulaException ex)
            {
                MessageBox.Show(ex.Message);
            }
            catch (Exception ex)
            {
                MessageBox.Show($"错误：{ex.Message}\r\n{ex.StackTrace}\r\b{ex.Source}");
            }
           
        }
    }

    public static class FormulaEngine
    {
        #region 公式引擎
        static readonly Dictionary<string, int> OperatorPriority = new Dictionary<string, int>()
        {
            { "+", 1 },
            { "-", 1 },
            { "*", 2 },
            { "/", 2 },
            { "%", 2 }
        };
        public enum TokenType
        {
            Number,     // 常量
            Variable,   // A / B / Price
            Operator,   // + - * / %
            LeftParen,  // (
            RightParen  // )
        }

        public class Token
        {
            public TokenType Type { get; set; }
            public string Value { get; set; }
        }
        /// <summary>
        /// 传入对应的公式 和实例，如果计算失败会返回-1，和错误信息
        /// </summary>
        /// <param name="formual"></param>
        /// <param name="entity"></param>
        /// <param name="errMsg"></param>
        /// <returns></returns>
        public static double CalculateValue(string formual, object entity, out string errMsg)
        {
            try
            {
                errMsg = string.Empty;
                var tokens = Tokenize(formual);
                ValidateTokens(tokens, entity.GetType());
                var rpn = ToRpn(tokens);
                return EvaluateRpn(rpn, entity);
            }
            catch (Exception ex)
            {
                errMsg = ex.Message;
                return -1;
            }
        }
        public class FormulaException : Exception
        {
            public int TokenIndex { get; }

            public FormulaException(string message, int tokenIndex)
                : base($"[Token {tokenIndex}] {message}")
            {
                TokenIndex = tokenIndex;
            }
        }

        public static List<Token> Tokenize(string formula)
        {
            var tokens = new List<Token>();
            var sb = new StringBuilder();

            for (int i = 0; i < formula.Length; i++)
            {
                char c = formula[i];

                if (char.IsWhiteSpace(c))
                    continue;

                if (char.IsLetter(c))
                {
                    sb.Clear();
                    while (i < formula.Length && char.IsLetterOrDigit(formula[i]))
                        sb.Append(formula[i++]);
                    i--;

                    tokens.Add(new Token { Type = TokenType.Variable, Value = sb.ToString() });
                }
                else if (char.IsDigit(c))
                {
                    sb.Clear();
                    while (i < formula.Length && (char.IsDigit(formula[i]) || formula[i] == '.'))
                        sb.Append(formula[i++]);
                    i--;

                    tokens.Add(new Token { Type = TokenType.Number, Value = sb.ToString() });
                }
                else if ("+-*/%".Contains(c))
                {
                    tokens.Add(new Token { Type = TokenType.Operator, Value = c.ToString() });
                }
                else if (c == '(')
                {
                    tokens.Add(new Token { Type = TokenType.LeftParen, Value = "(" });
                }
                else if (c == ')')
                {
                    tokens.Add(new Token { Type = TokenType.RightParen, Value = ")" });
                }
                else
                {
                    throw new Exception($"非法字符: {c}");
                }
            }

            return tokens;
        }
        public static void ValidateTokens(List<Token> tokens, Type targetType)
        {
            var props = targetType.GetNumericPropertyNames().ToHashSet();
            int balance = 0;

            for (int i = 0; i < tokens.Count; i++)
            {
                var t = tokens[i];

                if (t.Type == TokenType.LeftParen) balance++;
                if (t.Type == TokenType.RightParen) balance--;

                if (balance < 0)
                    throw new FormulaException("右括号多余", i);

                if (t.Type == TokenType.Variable && !props.Contains(t.Value))
                    throw new FormulaException($"未知字段 '{t.Value}'", i);

                // 连续运算符
                if (t.Type == TokenType.Operator &&
                    i > 0 &&
                    tokens[i - 1].Type == TokenType.Operator)
                {
                    throw new FormulaException("连续运算符", i);
                }
            }

            if (balance != 0)
                throw new FormulaException("括号不匹配", tokens.Count - 1);
        }

        public static List<Token> ToRpn(List<Token> tokens)
        {
            var output = new List<Token>();
            var stack = new Stack<Token>();

            for (int i = 0; i < tokens.Count; i++)
            {
                var token = tokens[i];

                switch (token.Type)
                {
                    case TokenType.Number:
                    case TokenType.Variable:
                        output.Add(token);
                        break;

                    case TokenType.Operator:
                        while (stack.Count > 0 &&
                               stack.Peek().Type == TokenType.Operator &&
                               OperatorPriority[stack.Peek().Value] >= OperatorPriority[token.Value])
                        {
                            output.Add(stack.Pop());
                        }
                        stack.Push(token);
                        break;

                    case TokenType.LeftParen:
                        stack.Push(token);
                        break;

                    case TokenType.RightParen:
                        if (!stack.Any(t => t.Type == TokenType.LeftParen))
                            throw new FormulaException("缺少左括号", i);

                        while (stack.Peek().Type != TokenType.LeftParen)
                            output.Add(stack.Pop());
                        stack.Pop();
                        break;
                }
            }

            if (stack.Any(t => t.Type == TokenType.LeftParen))
                throw new FormulaException("缺少右括号", tokens.Count - 1);

            while (stack.Count > 0)
                output.Add(stack.Pop());

            return output;
        }

        public static double EvaluateRpn(List<Token> rpn, object instance)
        {
            var stack = new Stack<double>();
            var type = instance.GetType();
            for (int i = 0; i < rpn.Count; i++)
            {
                var token = rpn[i];

                if (token.Type == TokenType.Number)
                {
                    stack.Push(double.Parse(token.Value));
                }
                else if (token.Type == TokenType.Variable)
                {
                    var pi = type.GetProperty(token.Value);
                    if (pi == null)
                        throw new FormulaException($"字段不存在 '{token.Value}'", i);

                    stack.Push(Convert.ToDouble(pi.GetValue(instance)));
                }
                else if (token.Type == TokenType.Operator)
                {
                    if (stack.Count < 2)
                        throw new FormulaException("运算符缺少操作数", i);

                    var b = stack.Pop();
                    var a = stack.Pop();

                    switch (token.Value)
                    {
                        case "+": stack.Push(a + b); break;
                        case "-": stack.Push(a - b); break;
                        case "*": stack.Push(a * b); break;
                        case "/": stack.Push(a / b); break;
                        case "%": stack.Push(a % b); break;
                        default:
                            throw new ArgumentException("Invalid operator");
                    }
                }
            }
            if (stack.Count != 1)
                throw new FormulaException("表达式不完整", rpn.Count - 1);
            return stack.Pop();
        }

        #endregion
    }
    public static class TypeExtend
    {
        public static bool IsNumericType(Type type)
        {
            type = Nullable.GetUnderlyingType(type) ?? type;
            return type == typeof(byte)
                || type == typeof(sbyte)
                || type == typeof(short)
                || type == typeof(ushort)
                || type == typeof(int)
                || type == typeof(uint)
                || type == typeof(long)
                || type == typeof(ulong)
                || type == typeof(float)
                || type == typeof(double)
                || type == typeof(decimal);
        }
        public static List<string> GetNumericPropertyNames(this Type type)
        {
            return type.GetProperties()
                .Where(p => IsNumericType(p.PropertyType))
                .Select(p => p.Name)
                .ToList();
        }
        public static object CreateRuntimeObject(this Type sourceType)
        {
            var asmName = new AssemblyName("DynamicRuntimeAssembly");
            var asmBuilder = AssemblyBuilder.DefineDynamicAssembly(asmName, AssemblyBuilderAccess.Run);
            var moduleBuilder = asmBuilder.DefineDynamicModule("MainModule");

            var typeBuilder = moduleBuilder.DefineType(
                "演算实体对象",
                TypeAttributes.Public | TypeAttributes.Class
            );

            foreach (var prop in sourceType.GetProperties())
            {
                var propType = Nullable.GetUnderlyingType(prop.PropertyType) ?? prop.PropertyType;
                if (!IsNumericType(propType)) continue;

                CreateAutoProperty(typeBuilder, prop);
            } 
            var runtimeType = typeBuilder.CreateType();
            return Activator.CreateInstance(runtimeType);
        }
        private static void CreateAutoProperty(
     TypeBuilder typeBuilder,
     PropertyInfo sourceProperty)
        {
            string propertyName = sourceProperty.Name;
            Type propertyType = Nullable.GetUnderlyingType(sourceProperty.PropertyType)
                                ?? sourceProperty.PropertyType;

            // backing field
            var field = typeBuilder.DefineField(
                "_" + propertyName,
                propertyType,
                FieldAttributes.Private);

            // property
            var propBuilder = typeBuilder.DefineProperty(
                propertyName,
                PropertyAttributes.HasDefault,
                propertyType,
                null);

            // getter
            var getter = typeBuilder.DefineMethod(
                "get_" + propertyName,
                MethodAttributes.Public | MethodAttributes.SpecialName | MethodAttributes.HideBySig,
                propertyType,
                Type.EmptyTypes);

            var ilGet = getter.GetILGenerator();
            ilGet.Emit(OpCodes.Ldarg_0);
            ilGet.Emit(OpCodes.Ldfld, field);
            ilGet.Emit(OpCodes.Ret);

            // setter
            var setter = typeBuilder.DefineMethod(
                "set_" + propertyName,
                MethodAttributes.Public | MethodAttributes.SpecialName | MethodAttributes.HideBySig,
                null,
                new[] { propertyType });

            var ilSet = setter.GetILGenerator();
            ilSet.Emit(OpCodes.Ldarg_0);
            ilSet.Emit(OpCodes.Ldarg_1);
            ilSet.Emit(OpCodes.Stfld, field);
            ilSet.Emit(OpCodes.Ret);

            propBuilder.SetGetMethod(getter);
            propBuilder.SetSetMethod(setter);

            //特性添加
            var displayNameAttr = sourceProperty
                .GetCustomAttribute<DisplayNameAttribute>();

            if (displayNameAttr != null)
            {
                var ctor = typeof(DisplayNameAttribute)
                    .GetConstructor(new[] { typeof(string) });

                var attrBuilder = new CustomAttributeBuilder(
                    ctor,
                    new object[] { displayNameAttr.DisplayName + $"[{sourceProperty.Name}]" });

                propBuilder.SetCustomAttribute(attrBuilder);
            }

            var lca = typeof(LCategoryAttribute).GetConstructor(new[] { typeof(string) });
            var lcaBuilder = new CustomAttributeBuilder(lca, new object[] { "演算参数" });
            propBuilder.SetCustomAttribute(lcaBuilder);
        }


        public static List<string> GetNumericPropertyNames<T>()
        {
            return typeof(T).GetProperties()
                .Where(p => IsNumericType(p.PropertyType))
                .Select(p => p.Name)
                .ToList();
        }

    }
}
