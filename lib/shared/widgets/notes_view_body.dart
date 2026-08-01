import 'package:flutter/material.dart';
import 'package:notes_app/shared/widgets/custom_app_bar.dart';
import 'package:notes_app/shared/widgets/notes_list_view.dart';

class NotesViewBody extends StatelessWidget {
  const NotesViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Column(
        children: [
           CustomAppBar(title: 'Notes',icon: Icons.search_rounded,),
          Expanded(
              child: NotesListView(),
          ),
        ],
      ),
    );
  }
}
