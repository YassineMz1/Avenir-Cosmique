import 'dart:async';
import 'package:avenir_cosmique_front/models/expert_model/expert.dart';
import 'package:avenir_cosmique_front/screens/articles/Amour_screen.dart';
import 'package:avenir_cosmique_front/screens/articles/Astrologie_screen.dart';
import 'package:avenir_cosmique_front/screens/articles/Horoscope_screen.dart';
import 'package:avenir_cosmique_front/screens/contact/contact_screen.dart';
import 'package:avenir_cosmique_front/screens/chat/salon_chat_screen.dart';
import 'package:avenir_cosmique_front/screens/expert/experts_screen.dart';
import 'package:avenir_cosmique_front/screens/expert/expert_profilescreen.dart';
import 'package:avenir_cosmique_front/screens/faq/faq_home_screen.dart';
import 'package:avenir_cosmique_front/screens/produit/mes_achats_screen.dart';
import 'package:avenir_cosmique_front/screens/produit/produit_by_type_screen.dart';
import 'package:avenir_cosmique_front/screens/produit/produit_home_screen.dart';
import 'package:avenir_cosmique_front/screens/shop/shop_screen.dart';
import 'package:avenir_cosmique_front/services/expert_service.dart';
import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import 'user/login_screen.dart';
import 'user/profile_screen.dart';

class HomeScreen extends StatefulWidget {
  final Function(Widget?)? showPageCallback;

  const HomeScreen({
    super.key,
    this.showPageCallback,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Map<String, dynamic>? userData;
  Widget? _currentPage;
  bool _showProductsSubMenu = false;
  bool _showArticlesSubMenu = false;
  bool _isMenuOpen = false;
  OverlayEntry? _overlayEntry;

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    try {
      final data = await AuthService.getUserData();
      if (!mounted) return;
      setState(() {
        userData = data;
      });

      // Update bottom navigation bar label and icons
      setState(() {
        // Force rebuild the bottom navigation bar
      });
    } catch (_) {}
  }

  // Update the _setPage method to refresh user data when needed
  void _setPage(Widget? page) {
    setState(() {
      _currentPage = page;
    });

    // If returning to home or coming from a login, refresh user data
    if (page == null || page is LoginScreen) {
      _loadUserData();
    }
    // If coming from login, also refresh user data
    if (page is ProfileScreen) {
      _loadUserData();
    }
  }

  Future<void> _showLogoutConfirmation(BuildContext context) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (BuildContext context) => AlertDialog(
        backgroundColor: Colors.white,
        title: const Text(
          'Déconnexion',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        content: const Text(
          'Êtes-vous sûr de vouloir vous déconnecter ?',
          style: TextStyle(
            color: Colors.black87,
            fontSize: 16,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text(
              'Annuler',
              style: TextStyle(
                color: Colors.grey,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text(
              'Déconnexion',
              style: TextStyle(
                color: Colors.red,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        elevation: 4,
      ),
    );

    if (result == true && mounted) {
      await AuthService.logout();
      _setPage(null);
      await _loadUserData();
    }
  }

  @override
  void dispose() {
    _removeOverlay();
    super.dispose();
  }

  void _toggleMenu() {
    if (_isMenuOpen) {
      _removeOverlay();
    } else {
      _showOverlay();
    }
  }

  void _removeOverlay() {
    _overlayEntry?.remove();
    _overlayEntry = null;
    setState(() {
      _isMenuOpen = false;
    });
  }

  void _showOverlay() {
    _overlayEntry = OverlayEntry(
      builder: (context) => GestureDetector(
        onTap: _removeOverlay, // Close menu when tapping outside
        child: Container(
          color: Colors.transparent,
          child: Stack(
            children: [
              Positioned(
                top: kToolbarHeight + MediaQuery.of(context).padding.top,
                right: 16,
                child: GestureDetector(
                  onTap: () {}, // Prevent closing when tapping on menu
                  child: Material(
                    color: Colors.white,
                    elevation: 8,
                    borderRadius: BorderRadius.circular(8),
                    child: Container(
                      width: 250,
                      constraints: BoxConstraints(maxHeight: 500),
                      child: SingleChildScrollView(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            _buildMenuItem(
                                'Accueil', false, () => _navigate('accueil')),
                            Divider(height: 1),
                            _buildMenuItem('Mes Produits', false,
                                () => _navigate('mes-produits')),
                            Divider(height: 1),
                            _buildToggleMenuItem(
                                'Articles', _showArticlesSubMenu, () {
                              setState(() {
                                _showArticlesSubMenu = !_showArticlesSubMenu;
                                _updateOverlay();
                              });
                            }),
                            if (_showArticlesSubMenu) ...[
                              _buildSubMenuItem('Astrologies',
                                  () => _navigate('Astrologies')),
                              _buildSubMenuItem('Amour',
                                  () => _navigate('Amour')),
                              _buildSubMenuItem('Horoscope',
                                  () => _navigate('Horoscope')),
                            ],
                            Divider(height: 1),
                            _buildMenuItem('Nos experts', false,
                                () => _navigate('nos-experts')),
                            Divider(height: 1),
                            _buildToggleMenuItem(
                                'Nos produits', _showProductsSubMenu, () {
                              setState(() {
                                _showProductsSubMenu = !_showProductsSubMenu;
                                // Update the overlay without closing it
                                _updateOverlay();
                              });
                            }),
                            if (_showProductsSubMenu) ...[
                              _buildSubMenuItem('Thème Astral',
                                  () => _navigate('theme-astral')),
                              _buildSubMenuItem('Futur Proche',
                                  () => _navigate('futur-proche')),
                              Divider(height: 1),
                              _buildSubMenuItem('Thème Amour',
                                  () => _navigate('theme-amour')),
                              _buildSubMenuItem('Compatibilité Amoureuse',
                                  () => _navigate('compatibilite')),
                              Divider(height: 1),
                              _buildSubMenuItem('Question - Réponse',
                                  () => _navigate('question-reponse')),
                              Divider(height: 1),
                              _buildSubMenuItem(
                                  'Astro-News', () => _navigate('astro-news')),
                              Divider(height: 1),
                              _buildSubMenuItem('Mon Salon de Tchat',
                                  () => _navigate('salon-tchat')),
                            ],
                            Divider(height: 1),
                            _buildMenuItem(
                                'FAQ', false, () => _navigate('faq')),
                            Divider(height: 1),
                            _buildMenuItem('Contactez-nous', false,
                                () => _navigate('contactez-nous')),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );

    Overlay.of(context).insert(_overlayEntry!);
    setState(() {
      _isMenuOpen = true;
    });
  }

  void _updateOverlay() {
    if (_overlayEntry != null) {
      _overlayEntry!.markNeedsBuild();
    }
  }

  Widget _buildMenuItem(String title, bool isHighlighted, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Text(
          title,
          style: TextStyle(
            color: isHighlighted ? Colors.blue : Colors.black87,
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  Widget _buildToggleMenuItem(
      String title, bool isExpanded, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            Text(
              title,
              style: TextStyle(
                color: isExpanded ? Colors.blue : Colors.black87,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
            Spacer(),
            Icon(
              isExpanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
              color: isExpanded ? Colors.blue : Colors.black54,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSubMenuItem(String title, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.only(left: 32, right: 16, top: 8, bottom: 8),
        child: Text(
          title,
          style: TextStyle(
            color: Colors.black87,
            fontSize: 14,
            fontWeight: FontWeight.w400,
          ),
        ),
      ),
    );
  }

  void _navigate(String value) async {
    _removeOverlay(); // Close the menu first

    switch (value) {
      case 'accueil':
        _setPage(null);
        break;
      case 'mes-produits':
        final isLoggedIn = await AuthService.checkAuthentication();
        if (isLoggedIn) {
          _setPage(MesAchatsScreen(showPageCallback: _setPage, achats: []));
        } else {
          _setPage(LoginScreen(showPageCallback: _setPage));
        }
        break;
      case 'Astrologies':
        _setPage(
          AstrologieScreen(
            key: ValueKey('product_type_ASTROLOGIES'),
            showPageCallback: _setPage,
          ),
        );
        break;
      case 'Amour':
        _setPage(
          AmourScreen(
            key: ValueKey('product_type_AMOUR'),
            showPageCallback: _setPage,
          ),
        );
        break;
      case 'Horoscope':
        _setPage(
          HoroscopePage(
            key: ValueKey('product_type_HOROSCOPE'),
            showPageCallback: _setPage,
          ),
        );
        break;
      case 'nos-experts':
        _setPage(ExpertHomeScreen(showPageCallback: _setPage));
        break;
      case 'theme-astral':
        _setPage(
          ProduitTypeScreen(
            key: ValueKey('product_type_THÈME ASTRAL'),
            showPageCallback: _setPage,
            initialSelectedType: 'THÈME ASTRAL',
          ),
        );
        break;
      case 'futur-proche':
        _setPage(
          ProduitTypeScreen(
            key: ValueKey('product_type_FUTUR PROCHE'),
            showPageCallback: _setPage,
            initialSelectedType: 'FUTUR PROCHE',
          ),
        );
        break;
      case 'theme-amour':
        _setPage(
          ProduitTypeScreen(
            key: ValueKey('product_type_THÈME AMOUR'),
            showPageCallback: _setPage,
            initialSelectedType: 'THÈME AMOUR',
          ),
        );
        break;
      case 'compatibilite':
        _setPage(
          ProduitTypeScreen(
            key: ValueKey('product_type_COMPATIBILITÉ'),
            showPageCallback: _setPage,
            initialSelectedType: 'COMPATIBILITÉ',
          ),
        );
        break;
      case 'question-reponse':
        _setPage(
          ProduitTypeScreen(
            key: ValueKey('product_type_QUESTION'),
            showPageCallback: _setPage,
            initialSelectedType: 'QUESTION',
          ),
        );
        break;
      case 'astro-news':
        _setPage(
          ProduitTypeScreen(
            key: ValueKey('product_type_H-SEMAINE'),
            showPageCallback: _setPage,
            initialSelectedType: 'H-SEMAINE',
          ),
        );
        break;
      case 'salon-tchat':
        _setPage(
          SalonChatScreen(
            showPageCallback: _setPage,
          ),
        );
        break;
      case 'faq':
        _setPage(FAQScreen(showPageCallback: _setPage));
        break;
      case 'contactez-nous':
        _setPage(ContactScreen(showPageCallback: _setPage));
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 2,
        automaticallyImplyLeading: false,
        title: GestureDetector(
          onTap: () => _setPage(null),
          child: Row(
            children: [
              Image.asset(
                'assets/images/logo/logo-gold.png',
                height: 40,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) => Container(
                  height: 40,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.star, color: Colors.amber, size: 24),
                      SizedBox(width: 8),
                      Text(
                        'AVENIR',
                        style: TextStyle(
                          color: Colors.black87,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(width: 4),
                      Text(
                        'COSMIQUE',
                        style: TextStyle(
                          color: Colors.grey[600],
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        actions: [
          GestureDetector(
            onTap: _toggleMenu,
            child: Container(
              padding: const EdgeInsets.all(12),
              margin: const EdgeInsets.only(
                  right: 8), // Add gap before account button
              child: Icon(
                Icons.menu,
                color: Colors.black87,
                size: 28,
              ),
            ),
          ),
          userData == null
              ? Padding(
                  padding: const EdgeInsets.only(right: 16),
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      elevation: 2,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                        side: BorderSide(color: Colors.black, width: 2),
                      ),
                      padding:
                          EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    ),
                    icon: Icon(Icons.login, color: Colors.black),
                    label: Text(''),
                    onPressed: () {
                      _setPage(LoginScreen(showPageCallback: _setPage));
                    },
                  ),
                )
              : Padding(
                  padding: const EdgeInsets.only(right: 16),
                  child: PopupMenuButton<String>(
                    offset: Offset(0, 40),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8)),
                    color: Colors.white,
                    elevation: 4,
                    icon: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.black, width: 2),
                        boxShadow: [
                          BoxShadow(color: Colors.black26, blurRadius: 4)
                        ],
                      ),
                      padding:
                          EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.person, color: Colors.black),
                        ],
                      ),
                    ),
                    itemBuilder: (context) => [
                      PopupMenuItem<String>(
                        value: 'profil',
                        child: Row(
                          children: [
                            Icon(Icons.account_circle, color: Colors.black),
                            SizedBox(width: 8),
                            Text('Profil',
                                style: TextStyle(color: Colors.black)),
                          ],
                        ),
                      ),
                      PopupMenuItem<String>(
                        value: 'Déconnexion',
                        child: Row(
                          children: [
                            Icon(Icons.logout, color: Colors.black),
                            SizedBox(width: 8),
                            Text('Déconnexion',
                                style: TextStyle(color: Colors.black)),
                          ],
                        ),
                      ),
                    ],
                    onSelected: (value) {
                      if (value == 'profil') {
                        _setPage(ProfileScreen());
                      } else if (value == 'Déconnexion') {
                        _showLogoutConfirmation(context);
                      }
                    },
                  ),
                ),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(color: Colors.white),
        child: _currentPage ?? const HomeContent(),
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(Icons.home_outlined, Icons.home, 'Accueil', () {
                _setPage(null);
              }, _currentPage == null),

              _buildNavItem(Icons.people_outline, Icons.people, 'Experts', () {
                _setPage(ExpertHomeScreen(showPageCallback: _setPage));
              }, _currentPage is ExpertHomeScreen),

              _buildNavItem(
                  Icons.shopping_cart_outlined, Icons.shopping_cart, 'Boutique',
                  () {
                _setPage(ShopScreen(showPageCallback: _setPage));
              }, _currentPage is ShopScreen),

              _buildNavItem(
                  Icons.question_answer_outlined, Icons.question_answer, 'FAQ',
                  () {
                _setPage(FAQScreen(showPageCallback: _setPage));
              }, _currentPage is FAQScreen),

              // Authentication-aware connection button
              FutureBuilder<bool>(
                key: ValueKey(userData != null),
                future: AuthService.checkAuthentication(),
                builder: (context, snapshot) {
                  final bool isLoggedIn = snapshot.data ?? false;
                  return _buildNavItem(
                    isLoggedIn ? Icons.person_outline : Icons.login_outlined,
                    isLoggedIn ? Icons.person : Icons.login,
                    isLoggedIn ? 'Profil' : 'Connexion',
                    () {
                      if (isLoggedIn) {
                        _setPage(ProfileScreen(showPageCallback: _setPage));
                      } else {
                        _setPage(LoginScreen(showPageCallback: _setPage));
                      }
                    },
                    _currentPage is LoginScreen ||
                        _currentPage is ProfileScreen,
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(IconData icon, IconData activeIcon, String label,
      VoidCallback onTap, bool isSelected) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isSelected ? activeIcon : icon,
            color: isSelected ? Colors.black : Colors.grey,
            size: 24,
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              color: isSelected ? Colors.black : Colors.grey,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

class HomeContent extends StatefulWidget {
  const HomeContent({super.key});

  @override
  State<HomeContent> createState() => _HomeContentState();
}

class _HomeContentState extends State<HomeContent>
    with AutomaticKeepAliveClientMixin {
  final List<Map<String, String>> _images = [
    {
      'image': 'assets/images/bg/theme-astral.jpg',
      'title': '25€',
      'subtitle': 'Plus de 300 Thème Astral vendu',
      'buttonText': 'Commander le votre '
    },
    {
      'image': 'assets/images/category/w-chat.png',
      'title': 'TCHAT PRIVÉ',
      'subtitle':
          'Une discussion sincère et éclairante avec des réponses claires, sans détour.',
      'buttonText': 'Tchatter Maintenant'
    },
    {
      'image': 'assets/images/category/astro-news.png',
      'title': 'Astro-News',
      'subtitle': 'Ton horoscope de la semaine',
      'buttonText': 'Commander maintenant'
    },
    {
      'image': 'assets/images/bg/tarot-table-bg.jpg',
      'title': 'à partir de 6€',
      'subtitle':
          'Une réponse claire et pertinente Une lecture de tarot incluse',
      'buttonText': 'Poser votre question',
    },
  ];

  final PageController _pageController = PageController();
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  bool get wantKeepAlive => true; // Add this getter

  @override
  Widget build(BuildContext context) {
    super.build(
        context); // Add this line when using AutomaticKeepAliveClientMixin

    final screenSize = MediaQuery.of(context).size;
    final isSmallScreen = screenSize.width < 400;
    final isLargeScreen = screenSize.width > 600;

    return RefreshIndicator(
      onRefresh: () async {
        // Add refresh logic if needed
      },
      color: Colors.white,
      backgroundColor: const Color(0xFF1a1a1a),
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.all(isSmallScreen ? 15 : 20),
        child: Column(
          children: [
            _buildHeroSection(isSmallScreen, isLargeScreen),
            SizedBox(height: isSmallScreen ? 15 : 15),
            _buildClickableCards(isSmallScreen),
            _buildExpertsGrid(isSmallScreen),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildHeroSection(bool isSmallScreen, bool isLargeScreen) {
    return SizedBox(
      height: isSmallScreen ? 400 : 450,
      child: Stack(
        children: [
          RepaintBoundary(
            child: PageView.builder(
              key: const PageStorageKey('hero_carousel'),
              controller: _pageController,
              onPageChanged: (index) {
                setState(() {
                  _currentIndex = index % _images.length;
                });
              },
              itemCount: null, // This enables infinite scrolling
              itemBuilder: (context, index) {
                final imageIndex = index % _images.length;
                return Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.12),
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(30),
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        Image.asset(
                          _images[imageIndex]['image']!,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) =>
                              Container(
                            color: Colors.grey[300],
                            child: const Icon(Icons.error,
                                color: Colors.black54, size: 50),
                          ),
                        ),
                        Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.transparent,
                                Colors.black.withOpacity(0.65),
                              ],
                            ),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.all(isSmallScreen ? 0 : 0),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text(
                                _images[imageIndex]['title']!,
                                style: TextStyle(
                                  fontSize: isSmallScreen ? 24 : 32,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                              SizedBox(height: isSmallScreen ? 8 : 12),
                              Text(
                                _images[imageIndex]['subtitle']!,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: isSmallScreen ? 14 : 16,
                                  color: Colors.white,
                                  height: 1.5,
                                ),
                              ),
                              SizedBox(height: isSmallScreen ? 16 : 20),
                              ElevatedButton(
                                onPressed: () {
                                  final homeState =
                                      context.findAncestorStateOfType<
                                          _HomeScreenState>();
                                  if (homeState != null) {
                                    // Navigate based on the current slide
                                    switch (imageIndex) {
                                      case 0: // Theme Astral slide
                                        homeState._setPage(
                                          ProduitTypeScreen(
                                            showPageCallback:
                                                homeState._setPage,
                                            initialSelectedType: 'THÈME ASTRAL',
                                          ),
                                        );
                                        break;
                                      case 1: // TCHAT PRIVÉ slide
                                        // Navigate to salon chat screen
                                        homeState._setPage(
                                          SalonChatScreen(
                                            showPageCallback:
                                                homeState._setPage,
                                          ),
                                        );
                                        break;
                                      case 2: // Astro-News slide
                                        homeState._setPage(
                                          ProduitTypeScreen(
                                            showPageCallback:
                                                homeState._setPage,
                                            initialSelectedType: 'H-SEMAINE',
                                          ),
                                        );
                                        break;
                                      case 3: // Question slide
                                        homeState._setPage(
                                          ProduitTypeScreen(
                                            showPageCallback:
                                                homeState._setPage,
                                            initialSelectedType: 'QUESTION',
                                          ),
                                        );
                                        break;
                                      default:
                                        // Default to products page
                                        homeState._setPage(
                                          ProduitHomeScreen(
                                            showPageCallback:
                                                homeState._setPage,
                                          ),
                                        );
                                    }
                                  }
                                },
                                style: ElevatedButton.styleFrom(
                                  foregroundColor: Colors.white,
                                  backgroundColor: Colors.black,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                                child: Text(
                                  _images[imageIndex]['buttonText']!,
                                  style: TextStyle(
                                    fontSize: isSmallScreen ? 14 : 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          // Left arrow
          Positioned(
            left: 16, // Changed from 6 to 16
            top: (isSmallScreen ? 400 : 450) * 0.5 - 20,
            child: IconButton(
              onPressed: () {
                if (_pageController.page?.round() == 0) {
                  // If at first image, jump to last image
                  _pageController.animateToPage(
                    _images.length - 1,
                    duration: const Duration(milliseconds: 500),
                    curve: Curves.easeInOut,
                  );
                } else {
                  _pageController.previousPage(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                  );
                }
              },
              icon:
                  const Icon(Icons.chevron_left, color: Colors.white, size: 32),
            ),
          ),
          // Right arrow
          Positioned(
            right: 16, // Changed from 6 to 16
            top: (isSmallScreen ? 400 : 450) * 0.5 - 20,
            child: IconButton(
              onPressed: () {
                final page = _pageController.page?.round() ?? 0;
                if (page == _images.length - 1) {
                  _pageController.animateToPage(
                    0,
                    duration: const Duration(milliseconds: 500),
                    curve: Curves.easeInOut,
                  );
                } else {
                  _pageController.nextPage(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                  );
                }
              },
              icon: const Icon(Icons.chevron_right,
                  color: Colors.white, size: 32),
            ),
          ),
          Positioned(
            bottom: 16,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                _images.length,
                (index) => AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: _currentIndex == index ? 24 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: _currentIndex == index
                        ? Colors.white
                        : Colors.white.withOpacity(0.5),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildClickableCards(bool isSmallScreen) {
    final cards = [
      {
        'title': 'Nos produits',
        'subtitle':
            'Une sélection inspirante de services ésotériques pour éclairer ton chemin',
        'image': 'assets/images/bg/5.png',
        'onTap': () {
          final homeState = context.findAncestorStateOfType<_HomeScreenState>();
          homeState?._setPage(
            ProduitHomeScreen(
              showPageCallback: homeState._setPage,
            ),
          );
        },
      },
      {
        'title': 'Tchat Privé',
        'subtitle': 'Des réponses éclairantes sans détour',
        'image': 'assets/images/category/w-chat.png',
        'onTap': () {
          final homeState = context.findAncestorStateOfType<_HomeScreenState>();
          homeState?._setPage(
            SalonChatScreen(
              showPageCallback: homeState._setPage,
            ),
          );
        },
      },
      {
        'title': 'Future Proche',
        'subtitle': 'Ce que les mouvements des planètes vous réserve',
        'image': 'assets/images/bg/2.jpg',
        'onTap': () {
          final homeState = context.findAncestorStateOfType<_HomeScreenState>();
          homeState?._setPage(
            ProduitTypeScreen(
              showPageCallback: homeState._setPage,
              initialSelectedType: 'FUTUR PROCHE',
            ),
          );
        },
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: cards.map((card) {
              return Column(
                children: [
                  GestureDetector(
                    onTap: card['onTap'] as VoidCallback,
                    child: _buildCard(
                      title: card['title'] as String,
                      subtitle: card['subtitle'] as String,
                      imageUrl: card['image'] as String,
                      isSmallScreen: isSmallScreen,
                    ),
                  ),
                ],
              );
            }).toList()),
      ],
    );
  }

  Widget _buildCard({
    required String title,
    required String subtitle,
    required String imageUrl,
    required bool isSmallScreen,
  }) {
    return Container(
      width: double.infinity,
      height: isSmallScreen ? 150 : 200,
      margin: EdgeInsets.only(bottom: isSmallScreen ? 12 : 16),
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(30),
            child: Image.asset(
              imageUrl,
              width: double.infinity,
              height: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                color: Colors.grey[700],
                child: const Center(
                  child:
                      Icon(Icons.broken_image, color: Colors.white70, size: 40),
                ),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(isSmallScreen ? 16 : 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: isSmallScreen ? 18 : 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: isSmallScreen ? 12 : 14,
                    color: Colors.white,
                    height: 1.4,
                    shadows: [
                      Shadow(
                        color: Colors.black.withOpacity(0.6),
                        blurRadius: 2,
                        offset: const Offset(0, 1),
                      ),
                    ],
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildExpertsGrid(bool isSmallScreen) {
    return FutureBuilder<List<Expert>>(
      future: ExpertService.getExperts(),
      builder: (context, AsyncSnapshot<List<Expert>> snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        if (snapshot.hasError) {
          return Text('Erreur : ${snapshot.error}',
              style: const TextStyle(color: Colors.red));
        }

        final experts = snapshot.data ?? [];
        final displayedExperts = experts.take(4).toList();
        if (displayedExperts.isEmpty) {
          return const Text("Aucun expert disponible.",
              style: TextStyle(color: Colors.grey));
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 40),
            Text(
              'Nos experts',
              style: TextStyle(
                fontSize: isSmallScreen ? 20 : 24,
                fontWeight: FontWeight.bold,
                color: Colors.purple,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Choisissez votre voyant préféré',
              style: TextStyle(
                fontSize: isSmallScreen ? 16 : 18,
                color: Colors.black87,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 20),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 1,
                crossAxisSpacing: 30,
                mainAxisSpacing: 30,
                childAspectRatio: 0.85,
              ),
              itemBuilder: (context, index) {
                final expert = displayedExperts[index];
                return _buildExpertCard(expert, isSmallScreen);
              },
              itemCount: displayedExperts.length,
            ),
            const SizedBox(height: 16),
            Center(
              child: TextButton(
                onPressed: () {
                  final homeState =
                      context.findAncestorStateOfType<_HomeScreenState>();
                  homeState?._setPage(ExpertHomeScreen(
                    showPageCallback: homeState._setPage,
                  ));
                },
                child: const Text(
                  'Voir toute la liste...',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.purple,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildExpertCard(Expert expert, bool isSmallScreen) {
    return GestureDetector(
      child: Container(
        height: isSmallScreen ? 400 : 450,
        padding: EdgeInsets.all(isSmallScreen ? 12 : 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade300),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            ClipOval(
              child: Image.asset(
                expert.photo ?? '',
                width: 200,
                height: 200,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) =>
                    const CircleAvatar(child: Icon(Icons.person, size: 40)),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              expert.nom,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 6),
            Text(
              '${expert.mastery}',
              style: const TextStyle(
                fontSize: 12,
                color: Color.fromARGB(255, 54, 53, 53),
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 40),
            SizedBox(
              height: 50,
              width: 180,
              child: ElevatedButton(
                onPressed: () {
                  final homeState =
                      context.findAncestorStateOfType<_HomeScreenState>();
                  if (homeState != null) {
                    homeState._setPage(
                      ExpertProfileScreen(
                        expert: expert,
                        showPageCallback: homeState._setPage,
                      ),
                    );
                  }
                },
                style: ElevatedButton.styleFrom(
                  foregroundColor: Colors.white,
                  backgroundColor: Colors.black,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                  textStyle: const TextStyle(fontSize: 20),
                ),
                child: const Text('Choisir'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

String formatTypeForDisplay(String type) {
  switch (type.toUpperCase()) {
    case 'THÈME ASTRAL':
      return 'Thème Astral';
    case 'THÈME AMOUR':
      return 'Thème Amour';
    case 'COMPATIBILITÉ':
      return 'Compatibilité Amoureuse';
    case 'QUESTION':
      return 'Poser une Question';
    case 'FUTUR PROCHE':
      return 'Futur Proche';
    case 'H-SEMAINE':
      return 'Horoscope Hebdomadaire';
    case 'TCHAT':
      return 'Tchat avec un Expert';
    default:
      return type;
  }
}
