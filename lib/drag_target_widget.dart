import 'package:flutter/material.dart';

class DragTargetWidget extends StatefulWidget {
  const DragTargetWidget({super.key});

  @override
  State<DragTargetWidget> createState() => _DragTargetWidgetState();
}

class _DragTargetWidgetState extends State<DragTargetWidget> {
    Color c = Colors.blue;
    
  @override
  Widget build(BuildContext context) {
    return DragTarget(
      onAcceptWithDetails: (details) {
        c = details.data as Color;
      },
      builder: (context, candidateData, rejectedData) => Container(
        height: 200,
        width: 200,
        decoration: BoxDecoration(
          color: candidateData.isEmpty ? c : Colors.grey,
          border: Border.all(color: candidateData.isEmpty ? c : Colors.grey),
        ),
      ),
    );
  }
}
