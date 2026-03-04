import 'package:flutter/material.dart';

void main(List<String> args) {
  runApp(MainPage());
}

class MainPage extends StatelessWidget {
  //无状态组件 -自定义组件中的一种 纯展示型组件 没有用户交互操作

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter 体验',
      home: Scaffold(
        appBar: AppBar(title: Text("头部区域")),
        body: Container(child: Center(child: Text('Flutter 主体区域'))),
        bottomNavigationBar: Container(
          height: 80,
          child: Center(child: Text('Flutter 底部区域')),
        ),
      ),
    );
  } //无状态类
}
