import 'package:signup_signin_app_ui/auth_sir/auth_service.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
class NotesDatabase{
  final notesTable = Supabase.instance.client.from('notes');   //name of table
  final authService = AuthService();

  //insert or create method
  Future<void>insertNotes(String content)async{
    final uid = authService.getCurrentUserUid();

  // by default - uid
  await notesTable.insert({'content':content, 'uid':uid}); 
  }

   //update
   Future<void>updateNotes(dynamic noteId, String content)async{
    await notesTable.update({'content':content}).eq('id', noteId); 
  
   }
   //Delete
   Future<void>deleteNotes(dynamic noteId)async{
    await notesTable.delete().eq('id', noteId); 
   }
}

