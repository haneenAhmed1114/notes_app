import 'package:notes_app/models/note_item_model.dart';

abstract class CreateNoteState{}

class CreateNoteInitialState extends CreateNoteState{}

class CreateNoteLoadingState extends CreateNoteState{}

class CreateNoteSuccessState extends CreateNoteState{
 final List<NoteItemModel> notes ;
  CreateNoteSuccessState({required this.notes});
}

class CreateNoteErrorState extends CreateNoteState{
  String error;
  CreateNoteErrorState({required this.error});
}
