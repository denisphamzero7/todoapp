import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

class Todotitle extends StatelessWidget {
  final String taskname;
  final bool taskCompleted;
  Function(bool?)? onChanged;
  Function(BuildContext)? deletefuntion;

 Todotitle({super.key, required this.taskname, required this.taskCompleted, required this.onChanged, required this.deletefuntion});

  @override
  Widget build(BuildContext context) {

    return Padding(padding: const EdgeInsets.all(25.0),

       child: Slidable(
         // xóa task
         endActionPane: ActionPane(motion: StretchMotion(), children: [
           SlidableAction(
             onPressed: deletefuntion,
             icon: Icons.delete,
             backgroundColor: Color(0xFFFE4A49),
           )
         ]),
         child: Container(
           padding: EdgeInsets.all(24),
           decoration: BoxDecoration(color: Colors.grey[200], borderRadius: BorderRadius.circular(12),),
           child: Row(
             children: [
               // checkbox
               Checkbox(value: taskCompleted, onChanged: onChanged,
               activeColor: Colors.black,),
               // task name
               Text(taskname,
               style: TextStyle(decoration: taskCompleted ? TextDecoration.lineThrough: TextDecoration.none),),
             ],
           )
         ),
       ),);
  }
}
