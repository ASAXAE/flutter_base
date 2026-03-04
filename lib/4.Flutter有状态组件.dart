import 'package:flutter/material.dart';

void main(List<String> args) {
  runApp(MainPage());
}

// class MainPage extends StatelessWidget {
//   //无状态组件 -自定义组件中的一种 纯展示型组件 没有用户交互操作
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Flutter 体验',
//       home: Scaffold(
//         appBar: AppBar(title: Text("头部区域")),
//         body: Container(child: Center(child: Text('Flutter 主体区域'))),
//         bottomNavigationBar: Container(
//           height: 80,
//           child: Center(child: Text('Flutter 底部区域')),
//         ),
//       ),
//     );
//   } //无状态类
// }
//有状态组件 第一类 对外
class MainPage extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    //返回第二个类
    return _MainPageState();
  }
}

//内部类 管理数据 处理业务逻辑 并渲染视图
class _MainPageState extends State<MainPage> {
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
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
  }
}
