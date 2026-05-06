// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';

class Counter extends StatelessWidget {
  final int count;
  Counter({
    Key? key,
    required this.count,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
        child: Text(
      'You have tapped $count times',
      style: Theme.of(context).textTheme.headlineMedium,
    ));
  }
}
