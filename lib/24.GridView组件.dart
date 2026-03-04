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
    //懒加载
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text("登录")),
        body: GridView.builder(
          padding: EdgeInsets.all(10),
          //按照最大宽度固定
          gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
            maxCrossAxisExtent: 200,
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            childAspectRatio: 2, //子项在垂直方向的比例，默认值为1.0
          ),

          //按照列数固定
          // gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          //   crossAxisCount: 4,
          //   mainAxisSpacing: 10,
          //   crossAxisSpacing: 10,
          // ),
          itemCount: 100,
          itemBuilder: (context, index) {
            return Container(
              color: Colors.blue,
              child: Text(
                '我是第${index + 1}个',
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),
              alignment: Alignment.center,
            );
          },
        ),
        // body: GridView.extent(
        //   //scrollDirection: Axis.horizontal,
        //   padding: EdgeInsets.all(10),
        //   maxCrossAxisExtent: 100, //单格在交叉轴方向的最大尺寸，越小列数越多
        //   mainAxisSpacing: 10,
        //   crossAxisSpacing: 10,
        //   children: List.generate(100, (index) {
        //     return Container(
        //       color: Colors.blue,
        //       child: Text(
        //         '我是第${index + 1}个',
        //         style: TextStyle(color: Colors.white, fontSize: 20),
        //       ),
        //       alignment: Alignment.center,
        //     );
        //   }),
        // ),

        // body: GridView.count(
        //   //scrollDirection: Axis.horizontal,
        //   padding: EdgeInsets.all(10),
        //   crossAxisCount: 3,
        //   mainAxisSpacing: 10,
        //   crossAxisSpacing: 10,
        //   children: List.generate(100, (index) {
        //     return Container(
        //       color: Colors.blue,
        //       child: Text(
        //         '我是第${index + 1}个',
        //         style: TextStyle(color: Colors.white, fontSize: 20),
        //       ),
        //       alignment: Alignment.center,
        //     );
        //   }),
        // ),
      ),
    );
  }
}
