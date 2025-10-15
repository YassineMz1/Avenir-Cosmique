import 'package:avenir_cosmique_front/models/expert_model/expert.dart';
import 'package:avenir_cosmique_front/models/produit_model/produit.dart';
import 'package:flutter/material.dart';

class ProductCard extends StatelessWidget {
  final Produit product;
  final Expert? expert;
  final Color? backgroundColor;
  final Function()? onTapBuy;
  final Function()? onTapChat;
  final bool? forcePromo;

  const ProductCard({
    Key? key,
    required this.product,
    this.expert,
    this.backgroundColor,
    this.onTapBuy,
    this.onTapChat,
    this.forcePromo,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final cardColor = backgroundColor ??
        (expert?.backgroundColor != null
            ? Color(int.parse(expert!.backgroundColor!.replaceAll('#', '0xFF')))
            : const Color(0xFFFDF6EC));

    // Check if product should show promo
    final shouldShowPromo = forcePromo == true || product.promo == 'OUI';

    return Material(
      elevation: 8,
      borderRadius: BorderRadius.circular(30),
      color: Colors.transparent,
      child: Container(
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.circular(30),
        ),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            // Main content
            Column(
              children: [
                // Image section (40% of height)
                Expanded(
                  flex: 4,
                  child: ClipRRect(
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(30),
                    ),
                    child: Image.asset(
                      product.photo ?? 'https://via.placeholder.com/300',
                      fit: BoxFit.cover,
                      width: double.infinity,
                      errorBuilder: (_, __, ___) => Container(
                        color: Colors.grey[200],
                        child: const Icon(Icons.image_not_supported),
                      ),
                    ),
                  ),
                ),

                // Content Section (60% of height)
                Expanded(
                  flex: 6,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        if (product.type?.toUpperCase() == 'TCHAT') ...[
                          Expanded(
                            child: Center(
                              child: SizedBox(
                                width: double.infinity,
                                height: 45,
                                child: ElevatedButton(
                                  onPressed: onTapChat,
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.black,
                                    foregroundColor: Colors.white,
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 12),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                  ),
                                  child: const Text(
                                    'Tchat avec Moi',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ] else ...[
                          // Title and description
                          Flexible(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  _getDisplayType(product.type),
                                  style: const TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.black,
                                  ),
                                  textAlign: TextAlign.center,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                if (_getDescriptionForType(product.type ?? '')
                                    .isNotEmpty) ...[
                                  const SizedBox(height: 2), // Reduced spacing
                                  Flexible(
                                    // Add Flexible here to contain the text
                                    child: Text(
                                      _getDescriptionForType(
                                          product.type ?? ''),
                                      style: TextStyle(
                                        fontWeight: FontWeight.w700,
                                        fontSize: 15, // Smaller font size
                                        color: Colors.black,
                                      ),
                                      textAlign: TextAlign.center,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ),

                          Text(
                            '________________________',
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF052D46),
                            ),
                          ),
                          shouldShowPromo
                              ? Column(
                                  children: [
                                    Text(
                                      '${product.prixPromo! / 100}€',
                                      style: const TextStyle(
                                        fontSize: 40,
                                        fontWeight: FontWeight.bold,
                                        color: Color(0xFF052D46),
                                      ),
                                    ),
                                    Text(
                                      'Au lieu de ${product.prix / 100}€',
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: const Color.fromARGB(255, 0, 0, 0),
                                        decoration: product.promo == 'OUI'
                                            ? TextDecoration.lineThrough
                                            : null,
                                        decorationColor: Colors.black,                       
                                      ),
                                    ),
                                  ],
                                )
                              : Text(
                                  '${product.prix / 100}€',
                                  style: TextStyle(
                                    fontSize: 40,
                                    fontWeight: FontWeight.bold,
                                    color: const Color(0xFF052D46),
                                  ),
                                ),

                          Text(
                            '________________________',
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF052D46),
                            ),
                          ),
                          const SizedBox(height: 10),

                          SizedBox(
                            width: 300,
                            height: 50,
                            child: ElevatedButton(
                              onPressed: onTapBuy,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.black,
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                elevation: 0,
                              ),
                              child: const Text(
                                'Commander',
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 15),
                        ],
                      ],
                    ),
                  ),
                ),
              ],
            ),

            // Promo badge
            if (shouldShowPromo)
              Positioned(
                height: 35,
                width: 80,
                top: 280,
                left: 0,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: const BoxDecoration(
                    color: Color(0xFF35B146),
                    borderRadius: BorderRadius.only(
                      topRight: Radius.circular(4),
                      bottomRight: Radius.circular(4),
                    ),
                  ),
                  child: const Text(
                    'Promo',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  String _getDescriptionForType(String type) {
    switch (type.toUpperCase()) {
      case 'THÈME ASTRAL':
        return 'Prévision de l\'année';
      case 'THÈME AMOUR':
        return 'Personalisé pour toi';
      case 'COMPATIBILITÉ':
        return 'Pour toi et la personne de ton choix';
      case 'QUESTION':
        return 'Je te réponds avec précision';
      case 'FUTUR PROCHE':
        return 'TON ANALYSE ASTRALE';
      case 'H-SEMAINE':
        return 'Ta lecture Hebdomadaire';
      case 'TCHAT':
        return '';
      default:
        return '';
    }
  }

  String _getDisplayType(String? type) {
    switch (type?.toUpperCase()) {
      case 'QUESTION':
        return 'POSE MOI TA QUESTION';
      case 'COMPATIBILITÉ':
        return 'COMPATIBILITÉ AMOUREUSE';
      case 'H-SEMAINE':
        return 'ASTRO-NEWS';
      case 'TCHAT':
        return 'TCHAT AVEC MOI';
      default:
        return type?.toUpperCase() ?? '';
    }
  }
}
