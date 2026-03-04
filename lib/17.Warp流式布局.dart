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
        appBar: AppBar(title: Text("Warp 代码示例")),
        body: Container(
          width: double.infinity, //宽度占满
          height: double.infinity, //高度占满
          color: Colors.amber,
          child: Wrap(
            spacing: 10,
            runSpacing: 10,
            alignment: WrapAlignment.start,
            direction: Axis.horizontal,
            children: getList(),
          ),
        ),
      ),
    );
  }
}
