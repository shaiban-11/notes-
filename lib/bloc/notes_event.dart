part of 'notes_bloc.dart';

abstract class NotesEvent {}
class Addnotesevent  extends NotesEvent{
  final String notes;
  Addnotesevent({required this.notes});
}
class DeleteNotes extends NotesEvent{
  final int index;
  DeleteNotes({required this.index});
}
