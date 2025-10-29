import 'package:flutter/material.dart';

import 'package:flutter/material.dart';
// 중요 : stateless 윚샛예제고 클릭해도 값이 변경되지 않는 예졔
// 작옹나하는 예제
void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  bool    enabled   = false;
  String  stateText = "disable";

  void  changeCheck() {
    if(enabled) {   // enabled == trueb
      stateText = "disable";
      enabled = false;
    } else {
      stateText = "enable";
      enabled = true;
    }
  }

  // build() 재정의 -> app 구성디자인 요소 리턴 -> 화면을 그린다
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home : Scaffold(
        appBar : AppBar(
          title : Text("Stateless Test"),
        ),
        body : Center(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center, // 자우로 정렬
            children: [
              IconButton(
                icon: (enabled)
                    ? Icon(Icons.check_box, size:20,)
                    : Icon(Icons.check_box_outline_blank, size:20,),
                color: Colors.red,
                onPressed: changeCheck,
              ),
              Container(
                padding: EdgeInsets.only(left:16),
                child: Text('$stateText', style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold
                ),),
              ),
            ],
          ),
        ),
      ),
    );
  }
}



void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  bool    enabled   = false;
  String  stateText = "disable";

  void  changeCheck() {
    if(enabled) {   // enabled == trueb
      stateText = "disable";
      enabled = false;
    } else {
      stateText = "enable";
      enabled = true;
    }
  }

  // build() 재정의 -> app 구성디자인 요소 리턴 -> 화면을 그린다
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home : Scaffold(
        appBar : AppBar(
          title : Text("Stateless Test"),
        ),
        body : Center(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center, // 좌우로 정렬
            children: [
              IconButton(
                icon: (enabled)
                    ? Icon(Icons.check_box, size:20,)
                    : Icon(Icons.check_box_outline_blank, size:20,),
                color: Colors.red,
                onPressed: changeCheck,
              ),
              Container(
                padding: EdgeInsets.only(left:16),
                child: Text('$stateText', style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold
                ),),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

