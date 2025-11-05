import 'dart:io';
import 'package:flutter/material.dart';

/// Common app image which handles network, assets and local file paths
class CommonAppImage extends StatelessWidget {
  final String imagePath;
  final double radius;
  final double? height;
  final double? width;
  final BoxFit? fit;
  final Color? color;

  const CommonAppImage({
    super.key,
    required this.imagePath,
    this.height,
    this.width,
    this.radius = 0,
    this.fit = BoxFit.cover,
    this.color
  });
  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: width,
      clipBehavior: Clip.hardEdge,
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(radius)),
      child: imagePath.startsWith('http')
          ? Image.network(
        imagePath,
        height: height,
        width: width,
        fit: fit,
        color: color,
      )
          : imagePath.contains('assets')
          ? Image.asset(
        imagePath,
        height: height,
        width: width,
        fit: fit,
        color: color,
      )
          : Image.file(
        File(imagePath),
        height: height,
        width: width,
        fit: fit,
        color: color,
      ),
    );
  }
}