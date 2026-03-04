import 'package:flutter/material.dart';

void main() {
  runApp(MainPage());
}

// class MainPage extends StatelessWidget {
//   const MainPage({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       home: Scaffold(
//         body: Container(
//           alignment: Alignment.center,
//           child: Column(
//             children: [
//               Text('父组件', style: TextStyle(fontSize: 30, color: Colors.blue)),
//               Child(message: '老张'),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// //无状态子组件
// // class Child extends StatelessWidget {
// //   final String? message;
// //   // 构造函数中接受参数
// //   const Child({Key? key, this.message}) : super(key: key);

// //   @override
// //   Widget build(BuildContext context) {
// //     return Container(
// //       child: Text(
// //         '子组件-${message ?? '默认值'}',
// //         style: TextStyle(fontSize: 20, color: Colors.amber),
// //       ),
// //     );
// //   }
// // }
// //有状态子组件
// class Child extends StatefulWidget {
//   final String? message;
//   // 构造函数中接受参数
//   const Child({Key? key, this.message}) : super(key: key);

//   @override
//   _ChildState createState() => _ChildState();
// }

// class _ChildState extends State<Child> {
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       child: Text(
//         '子组件-${widget.message ?? '默认值'}',
//         style: TextStyle(fontSize: 20, color: Colors.amber),
//       ),
//     );
//   }
// }

//有状态父组件
class MainPage extends StatefulWidget {
  MainPage({Key? key}) : super(key: key);

  @override
  _MainPageState createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  List<String> _list = ['鱼香肉丝', '宫保鸡丁', '麻婆豆腐', '京酱肉丝', '红烧肉'];
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: GridView.count(
          padding: EdgeInsets.all(10),
          crossAxisCount: 2,
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
          children: List.generate(_list.length, (index) {
            return Child(
              foodname: _list[index],
              index: index,
              delFood: (int i) {
                setState(() {
                  _list.removeAt(i);

                  setState(() {});
                });
              },
            ); //返回整个子组件
          }),
        ),
      ),
    );
  }
}

//有状态子组件
class Child extends StatefulWidget {
  final String? foodname;
  final int index; // 子组件的索引
  final Function(int index) delFood;
  // 构造函数中接受参数
  Child({
    Key? key,
    required this.foodname,
    required this.index,
    required this.delFood,
  }) : super(key: key); //required 表示必须传递参数

  @override
  _ChildState createState() => _ChildState();
}

class _ChildState extends State<Child> {
  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.topRight,
      children: [
        Container(
          color: Colors.blue,
          alignment: Alignment.center,
          child: Text(
            '${widget.foodname ?? '默认值'}',
            style: TextStyle(color: Colors.white, fontSize: 20),
          ),
        ),
        IconButton(
          color: Colors.red,
          onPressed: () {
            widget.delFood(widget.index);
          },
          icon: Icon(Icons.delete),
        ),
      ],
    );
  }
}
