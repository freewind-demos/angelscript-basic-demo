# AngelScript 基础功能 Demo

这是一个 AngelScript 基础功能演示程序，展示了 AngelScript 的核心语法和常用功能。

## 什么是 AngelScript？

AngelScript 是一种为游戏开发设计的脚本语言，语法类似于 C++，具有强类型系统和高性能特点。它被广泛应用于多个游戏引擎中，支持面向对象编程。

AngelScript 的主要特点包括：
- 类似 C++ 的语法
- 强类型系统
- 高性能执行
- 面向对象编程支持
- 良好的 C++ 集成能力
- 跨平台支持

## 运行方式

### 方法一：使用 AngelScript SDK 编译

1. 下载 [AngelScript SDK](https://www.angelcode.com/angelscript/downloads.html)
2. 使用 CMake 构建 asc 编译器：

```bash
cd angelscript/projects/cmake
mkdir build && cd build
cmake .. && make
```

3. 编译并运行脚本：

```bash
asc main.as
./main
```

### 方法二：在线运行

访问 [AngelScript Playground](https://playground.angelcode.com/) 在线运行代码。

## 代码包含的内容

本示例包含以下 AngelScript 基础知识：

### 1. 变量和数据类型
- 整数 (int)
- 浮点数 (float)
- 字符串 (string)
- 布尔值 (bool)
- 类型推断 (auto)

### 2. 运算符
- 算术运算符 (+, -, *, /, %)
- 比较运算符 (>, ==, <, etc.)
- 逻辑运算符 (&&, ||, !)

### 3. 控制流
- if-else if-else 条件语句
- for 循环
- while 循环
- switch 语句

### 4. 函数
- 函数定义和返回值
- 默认参数
- 引用参数 (&inout)

### 5. 数组
- 固定大小数组
- 动态数组 (array<T>)
- 数组操作 (InsertLast, RemoveAt, Length)

### 6. 类和对象
- 类定义
- 构造函数
- 方法和属性
- 访问器 (getter/setter)

## 代码示例

```angelscript
// 变量声明
int age = 25;
string name = "Alice";
bool isStudent = true;

// 函数定义
int Add(int a, int b)
{
    return a + b;
}

// 数组
array<string> fruits = {"apple", "banana"};

// 类
class Person
{
    string name;
    int age;

    Person(string n, int a)
    {
        name = n;
        age = a;
    }
}
```

## 了解更多

- [AngelScript 官方文档](https://www.angelcode.com/angelscript/documentation.html)
- [AngelScript 手册](https://www.angelcode.com/angelscript/sdk/docs/manual/index.html)
- [AngelScript GitHub](https://github.com/AngelCode/AngelScript)
