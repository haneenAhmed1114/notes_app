import 'package:flutter/material.dart';
import 'package:notes_app/models/note_item_model.dart';
import 'package:notes_app/shared/widgets/edit_note_view_body.dart';


class EditNoteView extends StatelessWidget {
   EditNoteView({super.key,required this.note});

   final NoteItemModel note;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:EditNoteViewBody(
        note: note,
      ),
    );
  }
}
