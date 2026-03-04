import 'package:flutter/material.dart';

void main(List<String> args) {
  runApp(
    MaterialApp(
      title: 'Flutter 体验',
      theme: ThemeData(scaffoldBackgroundColor: Colors.blue),
      home: Scaffold(
        appBar: AppBar(title: Text('Flutter 头部区域')),
        body: Container(child: Center(child: Text('Flutter 主体区域'))),
        bottomNavigationBar: Container(
          height: 80,
          child: Center(child: Text('Flutter 底部区域')),
        ),
      ),
    ),
  );
}
