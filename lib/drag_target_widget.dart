import 'package:flutter/material.dart';

class DragTargetWidget extends StatefulWidget {
  const DragTargetWidget({super.key, required this.color});
  final Color color;

  @override
  State<DragTargetWidget> createState() => _DragTargetWidgetState();
}

class _DragTargetWidgetState extends State<DragTargetWidget> {
  Color? filledColor;
  bool isTrue = false;

  @override
  void initState() {
    filledColor = widget.color;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return DragTarget(
      onAcceptWithDetails: (draggedColor) {
        if (draggedColor.data == widget.color) {
          setState(() {
            filledColor = draggedColor.data as Color;
            isTrue = true;
          });
        }
      },
      onWillAcceptWithDetails: (color) => true,
      onLeave: (data) {},
      builder: (context, candidateData, rejectedData) => Container(
        height: 80,
        width: 80,
        decoration: BoxDecoration(
          color: isTrue ? filledColor : filledColor!.withOpacity(0.1),
          borderRadius: BorderRadius.circular(4),
          border: Border.all(color: filledColor!, width: 2),
        ),
        child: isTrue
            ? Icon(Icons.check, color: Colors.white)
            : Icon(Icons.close, color: Colors.white),
      ),
    );
  }
}
