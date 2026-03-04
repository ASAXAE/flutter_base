import 'package:flutter/material.dart';

void main(List<String> args) {
  runApp(MainPage());
}

class MainPage extends StatelessWidget {
  const MainPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    print("无状态组件的构建函数");
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text("头部区域")),
        body: Container(child: Center(child: Text('Flutter 无状态组件'))),
        bottomNavigationBar: Container(
          height: 80,
          child: Center(child: Text('Flutter 底部区域')),
        ),
      ),
    );
  }
}
