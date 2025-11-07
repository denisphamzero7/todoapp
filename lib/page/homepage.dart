import 'package:flutter/material.dart';
import 'package:provider_app/until/dialog_box.dart';
// Đảm bảo đường dẫn này trỏ đúng đến file todotitle.dart của bạn
import 'package:provider_app/until/todotitle.dart';

// FIX 1: Đổi thành StatefulWidget
class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  final _controller = TextEditingController();

  // FIX 2: Thay đổi kiểu dữ liệu của todolist
  List todolist = [
    ["Chào mọi người", false],
    ["Bài học hôm nay là gì", false],
  ];

  // FIX 4: Thêm hàm checkBoxChanged
  // Hàm này được gọi khi checkbox thay đổi trạng thái
  void checkBoxChanged(bool? value, int index) {
    // Dùng setState để Flutter biết cần vẽ lại giao diện
    setState(() {
      todolist[index][1] = !todolist[index][1]; // Đảo ngược trạng thái (true -> false, false -> true)
    });
  }
  void createNewtask (){
    showDialog(context: context, builder:(context){
      return DialogBox(controller: _controller,save: saveNewtask,cancel: ()=> Navigator.of(context).pop(),);
    });
  }
  void deleteTask (int index){
    setState(() {
      todolist.removeAt(index);
    });
  }

  void saveNewtask (){
    setState(() {
      todolist.add([_controller.text,false]);
    });
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.green,
        appBar: AppBar(
          title: const Text('Trang chủ'),
          elevation: 0,
        ),
        floatingActionButton: FloatingActionButton(onPressed: createNewtask, child: Icon(Icons.add),),
        body: ListView.builder(
          itemCount: todolist.length,
          itemBuilder: (context, index) {


            return Todotitle(
              taskname: todolist[index][0],
              taskCompleted: todolist[index][1],
              onChanged: (value) => checkBoxChanged(value, index), deletefuntion: (context)=> deleteTask(index),
            );
          },
        ));
  }
}