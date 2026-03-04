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
        appBar: AppBar(title: Text("Text 代码示例")),
        body: Container(
          alignment: Alignment.center,
          width: double.infinity, //宽度占满
          height: double.infinity, //高度占满
          color: Colors.amber,
          child: Text.rich(
            TextSpan(
              text: 'Hello',
              children: [
                TextSpan(
                  text: 'Flutter',
                  style: TextStyle(
                    color: Colors.blue,
                    decoration: TextDecoration.underline,
                    decorationStyle: TextDecorationStyle.double,
                  ),
                ),
                TextSpan(
                  text: '!',
                  style: TextStyle(
                    color: Colors.green,
                    decoration: TextDecoration.underline,
                    decorationStyle: TextDecorationStyle.solid,
                  ),
                ),
              ],
              style: TextStyle(
                color: Colors.red,
                fontSize: 40,
                fontWeight: FontWeight.bold,
                decoration: TextDecoration.underline,
                decorationStyle: TextDecorationStyle.solid,
              ),
            ),
          ),

          // child: Text(
          //   "今天收获颇多，继续保持！今天收获颇多，继续保持！今天收获颇多，继续保持！今天收获颇多，继续保持！今天收获颇多，继续保持！今天收获颇多，继续保持！今天收获颇多，继续保持！今天收获颇多，继续保持！今天收获颇多，继续保持！今天收获颇多，继续保持！",
          //   style: TextStyle(fontSize: 30, color: Colors.blue),
          //   maxLines: 2,
          //   overflow: TextOverflow.ellipsis, //文本超出部分省略号显示
          // ),
          // child: Text(
          //   "Hello Flutter!",
          //   style: TextStyle(
          //     fontSize: 30,
          //     color: Colors.blue,
          //     fontStyle: FontStyle.italic,
          //     fontWeight: FontWeight.bold,
          //     decoration: TextDecoration.underline,
          //     decorationColor: Colors.red,
          //     decorationStyle: TextDecorationStyle.double,
          //   ),
          // ),
        ),
      ),
    );
  }
}
