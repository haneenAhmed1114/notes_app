abstract class AddNoteState{}

class AddNoteInitialState extends AddNoteState{}

class AddNoteLoadingState extends AddNoteState{}

class AddNoteSuccessState extends AddNoteState{}

class AddNoteErrorState extends AddNoteState{
  String error;
  AddNoteErrorState({required this.error});
}


