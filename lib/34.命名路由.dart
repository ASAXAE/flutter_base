import 'package:flutter/material.dart';

void main(List<String> args) {
  runApp(MainPage());
}

//路由跳转-Material风格 只能有一个MaterialApp
class MainPage extends StatefulWidget {
  MainPage({Key? key}) : super(key: key);

  @override
  _MainPageState createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  @override
  Widget build(BuildContext context) {
    //注册路由表
    return MaterialApp(
      //指定初始路由
      initialRoute: '/list',
      routes: {
        '/list': (context) => ListPage(),
        '/detail': (context) => DetailPage(),
      },
      home: ListPage(),
    );
  }
}

//列表页
class ListPage extends StatefulWidget {
  ListPage({Key? key}) : super(key: key);

  @override
  _ListPageState createState() => _ListPageState();
}

class _ListPageState extends State<ListPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('列表页')),
      body: ListView.builder(
        padding: EdgeInsets.all(10),
        itemCount: 100,
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () {
              print('点击了列表项${index + 1}');
              //跳转到详情页
              // Navigator.push(
              //   context,
              //   MaterialPageRoute(
              //     builder: (context) {
              //       return DetailPage();
              //     },
              //   ),
              // );
              //命名路由跳转
              Navigator.pushNamed(context, '/detail');
            },
            child: Container(
              margin: EdgeInsets.all(10),
              height: 100,
              color: Colors.blue,
              alignment: Alignment.center,
              child: Text(
                '列表项${index + 1}',
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
            ),
          );
        },
      ),
    );
  }
}

//详情页
class DetailPage extends StatefulWidget {
  DetailPage({Key? key}) : super(key: key);

  @override
  _DetailPageState createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('详情页')),
      body: Center(
        child: Column(
          children: [
            TextButton(
              onPressed: () {
                Navigator.pushNamed(context, '/list');
              },
              child: Text('去列表'),
            ),
            TextButton(
              onPressed: () {
                //返回上一页
                Navigator.pop(context);
              },
              child: Text('返回上一页'),
            ),
          ],
        ),
      ),
    );
  }
}
