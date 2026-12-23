import 'package:flutter/material.dart';

import '../models/dessert_item.dart';

/// Visual badge for a falling item and for the Game Over item list.
class ItemBadge extends StatelessWidget {
  const ItemBadge({super.key, required this.type, this.size = 52});

  final DessertItem type;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Color(type.colorValue),
        shape: BoxShape.circle,
        border: Border.all(color: Colors.black26, width: 1.5),
        boxShadow: const [
          BoxShadow(blurRadius: 4, color: Colors.black26, offset: Offset(0, 2)),
        ],
      ),
      child: Image.asset(
        type.assetPath,
        width: size,
        height: size,
        fit: BoxFit.contain,
        semanticLabel: type.label,
      ),
    );
  }
}
