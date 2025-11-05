import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo_app/models/data_model.dart';
import 'package:todo_app/provider/todo_provider.dart';
import 'package:todo_app/widgets/custom_dialog.dart';

class TodoScreen extends StatefulWidget {
  const TodoScreen({super.key});

  @override
  State<TodoScreen> createState() => _TodoScreenState();
}

class _TodoScreenState extends State<TodoScreen> {

@override
  void initState() {
    // TODO: implement initState
    super.initState();
    Provider.of<TodoProvider>(context, listen: false).fetchTodo();
  }


  @override
  Widget build(BuildContext context) {

    final provider = Provider.of<TodoProvider>(context);
    TextEditingController titleController = TextEditingController();
    TextEditingController subtitleController = TextEditingController();


     final size = MediaQuery.of(context).size ;


    return Scaffold(

      floatingActionButton: FloatingActionButton(onPressed: (){
        showDialog(context: context, builder: (context){
          return CustomDialog(
            size: size,
             titleController: titleController,
              subtitleController: subtitleController,
           provider: provider);
        });
      },
      child: Icon(Icons.add),
      ),



      appBar: AppBar(
        title: Text(
          "My Todo",
        style: TextStyle(
          color: Colors.white),),
        centerTitle: true,
        backgroundColor:Colors.blueAccent,
        toolbarHeight: size.height * 0.125,
      ),


      body:  provider.todos.isEmpty ?
              Center(
                child: Text("You Didn't add any task yet"),
              )
              : ListView.builder(
              itemCount: provider.todos.length,
              itemBuilder: (context ,index){
              final Todo task = provider.todos[index];
              return Padding(
      padding: EdgeInsets.all(20),
      child: Card(
        child: ListTile(
          title: Text(task.title),
          subtitle: Text(task.subtitle, maxLines: 3,),
          leading: IconButton(
            onPressed: (){
              provider.toggleDone(task);
            },
           icon: Icon(provider.isDone ? Icons.check_box_outlined : Icons.check_box_outline_blank_rounded)),
          trailing: IconButton(
            onPressed: (){
              provider.deleteTodo(task.id!);
            } ,
            icon: Icon( Icons.delete,color: Colors.red,))
          ),
      ),
    );
  })

    );
  }
}

