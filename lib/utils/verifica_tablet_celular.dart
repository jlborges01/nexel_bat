import 'dart:math';
import 'package:flutter/material.dart';

bool isTablet(BuildContext context) {
  final size = MediaQuery.of(context).size;
  final diagonal = sqrt(size.width * size.width + size.height * size.height);
  final pixelRatio = MediaQuery.of(context).devicePixelRatio;
  final screenInches = diagonal / (pixelRatio * 160);
  return screenInches >= 7.0; // considera tablet se tiver 7" ou mais
}
