// Archivo: hero_home_screen.dart (o donde lo tengas guardado)

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/app_colors.dart';

// --- CONSTANTES DE DISEÑO ---
const double paddingNormal = 16.0;
const double paddingLarge = 24.0;
const double radiusXL = 12.0;

// -----------------------------------------------------------------------------
// 1. WIDGET DE BOTÓN ANIMADO (AnimatedHeroCard) - Sin Cambios
// -----------------------------------------------------------------------------
// (Mantengo esta sección completa para que tengas el código entero)
class AnimatedHeroCard extends StatefulWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final VoidCallback onTap;

  const AnimatedHeroCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.onTap,
  });

  @override
  State<AnimatedHeroCard> createState() => _AnimatedHeroCardState();
}

class _AnimatedHeroCardState extends State<AnimatedHeroCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 150),
      lowerBound: 0.0,
      upperBound: 0.1,
    );
    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 0.95,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onTapDown(_) {
    _controller.forward();
  }

  void _onTapUp(_) {
    _controller.reverse().then((_) {
      widget.onTap();
    });
  }

  void _onTapCancel() {
    _controller.reverse();
  }

  Widget _buildCardContent() {
    return Container(
      padding: const EdgeInsets.all(paddingNormal),
      decoration: BoxDecoration(
        color: backgroundWhite,
        borderRadius: BorderRadius.circular(radiusXL),
        boxShadow: [
          BoxShadow(
            color: textGray900.withOpacity(0.1),
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(widget.icon, color: primaryOrange, size: 32),
          const SizedBox(height: 8),
          Text(
            widget.title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: textGray900,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            widget.subtitle,
            style: const TextStyle(fontSize: 14, color: textGray600),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: _onTapDown,
      onTapUp: _onTapUp,
      onTapCancel: _onTapCancel,
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: _buildCardContent(),
      ),
    );
  }
}

// -----------------------------------------------------------------------------
// 2. CLASE PRINCIPAL (HeroHomeScreen)
// -----------------------------------------------------------------------------

class HeroHomeScreen extends StatefulWidget {
  const HeroHomeScreen({super.key});

  @override
  State<HeroHomeScreen> createState() => _HeroHomeScreenState();
}

class _HeroHomeScreenState extends State<HeroHomeScreen>
    with SingleTickerProviderStateMixin {
  int _selectedIndex = 0;

  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;

  static const double headerHeight = 220.0;
  static const double searchBarTopOffset = 130.0;

  // Lista de categorías (sin cambios)
  final List<Map<String, dynamic>> _categories = [
    {
      'label': 'Electrónicos',
      'icon': Icons.phone_android,
      'iconColor': categoryTextBlue,
      'bgColor': categoryBgBlue,
    },
    {
      'label': 'Hogar',
      'icon': Icons.chair_alt,
      'iconColor': categoryTextGreen,
      'bgColor': categoryBgGreen,
    },
    {
      'label': 'Computación',
      'icon': Icons.laptop_mac,
      'iconColor': categoryTextPurple,
      'bgColor': categoryBgPurple,
    },
    {
      'label': 'Ropa',
      'icon': Icons.checkroom,
      'iconColor': categoryTextPink,
      'bgColor': categoryBgPink,
    },
    {
      'label': 'Deportes',
      'icon': Icons.sports_soccer,
      'iconColor': categoryTextRed,
      'bgColor': categoryBgRed,
    },
    {
      'label': 'Libros y Cómics',
      'icon': Icons.menu_book,
      'iconColor': categoryTextYellow,
      'bgColor': categoryBgYellow,
    },
    {
      'label': 'Herramientas y Bricolaje',
      'icon': Icons.handyman,
      'iconColor': textGray900,
      'bgColor': backgroundWhite,
    },
    {
      'label': 'Accesorios para Mascotas',
      'icon': Icons.pets,
      'iconColor': categoryTextBlue,
      'bgColor': categoryBgBlue.withOpacity(0.5),
    },
    {
      'label': 'Muebles Grandes',
      'icon': Icons.weekend,
      'iconColor': categoryTextGreen,
      'bgColor': categoryBgGreen.withOpacity(0.5),
    },
    {
      'label': 'Instrumentos Musicales',
      'icon': Icons.music_note,
      'iconColor': categoryTextPink,
      'bgColor': categoryBgPink.withOpacity(0.5),
    },
    {
      'label': 'Juguetes',
      'icon': Icons.toys,
      'iconColor': primaryOrange,
      'bgColor': primaryOrange.withOpacity(0.2),
    },
  ];

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 150),
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.1).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOut),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _onItemTapped(int index) {
    if (_selectedIndex != index && index != 2) {
      setState(() {
        _selectedIndex = index;
      });
      _animationController.forward().then((_) {
        _animationController.reverse();
      });
    } else if (index == 2) {
      setState(() {
        _selectedIndex = index;
      });
    } else {
      setState(() {
        _selectedIndex = index;
      });
    }
  }

  // -----------------------------------------------------------------------------
  // 3. WIDGETS REUTILIZABLES
  // -----------------------------------------------------------------------------

  /// 🆕 NUEVO WIDGET PARA EL LOGO CON IMÁGENES
  Widget _buildLogoSection() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Asegúrate de que 'assets/the.png' exista y esté configurado en pubspec.yaml
        Image.asset('assets/the.png', height: 40, fit: BoxFit.contain),
        const SizedBox(width: 5),
        // Asegúrate de que 'assets/logo_hero.png' exista y esté configurado en pubspec.yaml
        Image.asset('assets/logo_hero.png', height: 80, fit: BoxFit.contain),
      ],
    );
  }

  Widget _buildHeaderContent(BuildContext context) {
    final double statusBarHeight = MediaQuery.of(context).padding.top;
    return Container(
      padding: EdgeInsets.only(
        top: statusBarHeight + paddingNormal,
        left: paddingLarge,
        right: paddingLarge,
        bottom: paddingLarge + 20,
      ),
      width: double.infinity,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // 🔄 SUSTITUCIÓN: Llamada al nuevo widget del logo
          _buildLogoSection(),

          // Iconos de Acción (Notificaciones con Badge)
          Stack(
            clipBehavior: Clip.none,
            children: [
              const Icon(
                Icons.notifications_none_outlined,
                color: textGray900,
                size: 28,
              ),
              Positioned(
                right: 0,
                top: -4,
                child: Container(
                  padding: const EdgeInsets.all(3),
                  decoration: BoxDecoration(
                    color: primaryOrange,
                    shape: BoxShape.circle,
                    border: Border.all(color: backgroundWhite, width: 1.5),
                  ),
                  constraints: const BoxConstraints(
                    minWidth: 16,
                    minHeight: 16,
                  ),
                  child: const Text(
                    '1',
                    style: TextStyle(
                      color: backgroundWhite,
                      fontSize: 10,
                      fontWeight: FontWeight.w500,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // --- RESTO DE WIDGETS REUTILIZABLES (SearchBar, CategoryItem, ProductCard, NavBar, FAB) ---

  Widget _buildSearchBar() {
    return Container(
      decoration: BoxDecoration(
        color: backgroundWhite,
        borderRadius: BorderRadius.circular(radiusXL),
        boxShadow: [
          BoxShadow(
            color: textGray900.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: const TextField(
        decoration: InputDecoration(
          hintText: 'Buscar productos...',
          hintStyle: TextStyle(color: textGray600, fontSize: 16),
          prefixIcon: Icon(Icons.search, color: textGray600),
          filled: true,
          fillColor: Colors.transparent,
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(vertical: 18),
        ),
        style: TextStyle(color: textGray900),
      ),
    );
  }

  Widget _buildCategoryItem({
    required String label,
    required IconData icon,
    required Color iconColor,
    required Color bgColor,
  }) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          height: 60,
          width: 60,
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: BorderRadius.circular(radiusXL),
          ),
          child: Icon(icon, color: iconColor, size: 28),
        ),
        const SizedBox(height: 8),
        Expanded(
          child: Text(
            label,
            style: const TextStyle(fontSize: 14, color: textGray700),
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }

  Widget _buildProductCard({
    required String name,
    required String condition,
    required Color colorCondition,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: paddingNormal),
      padding: const EdgeInsets.all(paddingNormal),
      decoration: BoxDecoration(
        color: backgroundWhite,
        borderRadius: BorderRadius.circular(radiusXL),
        border: Border.all(color: borderGray100, width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.05),
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: borderGray100,
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Center(
              child: Icon(
                Icons.image_not_supported_outlined,
                color: textGray600,
                size: 40,
              ),
            ),
          ),
          const SizedBox(width: paddingNormal),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: textGray700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  condition,
                  style: TextStyle(fontSize: 14, color: colorCondition),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: primaryOrange.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(radiusXL),
                      ),
                      child: const Text(
                        'Agregar al carrito',
                        style: TextStyle(
                          color: primaryOrange,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAnimatedBottomNavItem(
    IconData icon,
    String label,
    int index, {
    int? badgeCount,
  }) {
    final bool isActive = _selectedIndex == index;
    Color iconColor = isActive ? primaryOrange : textGray600;

    return Expanded(
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => _onItemTapped(index),
          child: ScaleTransition(
            scale: isActive
                ? _scaleAnimation
                : const AlwaysStoppedAnimation(1.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Icon(icon, color: iconColor, size: 28),
                    if (badgeCount != null && badgeCount > 0)
                      Positioned(
                        right: -5,
                        top: -2,
                        child: Container(
                          padding: const EdgeInsets.all(3),
                          decoration: const BoxDecoration(
                            color: primaryOrange,
                            shape: BoxShape.circle,
                          ),
                          constraints: const BoxConstraints(
                            minWidth: 16,
                            minHeight: 16,
                          ),
                          child: const Text(
                            '2',
                            style: TextStyle(
                              color: backgroundWhite,
                              fontSize: 10,
                              fontWeight: FontWeight.w500,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  label,
                  style: TextStyle(
                    color: iconColor,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBottomNavBar() {
    return Container(
      decoration: BoxDecoration(
        color: backgroundWhite,
        boxShadow: [
          BoxShadow(
            color: textGray900.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: BottomAppBar(
        shape: const CircularNotchedRectangle(),
        notchMargin: 8.0,
        elevation: 0,
        color: backgroundWhite,
        child: SizedBox(
          height: 60,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: <Widget>[
              _buildAnimatedBottomNavItem(Icons.home, 'Inicio', 0),
              _buildAnimatedBottomNavItem(
                Icons.location_on_outlined,
                'Ubicación',
                1,
              ),
              const Spacer(flex: 2),
              _buildAnimatedBottomNavItem(
                Icons.notifications_none_outlined,
                'Avisos',
                3,
                badgeCount: 2,
              ),
              _buildAnimatedBottomNavItem(Icons.person_outline, 'Perfil', 4),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFAB() {
    return Transform.translate(
      offset: const Offset(0, 35.0),
      child: Container(
        width: 60,
        height: 70,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: primaryOrange.withOpacity(0.2),
        ),
        child: FloatingActionButton(
          onPressed: () => _onItemTapped(2),
          backgroundColor: primaryOrange,
          elevation: 4,
          shape: const CircleBorder(),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              const Icon(
                Icons.shopping_cart_outlined,
                color: backgroundWhite,
                size: 30,
              ),
              Positioned(
                right: -6,
                top: -6,
                child: Container(
                  padding: const EdgeInsets.all(3),
                  decoration: const BoxDecoration(
                    color: backgroundWhite,
                    shape: BoxShape.circle,
                  ),
                  constraints: const BoxConstraints(
                    minWidth: 16,
                    minHeight: 16,
                  ),
                  child: const Text(
                    '2',
                    style: TextStyle(
                      color: primaryOrange,
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // -----------------------------------------------------------------------------
  // 4. MÉTODO BUILD PRINCIPAL
  // -----------------------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
      ),
    );

    return Scaffold(
      backgroundColor: backgroundGray50,
      body: CustomScrollView(
        slivers: [
          // 1. Header (con Barra de Búsqueda Flotante)
          SliverToBoxAdapter(
            child: Container(
              height: headerHeight,
              decoration: const BoxDecoration(
                color: primaryYellow,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),
              child: Stack(
                children: [
                  _buildHeaderContent(context),
                  Positioned(
                    top: searchBarTopOffset,
                    left: paddingNormal,
                    right: paddingNormal,
                    child: _buildSearchBar(),
                  ),
                ],
              ),
            ),
          ),

          // 2. Cuerpo Desplazable (SliverList)
          SliverList(
            delegate: SliverChildListDelegate([
              const SizedBox(height: paddingNormal),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: paddingNormal),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    // --- SECCIÓN HÉROE / ENCUENTRA ---
                    Row(
                      children: <Widget>[
                        Expanded(
                          child: AnimatedHeroCard(
                            title: 'Sé un Héroe',
                            subtitle: 'Dóna tus productos',
                            icon: Icons.volunteer_activism_outlined,
                            onTap: () {
                              debugPrint(
                                'Tap en Sé un Héroe: ¡Navegando a donación!',
                              );
                            },
                          ),
                        ),
                        const SizedBox(width: paddingNormal),
                        Expanded(
                          child: AnimatedHeroCard(
                            title: 'Encuentra',
                            subtitle: 'Busca donaciones',
                            icon: Icons.search,
                            onTap: () {
                              debugPrint(
                                'Tap en Encuentra: ¡Navegando a búsqueda!',
                              );
                            },
                          ),
                        ),
                      ],
                    ),

                    // --- SECCIÓN CATEGORÍAS ---
                    const SizedBox(height: paddingLarge),
                    const Text(
                      'Categorías',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                        color: textGray900,
                      ),
                    ),
                    const SizedBox(height: paddingNormal),

                    SizedBox(
                      height: 250,
                      child: GridView.builder(
                        padding: const EdgeInsets.symmetric(horizontal: 4.0),
                        scrollDirection: Axis.horizontal,
                        itemCount: _categories.length,
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              crossAxisSpacing: 30.0,
                              mainAxisSpacing: 20.0,
                              childAspectRatio: 1.2,
                            ),
                        itemBuilder: (context, index) {
                          final category = _categories[index];
                          return _buildCategoryItem(
                            label: category['label'],
                            icon: category['icon'],
                            iconColor: category['iconColor'],
                            bgColor: category['bgColor'],
                          );
                        },
                      ),
                    ),

                    // --- SECCIÓN PRODUCTOS DESTACADOS ---
                    const SizedBox(height: paddingLarge),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Productos destacados',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w500,
                            color: textGray900,
                          ),
                        ),
                        TextButton(
                          onPressed: () {},
                          child: const Text(
                            'Ver todos',
                            style: TextStyle(
                              fontSize: 12,
                              color: primaryOrange,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: paddingNormal),

                    // Lista de Productos (tarjetas estáticas de ejemplo)
                    _buildProductCard(
                      name: 'iPhone 13 Pro',
                      condition: 'Excelente estado',
                      colorCondition: categoryTextGreen,
                    ),
                    _buildProductCard(
                      name: 'MacBook Air M1',
                      condition: 'Como nuevo',
                      colorCondition: categoryTextGreen,
                    ),
                    _buildProductCard(
                      name: 'Samsung Galaxy S22',
                      condition: 'Buen estado',
                      colorCondition: categoryTextYellow,
                    ),

                    const SizedBox(height: 100),
                  ],
                ),
              ),
            ]),
          ),
        ],
      ),

      // 3. Navegación Inferior y FAB
      bottomNavigationBar: _buildBottomNavBar(),
      floatingActionButton: _buildFAB(),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }
}
