import 'package:avenir_cosmique_front/screens/shop/shop_order_confirmation.dart';
import 'package:flutter/material.dart';

class ShopScreen extends StatefulWidget {
  final Function(Widget?)? showPageCallback;

  const ShopScreen({
    Key? key,
    this.showPageCallback,
  }) : super(key: key);

  @override
  State<ShopScreen> createState() => _ShopScreenState();
}

class _ShopScreenState extends State<ShopScreen> {
  final List<Map<String, dynamic>> creditPacks = [
    {
      'title': 'Pack Découverte',
      'credits': 5,
      'price': 4.99,
      'description': 'Pour essayer ou poser une question ponctuellement.',
      'color': Colors.white,
      'textColor': Colors.black,
      'buttonColor': Colors.black,
      'buttonTextColor': Colors.white,
      'icon': Icons.filter_vintage,
      'iconColor': Colors.white,
      'iconBackground': Colors.black,
    },
    {
      'title': 'Pack Sérénité',
      'credits': 20,
      'price': 14.99,
      'description': 'Pour quelques échanges en toute tranquillité.',
      'color': Colors.grey[300]!,
      'textColor': Colors.black,
      'buttonColor': Colors.white,
      'buttonTextColor': Colors.black,
      'icon': Icons.spa,
      'iconColor': Colors.black,
      'iconBackground': Colors.white,
    },
    {
      'title': 'Pack Confiance',
      'credits': 50,
      'price': 29.99,
      'description': 'Pour un accompagnement suivi et approfondi.',
      'color': Color(0xFF2E1065),
      'textColor': Colors.white,
      'buttonColor': Color(0xFF8B5CF6),
      'buttonTextColor': Colors.white,
      'icon': Icons.psychology,
      'iconColor': Colors.white,
      'iconBackground': Color(0xFF8B5CF6),
    },
    {
      'title': 'Pack Harmonie',
      'credits': 100,
      'price': 49.99,
      'description':
          'Pour celles/ceux qui souhaitent un suivi complet et durable.',
      'color': Color(0xFF78350F),
      'textColor': Colors.white,
      'buttonColor': Color(0xFFE17A00),
      'buttonTextColor': Colors.white,
      'icon': Icons.auto_awesome,
      'iconColor': Colors.white,
      'iconBackground': Color(0xFFE17A00),
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            SizedBox(height: 20),
            Text(
              'Choisissez votre pack de Crédits',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 40),
            GridView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 1,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 0.85,
              ),
              itemCount: creditPacks.length,
              itemBuilder: (context, index) {
                final pack = creditPacks[index];
                return _buildCreditPackCard(pack);
              },
            ),
            SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildCreditPackCard(Map<String, dynamic> pack) {
    final bool isDark =
        (pack['color'] != Colors.white && pack['color'] != Colors.grey[300]);
    return Container(
      decoration: BoxDecoration(
        color: pack['color'],
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.10),
            blurRadius: 16,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: pack['iconBackground'],
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.10),
                        blurRadius: 6,
                        offset: Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Icon(
                    pack['icon'],
                    color: pack['iconColor'],
                    size: 26,
                  ),
                ),
                Spacer(),
                Padding(
                  padding: const EdgeInsets.only(top: 4.0),
                  child: Text(
                    '1 credit = 1 message au Tchat',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color:
                          isDark ? Colors.white : Colors.black.withOpacity(0.8),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 12),
            Divider(
              color: isDark ? Colors.white24 : Colors.black12,
              thickness: 1,
              height: 1,
            ),
            SizedBox(height: 18),
            Text(
              pack['title'],
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: isDark ? Colors.white : Colors.black,
              ),
            ),
            SizedBox(height: 10),
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  '${pack['credits']}',
                  style: TextStyle(
                    fontSize: 48,
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.white : Colors.black,
                    height: 1,
                  ),
                ),
                SizedBox(width: 6),
                Padding(
                  padding: const EdgeInsets.only(bottom: 8.0),
                  child: Text(
                    'Credits',
                    style: TextStyle(
                      fontSize: 16,
                      color: isDark ? Colors.white : Colors.black,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 8),
            Text(
              pack['description'],
              style: TextStyle(
                fontSize: 13,
                color: isDark
                    ? Colors.white.withOpacity(0.85)
                    : Colors.black.withOpacity(0.85),
              ),
            ),
            SizedBox(height: 18),
            Text(
              '${pack['price'].toStringAsFixed(2)}€',
              style: TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.bold,
                color: isDark ? Colors.white : Colors.black,
              ),
            ),
            SizedBox(height: 18),
            Divider(
              color: isDark ? Colors.white24 : Colors.black12,
              thickness: 1,
              height: 1,
            ),
            SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () => _purchasePack(pack),
                style: OutlinedButton.styleFrom(
                  backgroundColor: pack['buttonColor'],
                  foregroundColor: pack['buttonTextColor'],
                  side: BorderSide(
                      color: isDark ? Colors.transparent : Colors.black,
                      width: 2),
                  padding: EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  textStyle: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                child: Text('ACHETER'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _purchasePack(Map<String, dynamic> pack) {
    widget.showPageCallback?.call(
      ShopOrderConfirmation(
        pack: pack,
        showPageCallback: widget.showPageCallback,
      ),
    );
  }
}
