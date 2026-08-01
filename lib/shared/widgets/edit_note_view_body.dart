import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notes_app/cubits/create_notes_cubit/create_note_cubit.dart';
import 'package:notes_app/models/note_item_model.dart';
import 'package:notes_app/shared/widgets/edit_note_colors_list.dart';

import 'custom_app_bar.dart';
import 'custom_text_form_field.dart';

class EditNoteViewBody extends StatefulWidget {
   EditNoteViewBody({super.key,required this.note});

  final NoteItemModel note;

  @override
  State<EditNoteViewBody> createState() => _EditNoteViewBodyState();
}

class _EditNoteViewBodyState extends State<EditNoteViewBody> {
  var titleController = TextEditingController();

  var contentController = TextEditingController();

  String? title,content;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Column(
        children: [
          SizedBox(
            height: 30,
          ),
          CustomAppBar(
            title: 'Edit Note',
            icon: Icons.check,
            onPressed: () {
              widget.note.title = title ?? widget.note.title;
              widget.note.subTitle= content ?? widget.note.subTitle;
              widget.note.save();
              BlocProvider.of<CreateNoteCubit>(context).fetchAllNotes();
              Navigator.of(context).pop();
            },
          ) ,
          SizedBox(
            height: 15,
          ),
          CustomTextFormField(
            hintText:widget.note.title,
            keyboardType: TextInputType.text,
            controller: titleController,
            maxLines: 1,
            onChanged: (value) {
              title = value;
            },
            validator: (value) {

            },
          ),
          SizedBox(
            height: 16,
          ),
          CustomTextFormField(
            hintText: widget.note.subTitle,
            keyboardType: TextInputType.text,
            controller: contentController,
            onChanged: (value) {
              content = value;
            },
            maxLines: 3,
            validator: (value) {

            },),
          SizedBox(
            height: 16,
          ),
          EditNoteColorsList(
            note: widget.note,
          ),
        ],
      ),
    );
  }
}
