import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../utils/icono_producto.dart';

class ProductoImagen extends StatelessWidget {
  final String imagenUrl;
  final double? iconSize;
  final BorderRadius? borderRadius;

  const ProductoImagen({
    super.key,
    required this.imagenUrl,
    this.iconSize,
    this.borderRadius,
  });

  bool get _esUrl =>
      imagenUrl.startsWith('http://') || imagenUrl.startsWith('https://');

  @override
  Widget build(BuildContext context) {
    final radius = borderRadius ?? BorderRadius.zero;

    if (!_esUrl) {
      return Container(
        decoration: BoxDecoration(
          color: AppColors.divider,
          borderRadius: radius,
        ),
        child: Center(
          child: Icon(
            iconoDeProducto(imagenUrl),
            size: iconSize ?? 52,
            color: AppColors.textSecondary,
          ),
        ),
      );
    }

    return ClipRRect(
      borderRadius: radius,
      child: Image.network(
        imagenUrl,
        width: double.infinity,
        height: double.infinity,
        fit: BoxFit.cover,
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          return Container(
            color: AppColors.divider,
            child: Center(
              child: SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: AppColors.textMuted,
                  value: loadingProgress.expectedTotalBytes != null
                      ? loadingProgress.cumulativeBytesLoaded /
                          loadingProgress.expectedTotalBytes!
                      : null,
                ),
              ),
            ),
          );
        },
        errorBuilder: (context, error, stackTrace) => Container(
          color: AppColors.divider,
          child: Center(
            child: Icon(
              Icons.broken_image_outlined,
              size: iconSize ?? 40,
              color: AppColors.textMuted,
            ),
          ),
        ),
      ),
    );
  }
}
