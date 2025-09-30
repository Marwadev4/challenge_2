import 'package:flutter/material.dart';

class DragTargetWidget extends StatefulWidget {
  const DragTargetWidget({super.key, required this.color});
  final Color color;

  @override
  State<DragTargetWidget> createState() => _DragTargetWidgetState();
}

class _DragTargetWidgetState extends State<DragTargetWidget> {
  Color? color;

  @override
  void initState() {
    color = widget.color;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return DragTarget(
      onAcceptWithDetails: (details) {
        if (color == widget.color) color = details.data as Color;
      },
      hitTestBehavior: HitTestBehavior.deferToChild,
      builder: (context, candidateData, rejectedData) => Container(
        height: 80,
        width: 80,
        decoration: BoxDecoration(
          color: candidateData.isNotEmpty
              ? rejectedData.isNotEmpty
                    ? color
                    : color
              : color!.withOpacity(0.1),
          borderRadius: BorderRadius.circular(4),
          border: Border.all(color: color!, width: 2),
        ),
        child: candidateData.isNotEmpty
            ? Icon(Icons.check, color: Colors.white)
            : rejectedData.isEmpty
            ? Icon(Icons.close, color: Colors.white)
            : null,
      ),
    );
  }
}
