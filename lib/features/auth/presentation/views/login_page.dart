import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/app_colors.dart';
import '../widgets/animated_role_button.dart';
import '../providers/auth_provider.dart';
import '../providers/auth_state.dart';
import '../../../hero/hero_home_screen.dart';
// Pantallas de destino
import 'registro_rider.dart';
import 'registro_hero.dart';

// =========================================================
// WIDGET DE PÁGINA DE LOGIN
// =========================================================

class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({super.key});

  @override
  ConsumerState<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _showLoginForm = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authNotifierProvider);

    // Escuchar cambios en authNotifierProvider dentro del build
    ref.listen(
      authNotifierProvider,
      (previous, next) {
        if (next.errorMessage != null && next.errorMessage!.isNotEmpty) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(next.errorMessage!),
              duration: const Duration(milliseconds: 2000),
            ),
          );
        }

        final wasAuthenticated = previous?.isAuthenticated ?? false;
        if (!wasAuthenticated && next.isAuthenticated) {
          // Navegar al home después del login exitoso
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) => const HeroHomeScreen(),
            ),
          );
        }
      },
    );
    return Scaffold(
      backgroundColor: backgroundWhite,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: <Widget>[
                _buildLogoSection(),
                const SizedBox(height: 24),
                _buildWelcomeSection(),
                const SizedBox(height: 32),

                if (!_showLoginForm) ...[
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
                  const SizedBox(height: 16),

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
                  const SizedBox(height: 16),

                  // Botón para mostrar formulario de login
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed: () {
                        setState(() {
                          _showLoginForm = true;
                        });
                      },
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        side: const BorderSide(color: primaryOrange, width: 2),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        '¿Ya tienes cuenta? Inicia sesión',
                        style: TextStyle(
                          color: primaryOrange,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ] else ...[
                  // Formulario de login
                  _buildLoginForm(context, authState),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed: () {
                        setState(() {
                          _showLoginForm = false;
                          _emailController.clear();
                          _passwordController.clear();
                        });
                      },
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        side: const BorderSide(color: textGray600, width: 1),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        'Volver a seleccionar rol',
                        style: TextStyle(
                          color: textGray600,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ]
              ],
            ),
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
      padding: const EdgeInsets.only(top: 8.0),
      child: Center(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset('assets/logo_1.png', height: 100, fit: BoxFit.contain),
          ],
        ),
      ),
    );
  }

  Widget _buildWelcomeSection() {
    return Column(
      children: [
        // Título de bienvenida principal
        Text(
          '¡Bienvenido!',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.w600,
            color: textGray900,
            letterSpacing: -0.5,
          ),
        ),
        const SizedBox(height: 16),
        // Subtítulo descriptivo
        Text(
          'Tu plataforma de confianza para',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w400,
            color: textGray600,
            height: 1.4,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 4),
        Text(
          'encontrar y entregar lo que necesitas',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w400,
            color: textGray600,
            height: 1.4,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 24),
        // Texto de instrucción
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: backgroundGray50,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: borderGray100, width: 1),
          ),
          child: Text(
            'Selecciona tu rol para comenzar',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w500,
              color: textGray700,
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }

  Widget _buildLoginForm(BuildContext context, AuthState authState) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Inicia sesión',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w600,
            color: textGray900,
          ),
        ),
        const SizedBox(height: 24),
        // Email field
        TextField(
          controller: _emailController,
          keyboardType: TextInputType.emailAddress,
          style: const TextStyle(color: textGray900),
          decoration: InputDecoration(
            labelText: 'Correo electrónico',
            hintText: 'email@domain.com',
            hintStyle: TextStyle(color: textGray600.withOpacity(0.5)),
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: backgroundGray50, width: 1.0),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: primaryOrange, width: 2.0),
            ),
            contentPadding: const EdgeInsets.symmetric(
              vertical: 18,
              horizontal: 16,
            ),
          ),
        ),
        const SizedBox(height: 16),
        // Password field
        TextField(
          controller: _passwordController,
          obscureText: true,
          style: const TextStyle(color: textGray900),
          decoration: InputDecoration(
            labelText: 'Contraseña',
            hintText: 'Tu contraseña',
            hintStyle: TextStyle(color: textGray600.withOpacity(0.5)),
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: backgroundGray50, width: 1.0),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: primaryOrange, width: 2.0),
            ),
            contentPadding: const EdgeInsets.symmetric(
              vertical: 18,
              horizontal: 16,
            ),
          ),
        ),
        const SizedBox(height: 32),
        // Login button
        SizedBox(
          width: double.infinity,
          height: 56,
          child: ElevatedButton(
            onPressed: authState.isLoading
                ? null
                : () {
                    final email = _emailController.text.trim();
                    final password = _passwordController.text.trim();
                    if (email.isNotEmpty && password.isNotEmpty) {
                      ref
                          .read(authNotifierProvider.notifier)
                          .signInWithEmail(email, password);
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            'Por favor ingresa email y contraseña',
                          ),
                        ),
                      );
                    }
                  },
            style: ElevatedButton.styleFrom(
              backgroundColor: primaryOrange,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: authState.isLoading
                ? const SizedBox(
                    width: 24,
                    height: 24,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Colors.white,
                    ),
                  )
                : const Text(
                    'Iniciar sesión',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
          ),
        ),
      ],
    );
  }
}
