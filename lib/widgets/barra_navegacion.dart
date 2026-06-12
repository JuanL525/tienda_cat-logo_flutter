import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class BarraNavegacion extends StatelessWidget {
  final int indiceActual;
  final Function(int) onTap;

  const BarraNavegacion({
    super.key,
    required this.indiceActual,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.white,
        border: Border(
          top: BorderSide(color: AppColors.border, width: 1),
        ),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 64,
          child: Row(
            children: [
              _buildBotonNav(0, Icons.home_outlined, Icons.home, 'Inicio'),
              _buildBotonNav(1, Icons.search, Icons.search, 'Buscar'),
              _buildBotonNav(2, Icons.favorite_border, Icons.favorite, 'Favoritos'),
              _buildBotonNav(3, Icons.shopping_bag_outlined, Icons.shopping_bag, 'Carrito'),
              _buildBotonNav(4, Icons.person_outline, Icons.person, 'Perfil'),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBotonNav(
    int indice,
    IconData iconoInactivo,
    IconData iconoActivo,
    String label,
  ) {
    final bool estaActivo = indice == indiceActual;

    return Expanded(
      child: GestureDetector(
        onTap: () => onTap(indice),
        behavior: HitTestBehavior.opaque,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOutCubic,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AnimatedScale(
                scale: estaActivo ? 1.05 : 1.0,
                duration: const Duration(milliseconds: 250),
                curve: Curves.easeOutCubic,
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 200),
                  child: Icon(
                    estaActivo ? iconoActivo : iconoInactivo,
                    key: ValueKey(estaActivo),
                    color: estaActivo ? AppColors.black : AppColors.textMuted,
                    size: 24,
                  ),
                ),
              ),
              const SizedBox(height: 4),
              AnimatedDefaultTextStyle(
                duration: const Duration(milliseconds: 250),
                curve: Curves.easeOutCubic,
                style: TextStyle(
                  color: estaActivo ? AppColors.black : AppColors.textMuted,
                  fontSize: 10,
                  fontWeight: estaActivo ? FontWeight.w700 : FontWeight.w500,
                  letterSpacing: -0.2,
                ),
                child: Text(label),
              ),
              const SizedBox(height: 4),
              AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                curve: Curves.easeOutCubic,
                width: estaActivo ? 4 : 0,
                height: estaActivo ? 4 : 0,
                decoration: const BoxDecoration(
                  color: AppColors.accent,
                  shape: BoxShape.circle,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
