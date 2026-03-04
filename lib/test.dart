import 'package:flutter/material.dart';

void main(List<String> args) {}
//无状态组件 StatelessW
// class  TestWidget extends StatelessWidget {
//   const TestWidget({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       child: null,
//     );
//   }
// }
//有状态组件 StatefulW
class TestWidget extends StatefulWidget {
  TestWidget({Key? key}) : super(key: key);

  @override
  _TestWidgetState createState() => _TestWidgetState();
}

class _TestWidgetState extends State<TestWidget> {
  @override
  Widget build(BuildContext context) {
    return Container(child: null);
  }
}
