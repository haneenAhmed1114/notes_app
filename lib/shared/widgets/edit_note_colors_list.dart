import 'package:flutter/material.dart';
import 'package:notes_app/models/note_item_model.dart';
import '../constants/constants.dart';
import 'custom_color_item.dart';

class EditNoteColorsList extends StatefulWidget {
   EditNoteColorsList({super.key,required this.note});
  NoteItemModel note;


  @override
  State<EditNoteColorsList> createState() => _EditNoteColorsListState();
}

class _EditNoteColorsListState extends State<EditNoteColorsList> {

  late int currentIndex ;
  @override
  void initState() {
  currentIndex = colors.indexOf(Color(widget.note.color));
  }
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 2 * 38,
      child: ListView.builder(
        itemBuilder: (context, index) => Padding(
          padding: const EdgeInsets.symmetric(horizontal: 6),
          child: GestureDetector(
            onTap: () {
              currentIndex = index;
              widget.note.color=colors[index].value;
              setState(() {});
            },
            child: CustomColorItem(
              color: colors[index],
              isActive: currentIndex==index,
            ),
          ),
        ),
        itemCount: colors.length,
        scrollDirection: Axis.horizontal,
      ),
    );
  }
}
