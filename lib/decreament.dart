// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';

class Decreament extends StatelessWidget {
  final VoidCallback onpressed;
  Decreament({
    Key? key,
    required this.onpressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
        onPressed: onpressed, child: const Text('Decreament'));
  }
}
