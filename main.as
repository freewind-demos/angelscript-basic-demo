// AngelScript 基础功能演示
// 展示变量、函数、控制流、数组等基础功能

void main()
{
    Print("=== AngelScript 基础功能演示 ===\n");

    // 1. 变量和数据类型
    DemoVariables();

    // 2. 运算符
    DemoOperators();

    // 3. 控制流
    DemoControlFlow();

    // 4. 函数
    DemoFunctions();

    // 5. 数组
    DemoArrays();

    // 6. 类和对象
    DemoClasses();
}

void DemoVariables()
{
    Print("--- 变量和数据类型 ---\n");

    // 整数
    int age = 25;
    Print("整数: " + age + "\n");

    // 浮点数
    float height = 175.5f;
    Print("浮点数: " + height + "\n");

    // 字符串
    string name = "Alice";
    Print("字符串: " + name + "\n");

    // 布尔值
    bool isStudent = true;
    Print("布尔值: " + isStudent + "\n");

    // 类型推断 (使用 auto)
    auto inferred = "类型推断";
    Print("类型推断: " + inferred + "\n");
}

void DemoOperators()
{
    Print("\n--- 运算符 ---\n");

    // 算术运算符
    int a = 10;
    int b = 3;
    Print("a + b = " + (a + b) + "\n");
    Print("a - b = " + (a - b) + "\n");
    Print("a * b = " + (a * b) + "\n");
    Print("a / b = " + (a / b) + "\n");
    Print("a % b = " + (a % b) + "\n");

    // 比较运算符
    Print("a > b: " + (a > b) + "\n");
    Print("a == b: " + (a == b) + "\n");

    // 逻辑运算符
    bool x = true;
    bool y = false;
    Print("x && y: " + (x && y) + "\n");
    Print("x || y: " + (x || y) + "\n");
    Print("!x: " + (!x) + "\n");
}

void DemoControlFlow()
{
    Print("\n--- 控制流 ---\n");

    // if-else if-else
    int score = 85;
    if (score >= 90)
    {
        Print("优秀\n");
    }
    else if (score >= 80)
    {
        Print("良好\n");
    }
    else if (score >= 60)
    {
        Print("及格\n");
    }
    else
    {
        Print("需要努力\n");
    }

    // for 循环
    Print("for 循环:\n");
    for (int i = 0; i < 5; i++)
    {
        Print("  i = " + i + "\n");
    }

    // while 循环
    Print("while 循环:\n");
    int count = 0;
    while (count < 3)
    {
        Print("  count = " + count + "\n");
        count++;
    }

    // switch 语句
    Print("switch 语句:\n");
    int day = 3;
    switch (day)
    {
        case 1: Print("星期一\n"); break;
        case 2: Print("星期二\n"); break;
        case 3: Print("星期三\n"); break;
        case 4: Print("星期四\n"); break;
        case 5: Print("星期五\n"); break;
        default: Print("周末\n"); break;
    }
}

void DemoFunctions()
{
    Print("\n--- 函数 ---\n");

    // 调用函数
    int result = Add(5, 3);
    Print("Add(5, 3) = " + result + "\n");

    // 调用带默认参数的函数
    Greet("Bob");
    Greet("Charlie", "Hello");

    // 引用参数
    int num = 10;
    Increment(num);
    Print("Increment 后 num = " + num + "\n");
}

// 函数定义
int Add(int a, int b)
{
    return a + b;
}

void Greet(string name, string greeting = "Hi")
{
    Print(greeting + ", " + name + "!\n");
}

void Increment(int &inout value)
{
    value++;
}

void DemoArrays()
{
    Print("\n--- 数组 ---\n");

    // 固定大小数组
    int numbers[5] = {0, 1, 2, 3, 4};
    Print("固定数组[0]: " + numbers[0] + "\n");

    // 动态数组
    array<string> fruits = {"apple", "banana", "orange"};
    Print("动态数组: " + fruits[0] + "\n");

    // 添加元素
    fruits.InsertLast("grape");
    Print("添加后: ");
    for (uint i = 0; i < fruits.Length(); i++)
    {
        Print(fruits[i] + " ");
    }
    Print("\n");

    // 数组长度
    Print("数组长度: " + fruits.Length() + "\n");

    // 删除元素
    fruits.RemoveAt(1);
    Print("删除后: ");
    for (uint i = 0; i < fruits.Length(); i++)
    {
        Print(fruits[i] + " ");
    }
    Print("\n");
}

// 类定义
class Person
{
    string name;
    int age;
    string city;

    // 构造函数
    Person(string n, int a, string c)
    {
        name = n;
        age = a;
        city = c;
    }

    // 方法
    void Introduce()
    {
        Print("大家好，我叫 " + name + "，今年 " + age + " 岁，来自 " + city + "\n");
    }

    // 属性访问器
    string GetName() const
    {
        return name;
    }

    void SetName(const string &in n)
    {
        name = n;
    }
}

void DemoClasses()
{
    Print("\n--- 类和对象 ---\n");

    // 创建对象
    Person person("Alice", 25, "Beijing");
    person.Introduce();

    // 访问属性
    Print("姓名: " + person.GetName() + "\n");

    // 修改属性
    person.SetName("Bob");
    person.Introduce();
}

// 辅助函数：带换行的打印
void Print(const string &in msg)
{
    // AngelScript 的 print 函数会自动添加换行
    print(msg);
}
