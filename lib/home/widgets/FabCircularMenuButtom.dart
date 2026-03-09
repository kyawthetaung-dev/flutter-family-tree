import 'package:flutter/material.dart';

class FabCircularMenuButtom extends StatelessWidget {
  const FabCircularMenuButtom({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    const widthAndSize = 75.0;
    return InkWell(
      child: Ink(
        width: widthAndSize,
        height: widthAndSize,
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Padding(padding: const EdgeInsets.all(5), child: Icon(icon)),
          Text(label, textAlign: TextAlign.center)
        ]),
      ),
      onTap: onTap,
      borderRadius: BorderRadius.circular(100),
    );
  }
}
