import 'package:flutter/material.dart';

/// Empty list.
class EmptyList extends StatelessWidget {
  /// Constructor.
  const EmptyList({super.key});

  @override
  Widget build(BuildContext context) => const Column(
    mainAxisAlignment: MainAxisAlignment.center,
    children: <Widget>[
      Center(child: Text('No notes yet')),
      SizedBox(height: 8),
      Center(child: Text('Press + to add notes')),
    ],
  );
}
