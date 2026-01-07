import 'package:flutter/material.dart';

class CustomIconImg extends StatelessWidget {
  final String path;
  final double height;
  final double width;
  final Color? color;

  const CustomIconImg({
    super.key,
    required this.path,
    this.height = 24.0,
    this.width = 24.0,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      path,
      height: height,
      width: width,
      color: color,
      fit: BoxFit.contain,
    );
  }
}
