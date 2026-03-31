import 'dart:convert';

import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'notes_event.dart';
part 'notes_state.dart';

class NotesBloc extends Bloc<NotesEvent, NotesState> {
  NotesBloc() : super(NotesState(notes: [])) {
    Loadnotes();
    on<Addnotesevent>((event, emit) {
      final updatedlist = List<String>.from(state.notes);
      updatedlist.add(event.notes);
       saveNotes(updatedlist);
      emit(NotesState(notes: updatedlist));
      
    });
    on<DeleteNotes>((event, emit) {
      final updatedlist = List<String>.from(state.notes);
      updatedlist.removeAt(event.index);
      saveNotes(updatedlist);
      emit(NotesState(notes: updatedlist));
    });
  }
  Future<void>saveNotes(List<String>notes)async {
    final prefs= await SharedPreferences.getInstance();
   prefs.setString("notes",jsonEncode(notes));
    
  }
  Future<void>Loadnotes()async{
    final prefs=await SharedPreferences.getInstance();
    final data=prefs.getString("notes");
    if(data!=null){
      final List<String>notes=List<String>.from(jsonDecode(data));
      emit(NotesState(notes: notes));

    }
  }
}
