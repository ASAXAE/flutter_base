import 'package:flutter/material.dart';

void main(List<String> args) {
  runApp(MainPage());
}

class MainPage extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    //返回第二个类
    return _MainPageState();
  }
}

class _MainPageState extends State<MainPage> {
  @override
  Widget build(BuildContext context) {
    print("build 阶段");
    // TODO: implement build
    return MaterialApp(
      title: 'Flutter 体验',
      home: Scaffold(
        appBar: AppBar(title: Text("头部区域")),
        body: Container(
          child: Center(
            //GestureDetector 点击事件
            // child: GestureDetector(
            //   onTap: () => print("点击了主体区域"),
            //   onDoubleTap: () => print("双击了主体区域"),
            //   onLongPress: () => print("长按了主体区域"),
            //   child: Text('Flutter 主体区域'),
            // ),
            child: TextButton(
              onPressed: () {
                print("点击了按钮");
              },
              child: Text('按钮'),
            ),
          ),
        ),
        bottomNavigationBar: Container(
          height: 80,
          child: Center(child: Text('Flutter 底部区域')),
        ),
      ),
    );
  }
}
