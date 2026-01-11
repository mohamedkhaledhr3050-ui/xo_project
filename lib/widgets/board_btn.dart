import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class BoardBtn extends StatelessWidget {
  String title;
  void Function(int) onBoardClicked;
  int index;

  BoardBtn({required this.title , required this.onBoardClicked , required this.index});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: () {
          onBoardClicked(index);
        },
        child: Container(
          child: title.isEmpty
              ? null
              : SvgPicture.asset('assets/images/${title}_img.svg'),
        ),
      ),
    );
  }
}
