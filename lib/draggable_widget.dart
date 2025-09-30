import 'package:flutter/material.dart';

class DraggableWidget extends StatefulWidget {
  const DraggableWidget({super.key, required this.color});

  final Color color;

  @override
  State<DraggableWidget> createState() => _DraggableWidgetState();
}

class _DraggableWidgetState extends State<DraggableWidget> {
  bool isDragCompleted = false;

  @override
  Widget build(BuildContext context) {
    return Draggable(
      data: widget.color,
      childWhenDragging: Container(
        height: 80,
        width: 80,
        decoration: BoxDecoration(
          color: widget.color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(80),
        ),
      ),
      onDragCompleted: () {
        setState(() {
          isDragCompleted = true;
        });
      },
      onDraggableCanceled: (velocity, offset) {},
      feedback: Container(
        height: 80,
        width: 80,
        decoration: BoxDecoration(
          color: widget.color,
          borderRadius: BorderRadius.circular(80),
        ),
      ),
      child: Container(
        height: 80,
        width: 80,
        decoration: BoxDecoration(
          color: isDragCompleted ? widget.color.withOpacity(0.1) : widget.color,
          borderRadius: BorderRadius.circular(80),
        ),
      ),
    );
  }
}
