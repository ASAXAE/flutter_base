import 'package:flutter/material.dart';

//页面内容整体居中 Center 不能设置长宽高 可以用center包裹子组件
void main(List<String> args) {
  runApp(MainPage());
}

class MainPage extends StatelessWidget {
  const MainPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text("Center 代码示例")),
        body: Center(
          child: Container(
            //alignment: Alignment.center,
            width: 200,
            height: 200,
            //color: Colors.blue,
            decoration: BoxDecoration(color: Colors.blue),
            child: Center(
              child: Text("居中组件", style: TextStyle(color: Colors.white)),
            ),
          ),
        ),
      ),
    );
  }
}
