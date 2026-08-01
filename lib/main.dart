import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:notes_app/cubits/create_notes_cubit/create_note_cubit.dart';
import 'package:notes_app/models/note_item_model.dart';
import 'package:notes_app/shared/constants/constants.dart';
import 'package:notes_app/shared/styles/app_theme.dart';
import 'package:notes_app/views/notes_view.dart';

import 'bloc_observer/bloc_observer.dart';

Future<void> main()async
{
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();

  Bloc.observer = MyBlocObserver();

  Hive.registerAdapter(NoteItemModelAdapter());

  await Hive.openBox<NoteItemModel>(kNotesBox);

  runApp(MyApp());
}

class MyApp extends StatelessWidget
{
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CreateNoteCubit()..fetchAllNotes(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
       theme: AppTheme.appTheme,
       home: NotesView(),
      ),
    );
  }
}
