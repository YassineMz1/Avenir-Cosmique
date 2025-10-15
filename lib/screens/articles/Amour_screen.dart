import 'package:avenir_cosmique_front/screens/produit/produit_by_type_screen.dart';
import 'package:flutter/material.dart';

class AmourScreen extends StatelessWidget {
  final void Function(Widget? page)? showPageCallback;

  const AmourScreen({Key? key, this.showPageCallback}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final cardRadius = BorderRadius.circular(24);
    return Scaffold(
      backgroundColor: const Color(0xFFF8F8F8),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title
            Row(
              children: [
                const SizedBox(width: 8),
                Expanded(
                  child: RichText(
                    text: const TextSpan(
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                        letterSpacing: 1.1,
                      ),
                      children: [
                        TextSpan(
                          text:
                              "💖 L’Astrologie Amoureuse : Découvrez Votre Thème de ",
                          style: TextStyle(
                            decoration: TextDecoration.underline,
                            decorationColor: Colors.blue,
                          ),
                        ),
                        TextSpan(text: "l’Amour et Votre Compatibilité 🔮✨"),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            const Text(
              "L’astrologie est un merveilleux outil pour explorer les mystères du cœur. Nos signes influencent notre manière d’aimer et notre compatibilité. Grâce au thème de l’amour et au thème de compatibilité amoureuse, découvrez ce que les étoiles vous réservent en amour.",
              style:
                  TextStyle(fontSize: 12, color: Colors.black87, height: 1.5),
            ),
            const SizedBox(height: 24),
            // CARD 1
            _AmourCard(
              cardRadius: cardRadius,
              color: const Color(0xFFE6F0F7), // blue/grey background
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: const [
                      Expanded(
                        child: Text(
                          '🌟Le Thème de l’Amour : Une Carte du Ciel pour Comprendre Votre Cœur',
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                              color: Colors.black),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    "Chaque personne possède un thème astral unique, révélant sa manière d’aimer et ses attentes en amour. Les planètes jouent un rôle essentiel :",
                    style: TextStyle(fontSize: 15, color: Colors.black87),
                  ),
                  const SizedBox(height: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        crossAxisAlignment: WrapCrossAlignment.center,
                        spacing: 8.0,
                        runSpacing: 4.0,
                        children: [
                          Text("💖 Vénus",
                              style: TextStyle(
                                  color: Colors.pinkAccent,
                                  fontWeight: FontWeight.bold)),
                          Text(" : Amour, attraction, plaisir",
                              style: TextStyle(color: Colors.black87)),
                        ],
                      ),
                      Wrap(
                        crossAxisAlignment: WrapCrossAlignment.center,
                        spacing: 8.0,
                        runSpacing: 4.0,
                        children: [
                          Text("🔥 Mars",
                              style: TextStyle(
                                  color: Colors.pinkAccent,
                                  fontWeight: FontWeight.bold)),
                          Text(" : Désir, passion et compatibilité physique.",
                              style: TextStyle(color: Colors.black87)),
                        ],
                      ),
                      Wrap(
                        crossAxisAlignment: WrapCrossAlignment.center,
                        spacing: 8.0,
                        runSpacing: 4.0,
                        children: [
                          Text("🌙 La Lune",
                              style: TextStyle(
                                  color: Colors.pinkAccent,
                                  fontWeight: FontWeight.bold)),
                          Text(" : Émotions et intimité.",
                              style: TextStyle(color: Colors.black87)),
                        ],
                      ),
                      Wrap(
                        crossAxisAlignment: WrapCrossAlignment.center,
                        spacing: 8.0,
                        runSpacing: 4.0,
                        children: [
                          Text("☀️ Le Soleil",
                              style: TextStyle(
                                  color: Colors.pinkAccent,
                                  fontWeight: FontWeight.bold)),
                          Text(" : Essence et énergie en amour.",
                              style: TextStyle(color: Colors.black87)),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    "Analyser ces éléments permet de mieux comprendre comment vous vivez vos relations et ce que vous recherchez réellement.",
                    style: TextStyle(fontSize: 15, color: Colors.black87),
                  ),
                  const SizedBox(height: 16),
                  Center(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.pink,
                        padding:
                            EdgeInsets.symmetric(vertical: 14, horizontal: 24),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.all(Radius.circular(12)),
                        ),
                        textStyle: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 16),
                        elevation: 4,
                      ),
                      onPressed: () {
                        if (showPageCallback != null) {
                          showPageCallback!(
                            ProduitTypeScreen(
                              showPageCallback: showPageCallback,
                              initialSelectedType: 'THÈME AMOUR',
                            ),
                          );
                        }
                      },
                      child: const Text('💖 Découvrir mon Thème Amoureux 💖'),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            // CARD 2
            _AmourCard(
              cardRadius: cardRadius,
              gradient: const LinearGradient(
                colors: [
                  Color(0xFFFFB6C1),
                  Color(0xFFFFC0CB),
                  Color(0xFFFF69B4)
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: const [
                      SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          '💑 Le Thème de Compatibilité Amoureuse : Êtes-vous Faits l’un pour l’Autre ?',
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                              color: Colors.black),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    "Certains signes sont naturellement compatibles, tandis que d’autres doivent travailler sur leurs différences. L’astrologie classe les signes par éléments :",
                    style: TextStyle(fontSize: 15, color: Colors.black87),
                  ),
                  const SizedBox(height: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        crossAxisAlignment: WrapCrossAlignment.center,
                        spacing: 8.0,
                        runSpacing: 4.0,
                        children: [
                          Text("🔥 Signes de Feu ",
                              style: TextStyle(
                                  color: Colors.pinkAccent,
                                  fontWeight: FontWeight.bold)),
                          Text("(Bélier, Lion, Sagittaire) : Passionnés et dynamiques.",
                              style: TextStyle(color: Colors.black87)),
                        ],
                      ),
                      Wrap(
                        crossAxisAlignment: WrapCrossAlignment.center,
                        spacing: 8.0,
                        runSpacing: 4.0,
                        children: [
                          Text("🌍 Signes de Terre ",
                              style: TextStyle(
                                  color: Colors.pinkAccent,
                                  fontWeight: FontWeight.bold)),
                          Text("(Taureau, Vierge, Capricorne) : Stables et sécurisants.",
                              style: TextStyle(color: Colors.black87)),
                        ],
                      ),
                      Wrap(
                        crossAxisAlignment: WrapCrossAlignment.center,
                        spacing: 8.0,
                        runSpacing: 4.0,
                        children: [
                          Text("🌬 Signes d’Air ",
                              style: TextStyle(
                                  color: Colors.pinkAccent,
                                  fontWeight: FontWeight.bold)),
                          Text("(Gémeaux, Balance, Verseau) : Intellectuels et sociables.",
                              style: TextStyle(color: Colors.black87)),
                        ],
                      ),
                      Wrap(
                        crossAxisAlignment: WrapCrossAlignment.center,
                        spacing: 8.0,
                        runSpacing: 4.0,
                        children: [
                          Text("💧 Signes d’Eau ",
                              style: TextStyle(
                                  color: Colors.pinkAccent,
                                  fontWeight: FontWeight.bold)),
                          Text("(Cancer, Scorpion, Poissons) : Sensibles et intuitifs.",
                              style: TextStyle(color: Colors.black87)),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      const SizedBox(width: 8),
                      Expanded(
                        child: RichText(
                          text: const TextSpan(
                            children: [
                              TextSpan(
                                text: "💘 Les meilleures compatibilités",
                                style: TextStyle(
                                    fontSize: 15, color: Colors.pinkAccent),
                              ),
                              TextSpan(
                                text:
                                    " se trouvent souvent entre signes du même élément, mais certaines oppositions créent une alchimie puissante.",
                                style: TextStyle(
                                    fontSize: 15, color: Colors.black87),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Center(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFFE6F0F7),
                        padding:
                            EdgeInsets.symmetric(vertical: 14, horizontal: 24),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.all(Radius.circular(12)),
                        ),
                        textStyle: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 16),
                        elevation: 4,
                      ),
                      onPressed: () {
                        if (showPageCallback != null) {
                          showPageCallback!(
                            ProduitTypeScreen(
                              showPageCallback: showPageCallback,
                              initialSelectedType: 'COMPATIBILITÉ',
                            ),
                          );
                        }
                      },
                      child: const Text(
                          '💞 Étudiez votre compatibilité amoureuse 💞',
                          style:
                              TextStyle(color: Color.fromARGB(255, 0, 0, 0))),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            // CARD 3
            _AmourCard(
              cardRadius: cardRadius,
              gradient: const LinearGradient(
                colors: [
                  Color(0xFFFFB6C1),
                  Color(0xFFFFC0CB),
                  Color(0xFFFF69B4)
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: const [
                      Expanded(
                        child: Text(
                          '❤️ Les Couples Magiques et les Défis en Amour',
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                              color: Colors.black),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  Padding(
                    padding: const EdgeInsets.only(left: 8.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text('💞 Meilleures compatibilités',
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.pink)),
                        Text('• Lion & Sagittaire',
                            style: TextStyle(color: Colors.black87)),
                        Text('• Taureau & Vierge',
                            style: TextStyle(color: Colors.black87)),
                        Text('• Cancer & Poissons',
                            style: TextStyle(color: Colors.black87)),
                        Text('• Balance & Verseau',
                            style: TextStyle(color: Colors.black87)),
                        SizedBox(height: 8),
                        Text('⚡ Relations intenses mais compliquées :',
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.pink)),
                        Text(
                            '• Bélier & Cancer, Taureau & Lion, Scorpion & Gémeaux.',
                            style: TextStyle(color: Colors.black87)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      const SizedBox(width: 8),
                      Expanded(
                        child: RichText(
                          text: const TextSpan(
                            children: [
                              TextSpan(
                                text: "Le ",
                                style: TextStyle(
                                    fontSize: 16, color: Colors.black87),
                              ),
                              TextSpan(
                                text:
                                    "thème de compatibilité ",
                                style: TextStyle(
                                    fontSize: 16, color: Colors.pinkAccent),
                              ),
                              TextSpan(
                                text: "prend en compte les positions planétaires pour déterminer la dynamique du couple.",
                                style: TextStyle(
                                    fontSize: 16, color: Colors.black87),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            // CARD 4
            _AmourCard(
              cardRadius: cardRadius,
              color: const Color(0xFFE6F0F7), // blue/grey background
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: const [
                      Expanded(
                        child: Text(
                          '🔗 Découvrez votre Thème de l’Amour et votre Compatibilité sur notre plateforme !',
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                              color: Colors.black),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                 Row(
                    children: [
                      const SizedBox(width: 8),
                      Expanded(
                        child: RichText(
                          text: const TextSpan(
                            children: [
                              TextSpan(
                                text: "Ne laissez plus le hasard guider votre vie sentimentale. Analysez votre compatibilité et comprenez vos attentes en amour grâce à votre ",
                                style: TextStyle(
                                    fontSize: 16, color: Colors.black87),
                              ),
                              TextSpan(
                                text:
                                    "Thème Astral Amoureux.",
                                style: TextStyle(
                                    fontSize: 16, color: Colors.pinkAccent),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Center(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.pink,
                        padding:
                            EdgeInsets.symmetric(vertical: 14, horizontal: 24),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.all(Radius.circular(12)),
                        ),
                        textStyle: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 16),
                        elevation: 4,
                      ),
                      onPressed: () {
                        if (showPageCallback != null) {
                          showPageCallback!(
                            ProduitTypeScreen(
                              showPageCallback: showPageCallback,
                              initialSelectedType: 'THÈME AMOUR',
                            ),
                          );
                        }
                      },
                      child: const Text('💖 Découvrir mon Thème Amoureux 💖'),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AmourCard extends StatelessWidget {
  final BorderRadius cardRadius;
  final LinearGradient? gradient;
  final Color? color;
  final Widget child;

  const _AmourCard({
    required this.cardRadius,
    this.gradient,
    this.color,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 0),
      decoration: BoxDecoration(
        color: color,
        gradient: gradient,
        borderRadius: cardRadius,
        boxShadow: const [
          BoxShadow(
            color: Color.fromRGBO(4, 9, 20, 0.03),
            blurRadius: 35,
            offset: Offset(0, 15),
          ),
          BoxShadow(
            color: Color.fromRGBO(4, 9, 20, 0.03),
            blurRadius: 22,
            offset: Offset(0, 30),
          ),
          BoxShadow(
            color: Color.fromRGBO(4, 9, 20, 0.05),
            blurRadius: 8.5,
            offset: Offset(0, 4),
          ),
          BoxShadow(
            color: Color.fromRGBO(4, 9, 20, 0.03),
            blurRadius: 3,
            offset: Offset(0, 2),
          ),
        ],
      ),
      padding: const EdgeInsets.all(24),
      child: child,
    );
  }
}
