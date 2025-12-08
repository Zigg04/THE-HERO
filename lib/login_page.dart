import 'package:flutter/material.dart';
// Archivo de colores centralizado para consistencia
import 'theme/app_colors.dart';
// Pantallas de destino
import 'registro/registro_rider.dart';
import 'registro/registro_hero.dart';

// =========================================================
// 1. WIDGET ANIMADO: GESTIONA LA ESCALA Y EL CAMBIO DE COLOR
// (Reutilizado del paso anterior, solo se ajustó el padding interno)
// =========================================================

class AnimatedRoleButton extends StatefulWidget {
  final Widget contentWidget;
  final String label;
  final String description;
  final Color color;
  final Color textColor;
  final Color descriptionColor;
  final VoidCallback onTap;

  const AnimatedRoleButton({
    Key? key,
    required this.contentWidget,
    required this.label,
    required this.description,
    required this.color,
    required this.textColor,
    required this.descriptionColor,
    required this.onTap,
  }) : super(key: key);

  @override
  State<AnimatedRoleButton> createState() => _AnimatedRoleButtonState();
}

class _AnimatedRoleButtonState extends State<AnimatedRoleButton> {
  bool _isPressed = false;
  static const Duration _animationDuration = Duration(milliseconds: 150);
  static const double _scaleFactor = 1.02;

  Color _getAnimatedColor(bool isOrangeButton) {
    if (!_isPressed) {
      return widget.color;
    }

    if (isOrangeButton) {
      return const Color(0xFFFFB74D);
    } else {
      return const Color(0xFFFFE0B2);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isOrange = widget.color == primaryOrange;

    return GestureDetector(
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) {
        Future.delayed(_animationDuration, () {
          if (mounted) {
            widget.onTap();
          }
        });
        setState(() => _isPressed = false);
      },
      onTapCancel: () => setState(() => _isPressed = false),

      child: AnimatedContainer(
        duration: _animationDuration,
        curve: Curves.easeOut,

        transform: Matrix4.identity()..scale(_isPressed ? _scaleFactor : 1.0),

        width: double.infinity,
        // CAMBIO: Padding vertical reducido de 40 a 25
        padding: const EdgeInsets.symmetric(vertical: 25, horizontal: 20),
        decoration: BoxDecoration(
          color: _getAnimatedColor(isOrange),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isOrange ? Colors.white : primaryOrange,
            width: 2.0,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black26.withOpacity(_isPressed ? 0.15 : 0.26),
              blurRadius: _isPressed ? 5 : 10,
              offset: Offset(0, _isPressed ? 2 : 5),
            ),
          ],
        ),
        child: Column(
          children: [
            widget.contentWidget,
            const SizedBox(height: 10),
            Text(
              widget.label,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w500,
                color: widget.textColor,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              widget.description,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w400,
                color: widget.descriptionColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// =========================================================
// 2. WIDGET DE PÁGINA DE LOGIN (Compresión vertical)
// =========================================================

class LoginPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: primaryYellow,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              _buildLogoSection(),
              // CAMBIO: Espacio vertical reducido de 20 a 10
              const SizedBox(height: 10),
              _buildWelcomeText(),

              // CAMBIO: Espacio separador antes de los botones reducido de 40.0 a 20.0
              const SizedBox(height: 20.0),

              // Botón de selección de rol: HERO (Consumidor)
              AnimatedRoleButton(
                contentWidget: Image.asset(
                  'assets/wheel.png',
                  width: 40,
                  height: 40,
                ),
                label: 'HERO',
                description: 'Buscar artículos que necesites',
                color: primaryOrange,
                textColor: Colors.white,
                descriptionColor: Colors.white.withOpacity(0.9),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const RegisterHeroScreen(),
                    ),
                  );
                },
              ),
              // CAMBIO: Espacio entre botones reducido de 20 a 15
              const SizedBox(height: 15),

              // Botón de selección de rol: RIDER (Repartidor)
              AnimatedRoleButton(
                contentWidget: Icon(
                  Icons.local_shipping,
                  size: 30,
                  color: primaryOrange,
                ),
                label: 'RIDER',
                description: 'Conviértete en repartidor',
                color: Colors.white,
                textColor: textGray900,
                descriptionColor: textGray600,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const RegisterRiderScreen(),
                    ),
                  );
                },
              ),
              // CAMBIO: Espacio final reducido de 20 a 15
              const SizedBox(height: 15),
            ],
          ),
        ),
      ),
    );
  }

  // ---------------------------------------------------------
  // MÉTODOS DE CONSTRUCCIÓN DEL LOGO Y TEXTO
  // ---------------------------------------------------------

  Widget _buildLogoSection() {
    return Padding(
      // CAMBIO: Padding superior ajustado de 10.0 a 0.0 para subir el logo
      padding: const EdgeInsets.only(top: 0.0),
      child: Center(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            // CAMBIO: Altura reducida de 70 a 50
            Image.asset('assets/the.png', height: 50, fit: BoxFit.contain),
            const SizedBox(width: 0),
            // CAMBIO: Altura reducida de 140 a 100
            Image.asset(
              'assets/logo_hero.png',
              height: 100,
              fit: BoxFit.contain,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildWelcomeText() {
    return Column(
      children: [
        Text(
          'Bienvenid@s a',
          style: TextStyle(fontSize: 22, color: textGray600),
        ),
        Text(
          'THE HERO',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.w500, // Medium
            color: textGray900,
          ),
        ),
        // CAMBIO: Espacio interno reducido de 20 a 10
        const SizedBox(height: 10),
        Text(
          'Selecciona tu rol para',
          style: TextStyle(fontSize: 18, color: textGray900),
        ),
        Text('comenzar', style: TextStyle(fontSize: 18, color: textGray900)),
      ],
    );
  }
}
