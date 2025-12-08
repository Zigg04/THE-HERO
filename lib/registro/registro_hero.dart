import 'package:flutter/material.dart';
// Tu archivo de colores (sube un nivel)
import '../theme/app_colors.dart';
// La pantalla siguiente (asumo que está en la misma carpeta registro/)
import 'password_hero.dart';

class RegisterHeroScreen extends StatefulWidget {
  const RegisterHeroScreen({super.key});

  @override
  State<RegisterHeroScreen> createState() => _RegisterHeroScreenState();
}

class _RegisterHeroScreenState extends State<RegisterHeroScreen> {
  // Controlador para leer el texto del input
  final TextEditingController _emailController = TextEditingController();
  // Clave global para validar el formulario
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  void _submitForm() {
    // Si el formulario es válido (cumple las reglas del validator)
    if (_formKey.currentState!.validate()) {
      // Navegar a la pantalla de password de Hero
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const PasswordHeroScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Fondo claro según diseño (usando tu paleta: bg-gray-50) [cite: 314, 461]
      backgroundColor: backgroundGray50,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        // Icono de flecha en text-gray-900 [cite: 318]
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: textGray900),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          // Padding horizontal p-6 (24px) [cite: 447]
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // 1. LOGO SECTION
                _buildLogoSection(),

                const SizedBox(height: 30),

                // 2. TEXTOS DE BIENVENIDA
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12, // p-3 (12px) [cite: 446]
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    // bg-orange-50 o bg-orange-100 (para destacados) [cite: 328, 329]
                    color: primaryOrange.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    'Registro Hero',
                    style: TextStyle(
                      color:
                          primaryOrange, // Naranja Principal [cite: 239, 455]
                      fontWeight:
                          FontWeight.w500, // Medium (500) para etiquetas/badges
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                const Text(
                  'Crear una cuenta',
                  style: TextStyle(
                    fontSize: 24, // H1: ~24px [cite: 342]
                    fontWeight:
                        FontWeight.w500, // H1: 500 (Medium) [cite: 343, 399]
                    color: textGray900, // text-gray-900 [cite: 318, 462]
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Introduce tu correo electrónico para registrarte en esta aplicación',
                  textAlign: TextAlign.center,
                  // Párrafo: 16px, text-gray-600 [cite: 363, 320]
                  style: TextStyle(fontSize: 16, color: textGray600),
                ),

                const SizedBox(height: 40),

                // 3. INPUT DE EMAIL
                TextFormField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  // Input: 16px, Peso 400 (Normal) [cite: 379, 380]
                  style: const TextStyle(
                    color: textGray900,
                    fontSize: 16,
                    fontWeight: FontWeight.normal,
                  ),
                  decoration: InputDecoration(
                    hintText: 'email@domain.com',
                    // Placeholder: text-gray-400 o similar [cite: 322]
                    hintStyle: TextStyle(color: textGray600.withOpacity(0.5)),
                    filled: true,
                    fillColor: Colors.white, // bg-white [cite: 315]
                    contentPadding: const EdgeInsets.symmetric(
                      vertical: 16, // p-4 (16px) [cite: 446]
                      horizontal: 20,
                    ),
                    // Border y EnabledBorder ajustados para ser más consistentes con border-gray-300
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(
                        12,
                      ), // rounded-xl (12px) [cite: 447]
                      borderSide: const BorderSide(
                        color: Colors.grey,
                        width: 1.0,
                      ), // Ajuste a un gris más visible que grey.shade300
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(
                        color: Colors.grey.shade300,
                        width: 1.0,
                      ), // border-gray-300 [cite: 326]
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(
                        color:
                            primaryOrange, // Borde enfocado con Naranja Principal [cite: 239]
                        width: 2,
                      ),
                    ),
                  ),
                  // Lógica de Validación (se mantiene)
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Por favor ingresa un correo';
                    }
                    final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+');
                    if (!emailRegex.hasMatch(value)) {
                      return 'Ingresa un correo válido';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 20),

                // 4. BOTÓN CONTINUAR
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _submitForm,
                    style: ElevatedButton.styleFrom(
                      backgroundColor:
                          primaryOrange, // Naranja Principal [cite: 239, 455]
                      // Usar el color hover/pressed (#E67300) para el estado 'pressed' (simulado por MaterialStateProperty)
                      foregroundColor: const Color(
                        0xFFE67300,
                      ), // Este es el color del texto cuando es presionado, pero el texto es blanco. En su lugar se ajusta el `backgroundColor` al estado `pressed` en la versión Rider.
                      padding: const EdgeInsets.symmetric(
                        vertical: 16,
                      ), // p-4 (16px) [cite: 446]
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                          12,
                        ), // rounded-xl (12px) [cite: 447]
                      ),
                      elevation:
                          2, // Sombra suave (simulando shadow-sm o shadow-lg) [cite: 447]
                    ),
                    child: const Text(
                      'Continuar',
                      style: TextStyle(
                        fontSize:
                            18, // Botón: 16px (text-base) es el estándar, pero 18px está OK. Se ajustará el peso.
                        fontWeight: FontWeight
                            .w600, // Semibold (600) para énfasis extra
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                // 5. SEPARADOR "O"
                Row(
                  children: [
                    Expanded(
                      child: Divider(color: Colors.grey.shade300),
                    ), // border-gray-300 [cite: 326]
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: Text(
                        'o',
                        style: TextStyle(color: textGray600),
                      ), // text-gray-600 [cite: 320]
                    ),
                    Expanded(child: Divider(color: Colors.grey.shade300)),
                  ],
                ),

                const SizedBox(height: 30),

                // 6. BOTONES SOCIALES
                _buildSocialButton(
                  icon:
                      Icons.g_mobiledata, // Icono nativo de Google (aproximado)
                  label: 'Continuar con Google',
                  isApple: false,
                  onTap: () {
                    // Lógica futura de Google Sign In
                  },
                ),
                const SizedBox(height: 15),
                _buildSocialButton(
                  icon: Icons.apple, // Icono nativo de Apple
                  label: 'Continuar con Apple',
                  isApple: true,
                  onTap: () {
                    // Lógica futura de Apple Sign In
                  },
                ),

                const SizedBox(height: 40),

                // 7. FOOTER LEGAL
                Padding(
                  padding: const EdgeInsets.only(bottom: 20),
                  child: Text(
                    'Al hacer clic en continuar, aceptas nuestros\nTérminos de Servicio y nuestra Política de\nPrivacidad',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 12, // text-xs: ~12px [cite: 385]
                      color: textGray600.withOpacity(0.7),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Widget para el Logo (Hero)
  Widget _buildLogoSection() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image.asset('assets/the.png', height: 40, fit: BoxFit.contain),
        const SizedBox(width: 5),
        Image.asset('assets/logo_hero.png', height: 80, fit: BoxFit.contain),
      ],
    );
  }

  // Widget reutilizable para botones sociales
  Widget _buildSocialButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    required bool isApple,
  }) {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton.icon(
        onPressed: onTap,
        icon: Icon(
          icon,
          color: isApple ? Colors.black : Colors.blue.shade700,
          size: 28,
        ),
        label: Text(
          label,
          style: const TextStyle(
            color: textGray900, // text-gray-900 [cite: 318, 462]
            fontSize: 16, // Botón: 16px [cite: 374]
            fontWeight: FontWeight.w500, // Medium (500) [cite: 375, 399]
          ),
        ),
        style: OutlinedButton.styleFrom(
          // Manteniendo el estilo visual suave
          backgroundColor: Colors.blue.shade50.withOpacity(0.5),
          side: BorderSide.none,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(
              12,
            ), // rounded-xl (12px) [cite: 447]
          ),
        ),
      ),
    );
  }
}
