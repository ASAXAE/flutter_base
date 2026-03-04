import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main(List<String> args) {
  runApp(MainPage());
}

class MainPage extends StatefulWidget {
  MainPage({Key? key}) : super(key: key);

  @override
  _MainPageState createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    //发起网络请求
    _getChannels();
  }

  List<Map<String, dynamic>> _list = [];
  void _getChannels() async {
    DioUtil util = DioUtil();
    Response<dynamic> result = await util.get("channels");
    Map<String, dynamic> res = result.data as Map<String, dynamic>;
    //print(res["data"]['channels']);
    List<dynamic> data = res["data"]['channels'] as List<dynamic>;
    _list = (res["data"]['channels'] as List<dynamic>)
        .cast<Map<String, dynamic>>();
    //print(data.cast<Map<String, dynamic>>() as List<Map<String, dynamic>>);
    setState(() {});
    // 打印_list
    print(_list);
    // cast 强制类型转换
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text("频道管理")),
        body: GridView.extent(
          padding: EdgeInsets.all(10),
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
          childAspectRatio: 2,
          maxCrossAxisExtent: 140,
          children: List.generate(_list.length, (index) {
            return ChannelItem(item: _list[index]);
          }),
        ),
      ),
    );
  }
}

// 用来绘制每个频道的UI内容
class ChannelItem extends StatelessWidget {
  final Map<String, dynamic> item;

  const ChannelItem({Key? key, required this.item}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.blue,
      alignment: Alignment.center,
      child: Text(
        item["name"] ?? "",
        style: TextStyle(color: Colors.white, fontSize: 16),
      ),
    );
  }
}

//构造一个工具类
class DioUtil {
  //基本操作
  //配置基础地址 超时时间
  final Dio _dio = Dio(); //内部声明模式
  DioUtil() {
    // _dio.options.baseUrl = "https://geek.itheima.net/v1_0";
    // _dio.options.connectTimeout = Duration(seconds: 10); //连接超时时间
    // _dio.options.sendTimeout = Duration(seconds: 10); //发送超时时间
    // _dio.options.receiveTimeout = Duration(seconds: 5); //接收超时时间
    //简写 ..连续赋值
    _dio.options
      ..baseUrl = "https://geek.itheima.net/v1_0/"
      ..connectTimeout =
          Duration(seconds: 10) //连接超时时间
      ..sendTimeout =
          Duration(seconds: 10) //发送超时时间
      ..receiveTimeout = Duration(seconds: 5); //接收超时时间

    //拦截器
    _addInterceptors();
  }
  void _addInterceptors() {
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          //在发送请求之前做一些事情
          handler.next(options); //继续发送请求
          //handler.reject(error); // 拦截请求并返回错误信息
        },
        onResponse: (response, handler) {
          //在收到响应之前做一些事情
          // http状态码 2开头2xx表示成功
          if (response.statusCode! >= 200 && response.statusCode! < 300) {
            handler.next(response); //继续处理响应
            return;
          }
          //else 出异常
          handler.reject(
            DioException(requestOptions: response.requestOptions),
          ); // 拦截响应并返回错误信息
        },
        onError: (DioError e, handler) {
          //在发生错误之前做一些事情
          handler.next(e); //抛出异常
        },
      ),
    );
  }

  //向外暴露get方法
  Future<Response> get(String url, {Map<String, dynamic>? params}) async {
    return await _dio.get(url, queryParameters: params);
  }
}
