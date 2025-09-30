import 'package:flutter/material.dart';

class DraggableWidget extends StatefulWidget {
  const DraggableWidget({super.key});

  @override
  State<DraggableWidget> createState() => _DraggableWidgetState();
}

class _DraggableWidgetState extends State<DraggableWidget> {
  bool isDragCompleted = false;

  @override
  Widget build(BuildContext context) {
    return Draggable(
      data: Colors.red,
      childWhenDragging: Container(
        height: 100,
        width: 100,
        decoration: BoxDecoration(
          color: Colors.red.shade100,
          borderRadius: BorderRadius.circular(50),
        ),
      ),
      onDragCompleted: () {
        setState(() {
          isDragCompleted = true;
        });
      },
      child: Container(
        height: 100,
        width: 100,
        decoration: BoxDecoration(
          color: isDragCompleted ? Colors.red.shade100 : Colors.red,
          borderRadius: BorderRadius.circular(50),
        ),
      ),
      onDraggableCanceled: (velocity, offset) {},
      feedback: Container(
        height: 100,
        width: 100,
        decoration: BoxDecoration(
          color: Colors.red.shade400,
          borderRadius: BorderRadius.circular(50),
        ),
      ),
    );
  }
}
