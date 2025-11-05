import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:todo_app/models/data_model.dart';


class DBHelper {
  static Database? _db;

 Future <Database> get database async{
  if(_db !=null) return _db! ;
  _db = await initDB();
  return _db!;
}

  initDB () async {
    String path = join(await getDatabasesPath(), 'todo.db');
    return await openDatabase(path, version: 1,
    onCreate: (db, version) async {
      await db.execute('''
        CREATE TABLE todos(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
         title TEXT,
          subtitle TEXT,
           isDone INTEGER)
      ''');
    },
     );
  }

  Future <void> insertTodo (Todo todo) async{
    final db = await database;
    await db.insert('todos', todo.toMap());
  }

  Future <List<Todo>> getTodo() async{
    final db = await database;
    final List<Map<String , dynamic>> maps = await db.query('todos');
    return List.generate(maps.length, (i) => Todo.fromMap(maps[i]));
  }

  Future <void> deleteTodo (int id) async{
    final db = await database;
    await db.delete('todos', where: 'id = ?', whereArgs: [id]);  
  }


}