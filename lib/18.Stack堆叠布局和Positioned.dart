import 'package:flutter/material.dart';

void main(List<String> args) {
  runApp(MainPage());
}

class MainPage extends StatelessWidget {
  const MainPage({Key? key}) : super(key: key);
  List<Widget> getList() {
    return List.generate(10, (index) {
      return Container(width: 100, height: 100, color: Colors.blue);
    });
    //return [];
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text("Stack 代码示例")),
        body: Container(
          width: double.infinity, //宽度占满
          height: double.infinity, //高度占满
          color: Colors.amber,
          child: Stack(
            children: [
              Container(width: 200, height: 200, color: Colors.greenAccent),
              Positioned(
                left: 10, //双距离为0可用于拉伸
                top: 10,
                child: Container(
                  width: 70,
                  height: 70,
                  color: Colors.redAccent,
                ),
              ),
              Positioned(
                right: 10,
                bottom: 10,
                child: Container(width: 70, height: 70, color: Colors.blue),
              ),
            ],
          ),
          //Stack 基础用法
          // child: Stack(
          //   alignment: Alignment.center,
          //   children: [
          //     Container(width: 300, height: 300, color: Colors.blue),
          //     Container(width: 200, height: 200, color: Colors.red),
          //     Container(width: 100, height: 100, color: Colors.green),
          //     Container(width: 50, height: 50, color: Colors.yellow),
          //   ],
          // ),
        ),
      ),
    );
  }
}
