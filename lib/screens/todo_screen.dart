import 'package:flutter/material.dart';
import 'package:todo_app/widgets/custom_card.dart';

class TodoScreen extends StatelessWidget {
  const TodoScreen({super.key});

  @override
  Widget build(BuildContext context) {

     final size = MediaQuery.of(context).size ;
    return Scaffold(
      floatingActionButton: FloatingActionButton(onPressed: (){},
      child: Icon(Icons.add),
      ),
      appBar: AppBar(
        title: Text("My Todo",style: TextStyle(color: Colors.white),),
        centerTitle: true,
        backgroundColor:Colors.blueAccent,
        toolbarHeight: size.height * 0.125,
      ),

      body: Center(
        child: Dialog(
          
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
                  maxLines: 3,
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
                    onPressed: (){},
                   child: Text(
                    
                    "Add Task")),
                )

              ],
            ),
          )
        )
      )
    );
  }
}

