import 'package:aljadco_open_balance/core/const/colors.dart';
import 'package:aljadco_open_balance/view/settings_feature/widgets/support/widgets/smart_assistant/smart_assistant.dart';
import 'package:flutter/material.dart';

class GlobalDraggableButton extends StatefulWidget {
  const GlobalDraggableButton({super.key});

  @override
  State<GlobalDraggableButton> createState() => _GlobalDraggableButtonState();
}

class _GlobalDraggableButtonState extends State<GlobalDraggableButton> {
  Offset position = const Offset(20, 100); // مكان الزرار الابتدائي

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: position.dx,
      top: position.dy,
      child: Draggable(
        feedback: _buildButton(opacity: 0.5), // شكل الزرار وإنت بتسحبه
        childWhenDragging: Container(), // يختفي من مكانه القديم وإنت بتسحبه
        onDragEnd: (details) {
          setState(() {
            position = details.offset; // تثبيت المكان الجديد بعد السحب
          });
        },
        child: _buildButton(),
      ),
    );
  }

  Widget _buildButton({double opacity = 1.0}) {
    return Opacity(
      opacity: opacity,
      child: GestureDetector(
        onTap: () =>  openSmartAssistant(context),
        child: Container(
          width: 60,
          height: 60,
          decoration:  BoxDecoration(
            color: AppColors.selectedColor,
            shape: BoxShape.circle,
            boxShadow: [BoxShadow(blurRadius: 10, color: Colors.black26)],
          ),
          child: const Icon(Icons.support_agent, color: Colors.white, size: 30),
        ),
      ),
    );
  }
}