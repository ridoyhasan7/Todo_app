import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:todo_app/db/db_helper.dart';
import 'package:todo_app/models/data_model.dart';

class TodoProvider extends ChangeNotifier{
  final DBHelper dbhelper = DBHelper();
  List<Todo> _todos = [];

  List <Todo> get todos => _todos ;

  bool isDone = false ;

  void toggleDone (Todo todo){
    isDone = !isDone;
    notifyListeners();
  }

  Future<void> fetchTodo() async{
    _todos = await dbhelper.getTodo();
    notifyListeners();
  }

  Future <void> addTodo( String title , String subtitle) async{
    final newTodo = Todo(title: title, subtitle: subtitle);
    await dbhelper.insertTodo(newTodo);
    await fetchTodo();
  }

  Future <void> deleteTodo (int id) async{
    await dbhelper.deleteTodo(id);
    await fetchTodo();
  }


}