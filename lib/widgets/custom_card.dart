
import 'package:flutter/material.dart';

class CustomCard extends StatelessWidget {
  const CustomCard({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    

    return Padding(
      padding: EdgeInsets.all(20),
      child: Card(
        child: ListTile(
          title: Text("This is Title"),
          subtitle: Text("This\n is \nsubtitle", maxLines: 3,),
          leading: IconButton(onPressed: (){}, icon: Icon(Icons.check_box)),
          trailing: Icon(Icons.delete,color: Colors.red,)
          ),
      ),
    );
  }
}