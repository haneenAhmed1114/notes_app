import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notes_app/cubits/create_notes_cubit/create_note_cubit.dart';
import 'package:notes_app/shared/widgets/custom_bottom_sheet.dart';
import 'package:notes_app/shared/widgets/notes_view_body.dart';

class NotesView extends StatelessWidget {
  const NotesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: const SafeArea(
        child: NotesViewBody(),
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () async {
          final result = await showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            builder: (context) => const AddNoteBottomSheet(),
          );

          if (result == true) {
            context.read<CreateNoteCubit>().fetchAllNotes();
          }
        },
      ),
    );
  }
}
