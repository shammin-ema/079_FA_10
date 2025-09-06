import 'package:flutter/material.dart';
import 'package:signup_signin_app_ui/DB/notes_database.dart';
import 'package:signup_signin_app_ui/auth_sir/auth_service.dart';


class NotePage extends StatefulWidget {
  const NotePage({super.key});
  @override
  State<NotePage> createState() => _NotePageState();
}
class _NotePageState extends State<NotePage> {
  final _noteController = TextEditingController();
  final notesdb = NotesDatabase();
  final authService = AuthService();
    void addNewNote() {
    showDialog(
      context: context, 
      builder: (context)=> AlertDialog(
        title: Text("Add New Note"),
        content: TextField( 
            controller: _noteController,
        ),
     // now , cancel;, and, save button
     actions: [
        TextButton(onPressed: () {
        
        Navigator.pop(context);
        _noteController.clear();
        },child: Text('Cancel')),


        TextButton(onPressed: () async{
            try
            {
                // final newNote = noteController.text; 
          await notesdb.insertNotes(_noteController.text); 

          if(mounted){
            ScaffoldMessenger.of( context).showSnackBar(SnackBar(content: Text("Insertion Successful")),);
          }
            } 
            catch(e)
            {
               if(mounted)
                {
            ScaffoldMessenger.of( context).showSnackBar(
              SnackBar(content: Text("Error")),
              );
                }
            }
        }, child: Text("save")),
     ],

    ));

    }
void updateNotes(dynamic id, String oldContent ){

        showDialog(
      context: context, 
      builder: (context)=> AlertDialog(
        title: Text("Update Note"),
        content: TextField(   // textfield e lihbo,, so, controller lage-- globally -- func--note controller
                 
                 controller: _noteController,
        ),
     


     // now , cancel;, and, save button

     actions: [
        TextButton(onPressed: () {
        
        Navigator.pop(context);
        _noteController.clear();
        },child: Text('Cancel')),


        TextButton(
          onPressed: () async{
            try
            {
                // final newNote = noteController.text;
                // final updateNote = _noteController.text;
                // direct pass

          await notesdb.updateNotes(id, _noteController.text);  // DB er insert method call korbo

          if(mounted){
            ScaffoldMessenger.of( context).showSnackBar(SnackBar(content: Text("Update Successful")),);
          }
            } 
            
            catch(e)
            {
               if(mounted)
                {
            ScaffoldMessenger.of( context).showSnackBar(
              SnackBar(content: Text("Error")),
              );
                }
            }
        }, child: Text("save")),
     ],

    ));
}
void deleteNotes(dynamic id)async{
  try
  {
     await notesdb.deleteNotes(id);

     if(mounted)
     {
        ScaffoldMessenger.of( context).showSnackBar(
        SnackBar(content: Text("Deletion Successful")),
         );
    }
  }
  catch(e)
  {
    if(mounted)
    {
        ScaffoldMessenger.of( context).showSnackBar(
        SnackBar(content: Text("Error: $e")),
        );
    }
  }
}
  @override
  Widget build(BuildContext context) {

    final uid = authService.getCurrentUserUid();
    return Scaffold(
        appBar: AppBar(

            title: Text('Notes Page'),
            centerTitle: true,
        ),

     floatingActionButton: FloatingActionButton(
        onPressed: addNewNote,
         child: Icon(Icons.add),
         ),
      body:StreamBuilder(
      stream: notesdb.notesTable.stream(primaryKey: ['id']).eq('uid',uid!),
     builder:(context,snapshot)
     {
      if(!snapshot.hasData)
      {
        return CircularProgressIndicator();
      }
      final notes = snapshot.data!;
      return ListView.builder(
        itemCount: notes.length,
        itemBuilder: (context, index){
          final note= notes[index];
          final id = note['id'];
          final content = note['content'];
          
          return Card(
            child: ListTile(
              leading: Text("$id"),
              title: Text(content),
              trailing: Row(
            
                mainAxisSize: MainAxisSize.min,
               children: [
                IconButton(onPressed: ( ){ 
                  deleteNotes(id);
                }, icon: Icon(Icons.delete)),
                IconButton(onPressed: () { 

                  updateNotes(id, content);
                }, icon:Icon(Icons.edit))
               ],
            
              ),
            ),
          );
        });
     }),
    );
  }
}


