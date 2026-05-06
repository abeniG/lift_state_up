// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';

class EvenOdd extends StatelessWidget {
  final int count;
  EvenOdd({
    Key? key,
    required this.count,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return count % 2 == 0
        ? const Text('This is Even')
        : const Text('This is odd');
  }
}
