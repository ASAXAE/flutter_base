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
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text("登录")),
        body: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Container(
                height: 240,
                color: Colors.blue,
                child: Text(
                  "轮播图",
                  style: TextStyle(color: Colors.white, fontSize: 20),
                ),
                alignment: Alignment.center,
              ),
            ),
            //不能SizedBox
            SliverToBoxAdapter(child: SizedBox(height: 10)),
            SliverPersistentHeader(
              delegate: _StickyCategory(),
              pinned: true, //粘性吸顶
            ),
            //不能SizedBox
            SliverToBoxAdapter(child: SizedBox(height: 10)),
            SliverGrid.count(
              crossAxisCount: 2,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              childAspectRatio: 1.5,
              children: List.generate(100, (index) {
                return Container(
                  height: 100,
                  color: Colors.blue,
                  alignment: Alignment.center,
                  child: Text(
                    "网格项${index + 1}",
                    style: TextStyle(color: Colors.white, fontSize: 20),
                  ),
                );
              }),
            ),
            // SliverList.separated(
            //   itemCount: 100,
            //   itemBuilder: (context, index) {
            //     return Container(
            //       height: 100,
            //       color: Colors.blue,
            //       alignment: Alignment.center,
            //       child: Text(
            //         "列表项${index + 1}",
            //         style: TextStyle(color: Colors.white, fontSize: 20),
            //       ),
            //     );
            //   },
            //   separatorBuilder: (context, index) {
            //     return SizedBox(height: 10);
            //   },
            // ),
          ],
        ),
      ),
    );
  }
}

class _StickyCategory extends SliverPersistentHeaderDelegate {
  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    // TODO: implement build
    return Container(
      color: Colors.white,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: 30,
        itemBuilder: (context, index) {
          return Container(
            width: 100,
            margin: EdgeInsets.symmetric(horizontal: 10),
            color: Colors.blue,
            alignment: Alignment.center,
            child: Text(
              "分类${index + 1}",
              style: TextStyle(color: Colors.white, fontSize: 20),
            ),
          );
        },
      ),
    );
  }

  @override
  // TODO: implement maxExtent
  double get maxExtent => 80; //最大展开高度

  @override
  // TODO: implement minExtent
  double get minExtent => 40; //最小收起高度

  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) {
    // TODO: implement shouldRebuild
    return false; //是否需要重新构建
  }
}
