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
        appBar: AppBar(title: Text("Padding 代码示例")),
        body: Container(
          //padding: EdgeInsets.all(20),
          //color: Colors.amber,
          decoration: BoxDecoration(color: Colors.amber),
          child: Padding(
            //padding: EdgeInsets.only(right: 30, left: 30, top: 10), //only 设置一个方向
            padding: EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 10,
            ), //symmetric 设置水平垂直方向
            //padding: EdgeInsets.all(30),//all 设置所有方向
            child: Container(color: Colors.blue),
          ),
        ),
      ),
    );
  }
}
