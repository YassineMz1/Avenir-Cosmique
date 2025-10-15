import 'package:avenir_cosmique_front/screens/produit/produit_by_type_screen.dart';
import 'package:flutter/material.dart';

class AstrologieScreen extends StatelessWidget {
  final void Function(Widget? page)? showPageCallback;

  const AstrologieScreen({Key? key, this.showPageCallback}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final cardRadius = BorderRadius.circular(24);
    return Scaffold(
      backgroundColor: Color(0xFFF8F8F8),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title
            Row(
              children: [
                SizedBox(width: 8),
                Expanded(
                  child: RichText(
                    text: TextSpan(
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                        letterSpacing: 1.1,
                      ),
                      children: [
                        TextSpan(
                          text: "🔮 ASTROLOGIE ET THÈMES ASTRAUX : ",
                          style: TextStyle(
                            decoration: TextDecoration.underline,
                            decorationColor: Colors.blue,
                          ),
                        ),
                        TextSpan(
                          text: "CE QUE NOUS RÉSERVENT LES ÉTOILES ✨",
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),
            // Subtitle
            Text(
              "L’astrologie fascine depuis des millénaires. Elle éclaire les énergies qui nous entourent, influence nos décisions et nous aide à mieux comprendre notre destinée. Grâce à l’étude des thèmes astraux, nous pouvons décrypter les grands mouvements planétaires et leur impact sur notre vie.",
              style:
                  TextStyle(fontSize: 12, color: Colors.black87, height: 1.5),
            ),
            SizedBox(height: 32),

            // CARD 1
            _AstroCard(
              cardRadius: cardRadius,
              imageAsset: 'assets/images/bg/website/2025-2.png',
              fallbackIcon: Icons.calendar_today,
              titleRow: [
                Text(
                  '🌟 Les Thèmes Astraux de l’Année',
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                      color: Colors.black),
                ),
              ],
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 12),
                  Text(
                    "Chaque année, les planètes dessinent un paysage astrologique unique. Les transits majeurs comme ceux de ",
                    style: TextStyle(fontSize: 15, color: Colors.black87),
                  ),
                  RichText(
                    text: TextSpan(
                      style: TextStyle(fontSize: 15, color: Colors.black87),
                      children: [
                        TextSpan(text: "Jupiter, "),
                        TextSpan(
                          text: "Saturne ou encore Uranus",
                          style: TextStyle(
                            color: Colors.pinkAccent,
                            fontWeight: FontWeight.bold,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                        TextSpan(
                            text:
                                " influencent nos ambitions, nos relations et notre évolution personnelle.\n\n"),
                        TextSpan(text: "Les "),
                        TextSpan(
                          text: "éclipses solaires et lunaires",
                          style: TextStyle(
                            color: Colors.pinkAccent,
                            fontWeight: FontWeight.bold,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                        TextSpan(text: ", les "),
                        TextSpan(
                          text: "rétrogradations de Mercure",
                          style: TextStyle(
                            color: Colors.pinkAccent,
                            fontWeight: FontWeight.bold,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                        TextSpan(
                            text:
                                " et les alignements planétaires modulent notre quotidien. Analyser son thème astral annuel permet d’anticiper les défis et d’exploiter les opportunités."),
                      ],
                    ),
                  ),
                  SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black,
                        padding: EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: () {
                        if (showPageCallback != null) {
                          showPageCallback!(
                            ProduitTypeScreen(
                              showPageCallback: showPageCallback,
                              initialSelectedType: 'THÈME ASTRAL',
                            ),
                          );
                        }
                      },
                      child: Text(
                        "Commander un Thème Astral 2025",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 32),

            // CARD 2
            _AstroCard(
              cardRadius: cardRadius,
              imageAsset: 'assets/images/bg/website/1.png',
              fallbackIcon: Icons.hourglass_bottom,
              titleRow: [
                Text(
                  '🔭 Le Thème Astrologique du Futur Proche',
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                      color: Colors.black),
                ),
              ],
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 12),
                  Text(
                    "L’astrologie ne se limite pas à l’instant présent, elle permet aussi d’anticiper l’avenir. Quels seront les grands bouleversements des prochains mois ? Quels signes bénéficieront d’un alignement favorable ?\n\n",
                    style: TextStyle(fontSize: 15, color: Colors.black87),
                  ),
                  RichText(
                    text: TextSpan(
                      style: TextStyle(fontSize: 15, color: Colors.black87),
                      children: [
                        TextSpan(text: "Les cycles planétaires comme le "),
                        TextSpan(
                          text: "retour de Saturne",
                          style: TextStyle(
                            color: Colors.pinkAccent,
                            fontWeight: FontWeight.bold,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                        TextSpan(
                            text:
                                " ou l’entrée de Pluton dans un nouveau signe annoncent des périodes de transformation. Se préparer à ces événements permet d’aborder l’avenir avec plus de sérénité."),
                      ],
                    ),
                  ),
                  SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black,
                        padding: EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: () {
                        if (showPageCallback != null) {
                          showPageCallback!(
                            ProduitTypeScreen(
                              showPageCallback: showPageCallback,
                              initialSelectedType: 'FUTUR PROCHE',
                            ),
                          );
                        }
                      },
                      child: Text(
                        "Commander Ce thème",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 32),

            // CARD 3
            _AstroCard(
              cardRadius: cardRadius,
              imageAsset: 'assets/images/bg/website/4.png',
              fallbackIcon: Icons.group,
              titleRow: [
                Text(
                  '💫 Compatibilité des Signes Astrologiques',
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                      color: Colors.black),
                ),
              ],
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 12),
                  Text(
                    "Les signes astrologiques interagissent selon des dynamiques spécifiques. Certains forment des duos harmonieux, d’autres connaissent des tensions. Les éléments jouent un rôle clé dans les relations :",
                    style: TextStyle(fontSize: 15, color: Colors.black87),
                  ),
                  SizedBox(height: 12),
                  // List of signs
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        crossAxisAlignment: WrapCrossAlignment.center,
                        spacing: 8.0,
                        runSpacing: 4.0,
                        children: [
                          Text("🔥 ", style: TextStyle(fontSize: 18)),
                          Text("Signes de Feu",
                              style: TextStyle(
                                  color: Colors.pinkAccent,
                                  fontWeight: FontWeight.bold)),
                          Text(
                              " (Bélier, Lion, Sagittaire) : passionnés et dynamiques.",
                              style: TextStyle(color: Colors.black87)),
                        ],
                      ),
                      Wrap(
                        crossAxisAlignment: WrapCrossAlignment.center,
                        spacing: 8.0,
                        runSpacing: 4.0,
                        children: [
                          Text("🌍 ", style: TextStyle(fontSize: 18)),
                          Text("Signes de Terre",
                              style: TextStyle(
                                  color: Colors.pinkAccent,
                                  fontWeight: FontWeight.bold)),
                          Text(
                              " (Taureau, Vierge, Capricorne) : stables et pragmatiques.",
                              style: TextStyle(color: Colors.black87)),
                        ],
                      ),
                      Wrap(
                        crossAxisAlignment: WrapCrossAlignment.center,
                        spacing: 8.0,
                        runSpacing: 4.0,
                        children: [
                          Text("💨 ", style: TextStyle(fontSize: 18)),
                          Text("Signes d’Air",
                              style: TextStyle(
                                  color: Colors.pinkAccent,
                                  fontWeight: FontWeight.bold)),
                          Text(
                              " (Gémeaux, Balance, Verseau) : communicatifs et curieux.",
                              style: TextStyle(color: Colors.black87)),
                        ],
                      ),
                      Wrap(
                        crossAxisAlignment: WrapCrossAlignment.center,
                        spacing: 8.0,
                        runSpacing: 4.0,
                        children: [
                          Text("💧 ", style: TextStyle(fontSize: 18)),
                          Text("Signes d’Eau",
                              style: TextStyle(
                                  color: Colors.pinkAccent,
                                  fontWeight: FontWeight.bold)),
                          Text(
                              " (Cancer, Scorpion, Poissons) : intuitifs et sensibles.",
                              style: TextStyle(color: Colors.black87)),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: 12),
                  Text(
                    "Les conjonctions planétaires influencent également les relations. Par exemple, un ",
                    style: TextStyle(fontSize: 15, color: Colors.black87),
                  ),
                  RichText(
                    text: TextSpan(
                      style: TextStyle(fontSize: 15, color: Colors.black87),
                      children: [
                        TextSpan(
                          text: "Vénus en Lion",
                          style: TextStyle(
                            color: Colors.pinkAccent,
                            fontWeight: FontWeight.bold,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                        TextSpan(
                          text:
                              " favorisera des rencontres passionnées, tandis qu’un ",
                        ),
                        TextSpan(
                          text: "Mars en Capricorne",
                          style: TextStyle(
                            color: Colors.pinkAccent,
                            fontWeight: FontWeight.bold,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                        TextSpan(
                          text: " encouragera des liens solides.",
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 32),

            // CARD 4
            _AstroCard(
              cardRadius: cardRadius,
              imageAsset: 'assets/images/bg/website/3.png',
              fallbackIcon: Icons.public,
              titleRow: [
                Text(
                  '🌌 L’Influence des Planètes sur Notre Vie',
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                      color: Colors.black),
                ),
              ],
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 12),
                  Text(
                    "Chaque planète joue un rôle spécifique dans notre thème astral :",
                    style: TextStyle(fontSize: 15, color: Colors.black87),
                  ),
                  SizedBox(height: 12),
                  // List of planets
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text("🌞 Le Soleil",
                              style: TextStyle(
                                  color: Colors.pinkAccent,
                                  fontWeight: FontWeight.bold)),
                          Text(" : identité et vitalité.",
                              style: TextStyle(color: Colors.black87)),
                        ],
                      ),
                      Row(
                        children: [
                          Text("🌙 La Lune",
                              style: TextStyle(
                                  color: Colors.pinkAccent,
                                  fontWeight: FontWeight.bold)),
                          Text(" : émotions et intuition.",
                              style: TextStyle(color: Colors.black87)),
                        ],
                      ),
                      Row(
                        children: [
                          Text("🗣 Mercure",
                              style: TextStyle(
                                  color: Colors.pinkAccent,
                                  fontWeight: FontWeight.bold)),
                          Text(" : communication et intellect.",
                              style: TextStyle(color: Colors.black87)),
                        ],
                      ),
                      Row(
                        children: [
                          Text("💖 Vénus",
                              style: TextStyle(
                                  color: Colors.pinkAccent,
                                  fontWeight: FontWeight.bold)),
                          Text(" : amour et harmonie.",
                              style: TextStyle(color: Colors.black87)),
                        ],
                      ),
                      Row(
                        children: [
                          Text("🔥 Mars",
                              style: TextStyle(
                                  color: Colors.pinkAccent,
                                  fontWeight: FontWeight.bold)),
                          Text(" : action et volonté.",
                              style: TextStyle(color: Colors.black87)),
                        ],
                      ),
                      Row(
                        children: [
                          Text("🎰 Jupiter",
                              style: TextStyle(
                                  color: Colors.pinkAccent,
                                  fontWeight: FontWeight.bold)),
                          Text(" : chance et expansion.",
                              style: TextStyle(color: Colors.black87)),
                        ],
                      ),
                      Row(
                        children: [
                          Text("⏳ Saturne",
                              style: TextStyle(
                                  color: Colors.pinkAccent,
                                  fontWeight: FontWeight.bold)),
                          Text(" : discipline et apprentissage.",
                              style: TextStyle(color: Colors.black87)),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 32),

            // Conclusion section
            Container(
              width: double.infinity,
              margin: const EdgeInsets.only(bottom: 32),
              padding: const EdgeInsets.all(
                  0), // remove card-like padding if not needed
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    crossAxisAlignment: WrapCrossAlignment.center,
                    spacing: 8.0,
                    runSpacing: 4.0,
                    children: const [
                      Text(
                        '✨ Conclusion : Un Outil Puissant pour Se Comprendre',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    "L’astrologie ne prédit pas l’avenir, mais elle nous offre des clés pour mieux naviguer dans les cycles de la vie. Comprendre son thème astral, c’est mieux se connaître et s’aligner avec les énergies qui nous entourent.",
                    style: TextStyle(fontSize: 15, color: Colors.black87),
                  ),
                  const SizedBox(height: 12),
                  RichText(
                    text: const TextSpan(
                      style: TextStyle(
                        fontSize: 15,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                      children: [
                        TextSpan(
                          text:
                              "Et vous, êtes-vous prêt(e) à décrypter les mystères des étoiles ? 🌟🔮",
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}

// Helper widget for a full-width card with fallback icon if asset is missing
class _AstroCard extends StatelessWidget {
  final BorderRadius cardRadius;
  final String imageAsset;
  final IconData fallbackIcon;
  final List<Widget> titleRow;
  final Widget content;

  const _AstroCard({
    required this.cardRadius,
    required this.imageAsset,
    required this.fallbackIcon,
    required this.titleRow,
    required this.content,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 0),
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: cardRadius,
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 16,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Try to load the asset, fallback to icon if not found
          ClipRRect(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(24),
              topRight: Radius.circular(24),
            ),
            child: Image.asset(
              imageAsset,
              height: 200,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Container(
                height: 200,
                color: Colors.grey[200],
                child: Center(
                  child: Icon(fallbackIcon, size: 80, color: Colors.grey[400]),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 8.0,
                  runSpacing: 4.0,
                  children: titleRow,
                ),
                content,
              ],
            ),
          ),
        ],
      ),
    );
  }
}
