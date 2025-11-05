
class Todo {
int? id ;
final String title ;
final String subtitle;
int? isDone;

Todo ({
  this.id,
  required this.title,
  required this.subtitle,
  this.isDone = 0 
});

Map <String,dynamic>toMap(){
  return {
  "id": id ,
  "title": title,
  "subtitle" : subtitle,
  "isDone" : isDone
  };
}

 factory Todo.fromMap(Map<String, dynamic> map) {
    return Todo(
      id: map['id'],
      title: map['title'],
      subtitle: map['subtitle'],
      isDone: map['isDone'],
    );
  }

}
