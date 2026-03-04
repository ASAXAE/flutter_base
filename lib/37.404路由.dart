import 'package:flutter/material.dart';

void main(List<String> args) {
  runApp(MainPage());
}

class MainPage extends StatelessWidget {
  const MainPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: '/goodsList',
      routes: {'/goodsList': (context) => GoodsList()}, //登录页和购物车列表页不在路由表里
      onGenerateRoute: (settings) {
        print(settings.name);
        if (settings.name == '/catList') {
          bool isLogin = true;
          if (isLogin) {
            return MaterialPageRoute(builder: (context) => CatList());
          } else {
            return MaterialPageRoute(builder: (context) => LoginPage());
          }
        }
        return null;
      },
      //处理显示404页面
      onUnknownRoute: (settings) {
        return MaterialPageRoute(builder: (context) => NotFound());
      },
    );
  }
}

//商品列表页
class GoodsList extends StatefulWidget {
  GoodsList({Key? key}) : super(key: key);

  @override
  _GoodsListState createState() => _GoodsListState();
}

class _GoodsListState extends State<GoodsList> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('商品列表')),
      body: Center(
        child: TextButton(
          onPressed: () {
            //加入购物车
            Navigator.pushNamed(context, '/abc');
          },
          child: Text('加入购物车'),
        ),
      ),
    );
  }
}

//购物车列表
class CatList extends StatefulWidget {
  CatList({Key? key}) : super(key: key);

  @override
  _CatListState createState() => _CatListState();
}

class _CatListState extends State<CatList> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('购物车列表')),
      body: Center(
        child: TextButton(onPressed: () {}, child: Text('去支付')),
      ),
    );
  }
}

//登录页面
class LoginPage extends StatefulWidget {
  LoginPage({Key? key}) : super(key: key);

  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('登录页面')),
      body: Center(
        child: TextButton(onPressed: () {}, child: Text('去登录')),
      ),
    );
  }
}

//404组件
class NotFound extends StatelessWidget {
  const NotFound({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Center(
        child: Image.asset('lib/images/github.jpg', height: 200, width: 200),
      ),
    );
  }
}
