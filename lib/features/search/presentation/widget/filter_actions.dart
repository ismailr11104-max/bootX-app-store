import 'package:flutter/material.dart';

class FilterActions extends StatelessWidget {
  final VoidCallback onReset;

  const FilterActions({super.key, required this.onReset});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text(
          'Filters',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        TextButton(onPressed: onReset, child: const Text('RESET')),
      ],
    );
  }
}
