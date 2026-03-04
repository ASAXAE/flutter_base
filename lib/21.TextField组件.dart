import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: MainPage());
  }
}

class MainPage extends StatefulWidget {
  MainPage({Key? key}) : super(key: key);

  @override
  _MainPageState createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  late TextEditingController _usernameController;
  late TextEditingController _passwordController;

  @override
  void initState() {
    super.initState();
    _usernameController = TextEditingController();
    _passwordController = TextEditingController();
  }

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("登录")),
      body: Container(
        padding: const EdgeInsets.all(20),
        color: Colors.white,
        child: Column(
          children: [
            TextField(
              controller: _usernameController,
              onChanged: (value) {
                debugPrint("用户名:$value");
              },
              onSubmitted: (value) {
                debugPrint("用户名:$value");
              },
              decoration: InputDecoration(
                //labelText: "用户名",
                hintText: "请输入用户名",
                contentPadding: const EdgeInsets.only(left: 10),
                fillColor: const Color.fromARGB(255, 222, 211, 180),
                filled: true,
                border: OutlineInputBorder(
                  borderSide: BorderSide.none,
                  borderRadius: BorderRadius.circular(25),
                ),
              ),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _passwordController,
              obscureText: true,
              decoration: InputDecoration(
                //labelText: "密码",
                hintText: "请输入密码",
                contentPadding: const EdgeInsets.only(left: 10),
                fillColor: const Color.fromARGB(255, 222, 211, 180),
                filled: true,
                border: OutlineInputBorder(
                  borderSide: BorderSide.none,
                  borderRadius: BorderRadius.circular(25),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Container(
              height: 40,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(25),
                color: Colors.black,
              ),
              child: TextButton(
                onPressed: () {
                  debugPrint(
                    "登录-${_usernameController.text}-${_passwordController.text}",
                  );
                },
                child: const Text("登录", style: TextStyle(color: Colors.white)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
// 在 main.dart 中遇到的 TypeError: Cannot read properties of undefined (reading 'text') 错误，通常是由于 Flutter Web 在编译为 JavaScript 时，无法正确访问未在标准生命周期内初始化的变量导致的。

// 错误原因分析

// - 初始化时机 ：原代码在类成员变量位置直接初始化 TextEditingController 。在 Flutter Web 模式下，特别是在进行热重载（Hot Reload）或热重启（Hot Restart）时，这种初始化方式有时会导致生成的 JavaScript 对象在运行时处于 undefined 状态。
// - 生命周期缺失 ：原代码没有实现 dispose 方法。对于 TextEditingController 这种持有底层资源的组件，如果不进行手动销毁，可能会在 Widget 销毁后仍尝试被访问，从而引发 JS 层面的 TypeError 。
// - 结构规范 ： MaterialApp 通常作为整个应用的根节点，原代码将其放在 MainPage 的 build 方法中，每次 MainPage 状态改变都会重建整个 MaterialApp ，这不仅影响性能，也可能导致状态管理混乱。
// 修复方案

// 1. 规范初始化 ：使用 late 关键字声明控制器，并在 initState 生命周期方法中进行初始化。这能确保在 build 运行前控制器已准备就绪。
// 2. 添加资源释放 ：实现 dispose 方法，在 Widget 销毁时同步销毁控制器，避免内存泄漏和无效引用。
// 3. 优化应用结构 ：引入 MyApp 作为根 Widget，并将 MaterialApp 提升至顶层。
// 4. 代码规范化 ：使用 debugPrint 代替 print ，并添加必要的 const 构造函数以提升性能。
