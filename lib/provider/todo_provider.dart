import 'package:flutter/material.dart';
import 'package:todo_app/db/db_helper.dart';
import 'package:todo_app/models/data_model.dart';

class TodoProvider extends ChangeNotifier{
  final DBHelper dbhelper = DBHelper();
  List<Todo> _todos = [];

  List <Todo> get todos => _todos ;

  Future<void> fetchTodo() async{
    _todos = await DBHelper().getTodo();
    notifyListeners();
  }

  Future <void> addTodo( String title , String subtitle) async{
    final newTodo = Todo(title: title, subtitle: subtitle);
    await DBHelper().insertTodo(newTodo);
    await fetchTodo();
  }

  Future <void> deleteTodo (int id) async{
    await DBHelper().deleteTodo(id);
    await fetchTodo();
  }


}