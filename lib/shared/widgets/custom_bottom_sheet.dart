import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:notes_app/cubits/create_notes_cubit/create_note_cubit.dart';
import 'package:notes_app/models/note_item_model.dart';
import 'package:notes_app/shared/widgets/custom_colors_list_view.dart';
import 'package:notes_app/shared/widgets/custom_elevated_button.dart';
import 'package:notes_app/shared/widgets/custom_text_form_field.dart';
import '../../cubits/add_note_cubit/add_note_cubit.dart';
import '../../cubits/add_note_cubit/add_note_states.dart';

class AddNoteBottomSheet extends StatefulWidget {
  const AddNoteBottomSheet({super.key});

  @override
  State<AddNoteBottomSheet> createState() => _AddNoteBottomSheetState();
}

class _AddNoteBottomSheetState extends State<AddNoteBottomSheet> {
  final titleController = TextEditingController();
  final contentController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {

    return Padding(
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Form(
        key: formKey,
        child: BlocProvider(
          create: (_) => AddNoteCubit(),
          child: BlocConsumer<AddNoteCubit, AddNoteState>(
            listener: (context, state) {
              if (state is AddNoteSuccessState) {
                BlocProvider.of<CreateNoteCubit>(context).fetchAllNotes();
                Navigator.pop(context, true);
              }

              if (state is AddNoteErrorState) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(state.error)),
                );
              }
            },
            builder: (context, state) {
              final cubit = AddNoteCubit.get(context);

              return ModalProgressHUD(
                inAsyncCall: state is AddNoteLoadingState,
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const SizedBox(height: 32),

                      CustomTextFormField(
                        hintText: 'Title',
                        keyboardType: TextInputType.text,
                        controller: titleController,
                        maxLines: 1,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Title must not be empty';
                          }
                          return null;
                        },
                      ),

                      const SizedBox(height: 16),

                      CustomTextFormField(
                        hintText: 'Content',
                        keyboardType: TextInputType.text,
                        controller: contentController,
                        maxLines: 3,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Content must not be empty';
                          }
                          return null;
                        },
                      ),

                      const SizedBox(height: 30),
                      
                      CustomColorsListView(),

                      const SizedBox(height: 30),

                      CustomElevatedButton(
                        text: 'Add',
                        onPressed: () {
                          if (formKey.currentState!.validate()) {
                            final currentDate = DateTime.now();

                            final formattedDate =
                            DateFormat('dd-MM-yyyy').format(currentDate);

                            final note = NoteItemModel(
                              title: titleController.text,
                              subTitle: contentController.text,
                              date: formattedDate,
                              color: Colors.cyan.value,
                            );

                            cubit.addNote(note);
                          }
                        },
                      ),

                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
