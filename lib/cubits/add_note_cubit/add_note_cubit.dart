import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notes_app/models/note_item_model.dart';
import 'package:notes_app/shared/constants/constants.dart';
import 'package:notes_app/shared/styles/app_colors.dart';
import 'add_note_states.dart';


class AddNoteCubit extends Cubit<AddNoteState>
{
  AddNoteCubit():super(AddNoteInitialState());

   static AddNoteCubit get(context)=>BlocProvider.of(context);
   Color? color = AppColors.bergandiColor;

  Future<void> addNote(NoteItemModel note)async
   {
     note.color = color!.value;
     emit(AddNoteLoadingState());
     try
     {
       Box<NoteItemModel> notesBox = Hive.box<NoteItemModel>(kNotesBox);
       await notesBox.add(note);
       emit(AddNoteSuccessState());

     }
     catch(error)
     {
emit(AddNoteErrorState(error: error.toString()));
     }
   }
}