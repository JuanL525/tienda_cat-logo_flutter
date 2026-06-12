import 'package:flutter/material.dart';

IconData iconoDeProducto(String tipo) {
  switch (tipo) {
    case 'laptop':
      return Icons.laptop;
    case 'headphones':
      return Icons.headphones;
    case 'watch':
      return Icons.watch;
    case 'camera':
      return Icons.camera_alt;
    case 'keyboard':
      return Icons.keyboard;
    case 'mouse':
      return Icons.mouse;
    default:
      return Icons.shopping_bag;
  }
}
