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
          width: double.infinity, //宽度占满
          height: double.infinity, //高度占满
          //padding: EdgeInsets.all(20),
          //color: Colors.amber,
          decoration: BoxDecoration(color: Colors.amber),
          child: Flex(
            direction: Axis.horizontal,

            children: [
              Expanded(
                //Expanded 会填满整个空间
                //Flexible 默认按最小排列
                //fit: FlexFit.loose,
                //fit: FlexFit.tight,
                flex: 1,
                child: Container(color: Colors.red, height: 100, width: 100),
              ),
              Flexible(
                //Flexible 默认按最小排列
                //fit: FlexFit.loose,
                fit: FlexFit.tight,
                flex: 1,
                child: Container(color: Colors.green, height: 100, width: 100),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
