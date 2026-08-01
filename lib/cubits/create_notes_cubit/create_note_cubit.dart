import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';
import 'package:notes_app/cubits/create_notes_cubit/create_notes_states.dart';
import 'package:notes_app/models/note_item_model.dart';
import 'package:notes_app/shared/constants/constants.dart';

class CreateNoteCubit extends Cubit<CreateNoteState> {
  CreateNoteCubit() : super(CreateNoteInitialState());

  static CreateNoteCubit get(context) => BlocProvider.of(context);

  List<NoteItemModel> notes = [];

  void fetchAllNotes() {
    try {
      var noteBox = Hive.box<NoteItemModel>(kNotesBox);

      notes = noteBox.values.toList();
      print(notes.length);

      emit(CreateNoteSuccessState(notes: notes));
    } catch (error) {
      emit(CreateNoteErrorState(error: error.toString()));
    }
  }
}
