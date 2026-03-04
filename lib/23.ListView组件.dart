import 'package:flutter/material.dart';

void main() {
  runApp(MainPage());
}

class MainPage extends StatefulWidget {
  MainPage({Key? key}) : super(key: key);

  @override
  _MainPageState createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  //ScrollController _scrollController = ScrollController(); //滚动控制器

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text("登录")),
        body: ListView.separated(
          itemBuilder: (context, index) {
            return Container(
              //margin: EdgeInsets.only(top: 10),
              color: Colors.blue,
              height: 80,
              width: double.infinity,
              child: Text(
                '我是第${index + 1}个',
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),
              alignment: Alignment.center,
            );
          },
          separatorBuilder: (context, index) {
            return Container(
              color: Colors.amber,
              height: 10,
              width: double.infinity,
            );
          },
          padding: EdgeInsets.all(10),
          itemCount: 100,
        ),
        // body: ListView.builder(
        //   itemCount: 100,
        //   itemBuilder: (context, index) {
        //     return Container(
        //       margin: EdgeInsets.only(top: 10),
        //       color: Colors.blue,
        //       height: 80,
        //       width: double.infinity,
        //       child: Text(
        //         '我是第${index + 1}个',
        //         style: TextStyle(color: Colors.white, fontSize: 20),
        //       ),
        //       alignment: Alignment.center,
        //     );
        //   },
        //   padding: EdgeInsets.all(10),
        // ),
      ),
    );
  }
}
