import 'package:avenir_cosmique_front/models/expert_model/expert.dart';
import 'package:avenir_cosmique_front/models/produit_model/produit.dart';
import 'package:avenir_cosmique_front/screens/produit/personalisation_produit.dart';
import 'package:avenir_cosmique_front/screens/user/login_screen.dart';
import 'package:avenir_cosmique_front/services/auth_service.dart';
import 'package:avenir_cosmique_front/services/expert_service.dart';
import 'package:avenir_cosmique_front/services/produit_service.dart';
import 'package:avenir_cosmique_front/widgets/product_card.dart';
import 'package:flutter/material.dart';

class ProduitTypeScreen extends StatefulWidget {
  final Function(Widget?)? showPageCallback;
  final String? initialSelectedType;

  const ProduitTypeScreen({
    Key? key,
    this.showPageCallback,
    this.initialSelectedType,
  }) : super(key: key);

  @override
  State<ProduitTypeScreen> createState() => _ProduitTypeScreenState();
}

class _ProduitTypeScreenState extends State<ProduitTypeScreen> {
  bool _isLoading = true;
  List<Produit> _produits = [];
  String? _selectedType;
  List<Expert> expertList = []; // <-- Define expertList here

  @override
  void initState() {
    super.initState();
    _isLoading = true;

    if (widget.initialSelectedType != null) {
      _selectedType = widget.initialSelectedType;
    }

    _loadProducts();
    _loadExperts(); // <-- Add this
  }

  Future<void> _loadProducts() async {
    const maxRetries = 2;
    int retryCount = 0;

    while (retryCount <= maxRetries) {
      try {
        final produits = await ProduitService.getAllProduits();
        if (mounted) {
          setState(() {
            _produits = produits;
            _isLoading = false;
          });
        }
        return; // Success, exit the retry loop
      } catch (e) {
        retryCount++;
        print('Load products attempt $retryCount failed: $e');

        // If we've reached max retries, show error and fallback to mock data
        if (retryCount > maxRetries) {
          if (mounted) {
            setState(() => _isLoading = false);
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Erreur de chargement des produits: $e'),
                duration: const Duration(seconds: 5),
                action: SnackBarAction(
                  label: 'Réessayer',
                  onPressed: () {
                    setState(() => _isLoading = true);
                    _loadProducts(); // Try again
                  },
                ),
              ),
            );
          }
        } else {
          // Wait before retrying
          await Future.delayed(Duration(seconds: 1 * retryCount));
        }
      }
    }
  }

  Future<void> _loadExperts() async {
    try {
      // Replace with your actual expert loading logic
      final experts = await ExpertService.getExperts();
      if (mounted) {
        setState(() {
          expertList = experts;
        });
      }
    } catch (e) {
      // Handle error or set expertList to []
      if (mounted) {
        setState(() {
          expertList = [];
        });
      }
    }
  }

  List<Produit> _getFilteredProduits() {
    if (_selectedType == null) {
      return _produits;
    }
    return _produits
        .where((produit) =>
            produit.type?.toUpperCase() == _selectedType?.toUpperCase())
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F8F8),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _getFilteredProduits().isEmpty
              ? const Center(
                  child: Text(
                    'Aucun produit disponible pour ce type',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.black54,
                    ),
                  ),
                )
              : Padding(
                  padding: EdgeInsets.zero,
                  child: Column(
                    children: [
                      Expanded(
                        child: GridView.builder(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 30, vertical: 30),
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 1,
                            childAspectRatio: 0.77,
                            crossAxisSpacing: 30,
                            mainAxisSpacing: 30,
                          ),
                          itemCount: _getFilteredProduits().length > 4
                              ? 4
                              : _getFilteredProduits().length,
                          itemBuilder: (context, index) {
                            final produit = _getFilteredProduits()[index];
                            return _buildProduitCard(produit);
                          },
                        ),
                      ),
                    ],
                  ),
                ),
    );
  }

  // Helper to find the expert for a product's voyant list
  Expert? getExpertFromVoyant(List<String> voyants) {
    if (voyants.isNotEmpty) {
      for (final expert in expertList) {
        if (voyants.contains(expert.nom)) {
          return expert;
        }
      }
    }
    return null;
  }

  // Helper to parse hex color string to Color
  Color parseExpertColor(String? hexColor, {Color fallback = const Color(0xFFFDF6EC)}) {
    if (hexColor == null) return fallback;
    String hex = hexColor.replaceAll('#', '');
    if (hex.length == 6) hex = 'FF$hex'; // add alpha if missing
    try {
      return Color(int.parse(hex, radix: 16));
    } catch (e) {
      return fallback;
    }
  }

  Widget _buildProduitCard(Produit produit) {
    final hasPromo = produit.promo == 'OUI' && produit.prixPromo != null;
    Color cardColor = const Color(0xFFFDF6EC);

    final expert = getExpertFromVoyant(produit.voyant);
    if (expert != null && expert.backgroundColor != null) {
      cardColor = parseExpertColor(expert.backgroundColor);
    }
    return ProductCard(
      product: produit,
      backgroundColor: cardColor,
      forcePromo: hasPromo,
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
                  widget.showPageCallback!(
                    ProductPersonalizationScreen(
                      product: produit,
                      showPageCallback: widget.showPageCallback,
                    ),
                  );
                },
                showPageCallback: widget.showPageCallback,
              ),
            );
          }
        } else {
          if (widget.showPageCallback != null) {
            widget.showPageCallback!(
              ProductPersonalizationScreen(
                product: produit,
                showPageCallback: widget.showPageCallback,
              ),
            );
          }
        }
      },
      onTapChat: produit.type?.toUpperCase() == 'TCHAT'
          ? () {
              // Handle chat functionality
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Démarrage du chat...')),
              );
            }
          : null,
    );
  }

}
