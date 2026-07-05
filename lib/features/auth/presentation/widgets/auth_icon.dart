import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class AuthIcon extends StatelessWidget {
  const AuthIcon({
    super.key,
    required this.assetPath,
    this.width = 20,
    this.height = 20,
    this.color,
  });

  final String assetPath;
  final double width;
  final double height;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      assetPath,
      width: width,
      height: height,
      fit: BoxFit.contain,
      colorFilter: color != null
          ? ColorFilter.mode(color!, BlendMode.srcIn)
          : null,
    );
  }
}
