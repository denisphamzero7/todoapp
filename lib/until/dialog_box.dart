import 'package:flutter/material.dart';
import 'package:provider_app/until/my_button.dart';

class DialogBox extends StatelessWidget {
  final controller;
  VoidCallback save;
  VoidCallback cancel;
  DialogBox({super.key,required this.controller, required this.save, required this.cancel});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.orange,
      content: SizedBox(height: 130,
      child: Column(
        children: [

          TextField(
            controller: controller,
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              hintText: "thêm 1 task mới",
            ),
          ),

          // button,
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              MyButton(text: "save", onPressed: save),
              SizedBox(height: 10,),
              MyButton(text: "cancel", onPressed: cancel)
            ],
          )
        ],
      ),),

    );
  }
}
