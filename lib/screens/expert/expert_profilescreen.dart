import 'package:avenir_cosmique_front/models/expert_model/expert.dart';
import 'package:avenir_cosmique_front/models/produit_model/produit.dart';
import 'package:avenir_cosmique_front/screens/produit/personalisation_produit.dart';
import 'package:avenir_cosmique_front/screens/user/login_screen.dart';
import 'package:avenir_cosmique_front/services/auth_service.dart';
import 'package:avenir_cosmique_front/services/produit_service.dart';
import 'package:avenir_cosmique_front/widgets/product_card.dart';
import 'package:flutter/material.dart';

class ExpertProfileScreen extends StatefulWidget {
  final Expert expert;
  final Function(Widget?)? showPageCallback;

  const ExpertProfileScreen({
    super.key,
    required this.expert,
    this.showPageCallback,
  });

  @override
  State<ExpertProfileScreen> createState() => _ExpertProfileScreenState();
}

class _ExpertProfileScreenState extends State<ExpertProfileScreen> {
  Map<String, dynamic>? userData;
  Map<String, List<Produit>> _groupedProducts = {};
  bool _isLoadingProducts = true;

  @override
  void initState() {
    super.initState();
    _loadUserData();
    _loadExpertProducts();
  }

  Future<void> _loadUserData() async {
    try {
      final data = await AuthService.getUserData();
      if (!mounted) return;
      setState(() {
        userData = data;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        userData = null;
      });
    }
  }

  Future<void> _loadExpertProducts() async {
    try {
      final products = await ProduitService.getAllProduits();
      if (!mounted) return;

      // Filter products for this expert and group by category
      final expertProducts =
          products.where((p) => p.voyant.contains(widget.expert.nom)).toList();

      final grouped = <String, List<Produit>>{};
      for (var product in expertProducts) {
        for (var category in product.category) {
          if (!grouped.containsKey(category)) {
            grouped[category] = [];
          }
          grouped[category]!.add(product);
        }
      }

      setState(() {
        _groupedProducts = grouped;
        _isLoadingProducts = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _groupedProducts = {};
        _isLoadingProducts = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final isSmallScreen = MediaQuery.of(context).size.width < 400;
    final expert = widget.expert;

    return Scaffold(
      body: Container(
        color: Colors.white,
        child: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.all(isSmallScreen ? 16 : 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: ClipOval(
                          child: Image.asset(
                            expert.photo ?? 'assets/images/default_avatar.png',
                            width: 200,
                            height: 200,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) =>
                                const Icon(Icons.person, size: 80),
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),

                      // Name
                      Center(
                        child: Text(
                          expert.nom,
                          style: TextStyle(
                            fontSize: isSmallScreen ? 22 : 26,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                      ),
                      const SizedBox(height: 32),

                      // BIO Section
                      Text(
                        'BIO',
                        style: TextStyle(
                          fontSize: isSmallScreen ? 18 : 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        expert.bio ?? 'Aucune bio disponible.',
                        style: TextStyle(
                          fontSize: isSmallScreen ? 10 : 12,
                          color: Colors.black54,
                          height: 1.6,
                        ),
                        textAlign: TextAlign.justify,
                      ),
                      const SizedBox(height: 24),

                      // DESCRIPTION Section
                      Text(
                        'DESCRIPTION',
                        style: TextStyle(
                          fontSize: isSmallScreen ? 18 : 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        expert.description ?? 'Aucune description disponible.',
                        style: TextStyle(
                          fontSize: isSmallScreen ? 10 : 12,
                          color: Colors.black54,
                          height: 1.6,
                        ),
                        textAlign: TextAlign.justify,
                      ),
                      const SizedBox(height: 24),

                      const SizedBox(height: 16),
                      _buildProductsSection(),
                      const SizedBox(height: 32),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Update the _buildProductsSection method
  Widget _buildProductsSection() {
    if (_isLoadingProducts) {
      return const Center(child: CircularProgressIndicator());
    }

    // Flatten all products into a single list
    final allProducts =
        _groupedProducts.values.expand((products) => products).toList();

    if (allProducts.isEmpty) {
      return const Text(
        'Aucun service disponible.',
        style: TextStyle(color: Colors.black54),
      );
    }

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 1,
        childAspectRatio: 0.77,
        crossAxisSpacing: 30,
        mainAxisSpacing: 30,
      ),
      itemCount: allProducts.length,
      itemBuilder: (context, index) {
        final product = allProducts[index];

        return ProductCard(
          product: product,
          expert: widget.expert,
          onTapBuy: () async {
            // Check if user is authenticated
            final isAuthenticated = await AuthService.checkAuthentication();

            if (!isAuthenticated) {
              // Navigate to login page with callback to personalization page
              if (widget.showPageCallback != null) {
                widget.showPageCallback!(
                  LoginScreen(
                    isFromProductPage: true,
                    redirectAfterLogin: () {
                      // After login, navigate to personalization page
                      widget.showPageCallback!(
                        ProductPersonalizationScreen(
                          product: product,
                          showPageCallback: widget.showPageCallback,
                        ),
                      );
                    },
                    showPageCallback: widget.showPageCallback,
                  ),
                );
              }
            } else {
              // Already logged in, go directly to personalization page
              if (widget.showPageCallback != null) {
                widget.showPageCallback!(
                  ProductPersonalizationScreen(
                    product: product,
                    showPageCallback: widget.showPageCallback,
                  ),
                );
              }
            }
          },
          onTapChat: product.type?.toUpperCase() == 'TCHAT'
              ? () {
                  // Handle chat functionality
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Démarrage du chat...')),
                  );
                }
              : null,
        );
      },
    );
  }
}
