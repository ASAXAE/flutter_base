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
        appBar: AppBar(title: Text("Flex 代码示例")),
        body: Container(
          color: Colors.amber,
          child: Flex(
            direction: Axis.vertical,
            children: [
              Container(color: Colors.blue, height: 100),
              Expanded(
                child: Container(color: Colors.blueGrey),
              ), //默认占满 只写一个不用设置Flex
              Container(color: Colors.red, height: 100),
            ],
          ),
        ),
      ),
    );
  }
}
