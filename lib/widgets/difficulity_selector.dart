import 'package:flutter/material.dart';

class DifficultySelector extends StatelessWidget {
  final void Function(String) onSelect;

  const DifficultySelector({required this.onSelect, super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ElevatedButton(onPressed: () => onSelect('Easy'), child: const Text('Easy')),
        ElevatedButton(onPressed: () => onSelect('Medium'), child: const Text('Medium')),
        ElevatedButton(onPressed: () => onSelect('Hard'), child: const Text('Hard')),
      ],
    );
  }
}
