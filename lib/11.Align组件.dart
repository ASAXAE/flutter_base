import 'package:flutter/material.dart';

//Align 随便放位置
//Center 继承于 Align 所以Center 默认居中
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
        body: Container(
          color: Colors.blue,
          child: Align(
            alignment: Alignment.center,
            widthFactor: 3,
            heightFactor: 2,
            child: Icon(Icons.star, size: 120, color: Colors.amber),
          ),
        ),
      ),
    );
  }
}
