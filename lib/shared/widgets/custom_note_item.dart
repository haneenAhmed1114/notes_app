import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notes_app/cubits/create_notes_cubit/create_note_cubit.dart';
import 'package:notes_app/models/note_item_model.dart';
import 'package:notes_app/shared/styles/app_styles.dart';
import 'package:notes_app/views/edit_note_view.dart';

class CustomNoteItem extends StatelessWidget {
  const CustomNoteItem({super.key,required this.note});

  final NoteItemModel note;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(builder: (context) => EditNoteView(
            note: note,
          ),)
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Color(note.color),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            ListTile(
              title: Text(note.title,style: AppStyles.titleNoteStyle,),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 16.0,bottom: 16),
                child: Text(note.subTitle,style: AppStyles.subTitleNoteStyle,),
              ),
              trailing: IconButton(onPressed: () {
                note.delete();
                BlocProvider.of<CreateNoteCubit>(context).fetchAllNotes();
              }, icon: Icon(Icons.delete,size:30,color: Colors.black,),),
            ),
            Padding(
              padding: const EdgeInsets.only(right: 24.0),
              child: Text(note.date,style: AppStyles.subTitleNoteStyle.copyWith(
      fontSize: 16,
              ),),
            ),
          ],
        ),
      ),
    );
  }
}
