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
        appBar: AppBar(title: Text("Column 代码示例")),
        body: Container(
          width: double.infinity, //宽度占满
          height: double.infinity, //高度占满
          //padding: EdgeInsets.all(20),
          //color: Colors.amber,
          decoration: BoxDecoration(color: Colors.amber),
          child: Row(
            //本身不支持滚动
            //主轴
            //mainAxisAlignment: MainAxisAlignment.spaceBetween, //两头对齐
            //mainAxisAlignment: MainAxisAlignment.spaceAround, //每个子项环绕对齐
            //mainAxisAlignment: MainAxisAlignment.spaceEvenly, //每个子项均匀对齐
            //mainAxisAlignment: MainAxisAlignment.start, //从头排列
            //mainAxisAlignment: MainAxisAlignment.end, //从尾排列
            mainAxisAlignment: MainAxisAlignment.center, //居中对齐
            //交叉轴
            //crossAxisAlignment: CrossAxisAlignment.start, //从头开始对齐
            //crossAxisAlignment: CrossAxisAlignment.end, //从尾开始对齐
            //crossAxisAlignment: CrossAxisAlignment.center, //居中对齐 默认模式
            children: [
              Container(
                //margin: EdgeInsets.only(bottom: 20),
                color: Colors.red,
                height: 100,
                width: 100,
              ),
              SizedBox(width: 20), //添加间距
              Container(
                margin: EdgeInsets.only(left: 20),
                color: Colors.green,
                height: 100,
                width: 100,
              ),
              SizedBox(width: 20), //添加间距
              Container(
                //margin: EdgeInsets.only(top: 20),
                margin: EdgeInsets.only(left: 20),
                color: Colors.blue,
                height: 100,
                width: 100,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
