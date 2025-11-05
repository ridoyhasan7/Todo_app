import 'package:flutter/material.dart';
import 'package:todo_app/provider/todo_provider.dart';

class CustomDialog extends StatelessWidget {
  const CustomDialog({
    super.key,
    required this.size,
    required this.titleController,
    required this.subtitleController,
    required this.provider,
  });

  final Size size;
  final TextEditingController titleController;
  final TextEditingController subtitleController;
  final TodoProvider provider;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
    
            Center(child: Text("Add a new task",style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),)),
    
            SizedBox(height: size.height * 0.05,),
    
            Text("Title",style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),),
            SizedBox(height: size.height *0.005,),
    
    
            TextFormField(
              controller: titleController,
              decoration: InputDecoration(
                hintText: "Title",
                border: OutlineInputBorder( 
                  borderRadius: BorderRadius.circular(12)
                )
              ),
            ),
    
            SizedBox(height: size.height *0.005,),
    
    
            Text("Descriptions",style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),),
    
            SizedBox(height: size.height *0.005,),
    
            TextFormField(
              controller: subtitleController,
              maxLines: 4,
              decoration: InputDecoration(
                hintText: "Task Descriptions...........",
                border: OutlineInputBorder(  
                  borderRadius: BorderRadius.circular(12)
                )
              ),
            ),
    
            SizedBox(height: size.height *0.03,),
    
            Center(
              child: ElevatedButton(
                onPressed: (){
                  
                provider.addTodo(titleController.text, subtitleController.text);
                titleController.clear();
                subtitleController.clear();
                Navigator.pop(context);
                },
               child: Text(
                
                "Add Task")),
            )
    
          ],
        ),
      )
    );
  }
}


