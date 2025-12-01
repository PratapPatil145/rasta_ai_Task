
import 'package:flutter/material.dart';

import 'constant_color.dart';

class ProgressView extends StatelessWidget {
  final Color? color;

  const ProgressView({this.color});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        height:20,
        width: 20,
        child: CircularProgressIndicator(color: color ?? ConstantColors.white),
      ),
    );
  }
}
