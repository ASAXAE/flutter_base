import 'package:flutter/material.dart';

void main(List<String> args) {
  runApp(MainPage());
}

class MainPage extends StatelessWidget {
  const MainPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Container(
          transform: Matrix4.rotationZ(0.05), //弧度
          margin: EdgeInsets.all(20), //外边距
          alignment: Alignment.center,
          width: 200,
          height: 200,
          decoration: BoxDecoration(
            color: Colors.blue, //简单背景颜色
            borderRadius: BorderRadius.circular(10), //圆角
            border: Border.all(width: 3, color: Colors.amber),
          ),
          child: Center(
            child: Text(
              "Hello Flutter",
              style: TextStyle(color: Colors.white, fontSize: 20), //文字样式
            ),
          ),
        ),
      ),
    );
  }
}
