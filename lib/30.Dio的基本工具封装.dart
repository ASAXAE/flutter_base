import 'package:dio/dio.dart';

void main(List<String> args) {}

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
      ..baseUrl = "https://geek.itheima.net/v1_0"
      ..connectTimeout =
          Duration(seconds: 10) //连接超时时间
      ..sendTimeout =
          Duration(seconds: 10) //发送超时时间
      ..receiveTimeout = Duration(seconds: 5); //接收超时时间

    //拦截器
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
  get(String url, {Map<String, dynamic>? params}) async {
    return _dio.get(url, queryParameters: params);
  }
}
