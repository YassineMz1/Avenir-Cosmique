import 'package:avenir_cosmique_front/screens/produit/produit_by_type_screen.dart';
import 'package:flutter/material.dart';

class ProduitHomeScreen extends StatelessWidget {
  final Function(Widget?)? showPageCallback;

  const ProduitHomeScreen({
    super.key,
    this.showPageCallback,
  });

  Widget _buildProductCard({
    required String title,
    required String description,
    required String imagePath,
    required VoidCallback onTap,
  }) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 20),
      constraints: const BoxConstraints(maxWidth: 500),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
            child: Image.asset(
              imagePath,
              height: 200,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  description,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.black54,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: onTap,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 12,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Text(
                    _getButtonText(
                        title),
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _getButtonText(String title) {
    switch (title) {
      case 'Thème Astral 2025':
        return 'Commander mon thème';
      case 'Thème de l\'Amour':
        return 'Commander';
      case 'Futur Proche':
        return 'Commander mon voyant';
      case 'Compatibilité Amoureuse':
        return 'Commander';
      case 'Pose Ta Question':
        return 'Poser ma question';
      case 'Horoscope de la semaine':
        return 'Astro News';
      case 'Tchat':
        return 'Salon de tchat';
        
      default:
        return '';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Center(
          child: Column(
            children: [
              _buildProductCard(
                title: 'Thème Astral 2025',
                description:
                    'Le thème Astral général vous fait le thème de l\'année 2025 selon le voyant de votre choix.\nOffrez-vous un thème astral de l’année entièrement personnalisé ! Choisissez les thèmatiques qui comptent vraiment pour vous et obtenez une analyse sur-mesure, adaptée à vos attentes et à vos interrogations. Découvrez les influences cosmiques qui guideront votre année et prenez les bonnes décisions en toute sérénité',
                imagePath: 'assets/images/bg/website/2025-2.png',
                onTap: () {
                  if (showPageCallback != null) {
                    showPageCallback!(ProduitTypeScreen(
                      initialSelectedType: 'THÈME ASTRAL',
                      showPageCallback: showPageCallback,
                    ));
                  }
                },
              ),
              _buildProductCard(
                title: 'Thème de l\'Amour',
                description:
                    'L’amour est un mystère… et si les étoiles pouvaient vous aider à y voir plus clair ? Votre Thème de l’Amour est un guide précieux, conçu spécialement pour répondre à toutes vos questions sentimentales en fonction de votre signe astrologique, l’influence des planètes et les énergies célestes du moment.\nEn analysant votre date de naissance, votre signe et l’alignement des planètes, ce thème vous révèle vos forces et vos défis amoureux, votre compatibilité avec d’autres signes et les influences astrales qui façonnent votre destinée sentimentale.',
                imagePath: 'assets/images/product/amour3.jpg',
                onTap: () {
                  if (showPageCallback != null) {
                    showPageCallback!(ProduitTypeScreen(
                      initialSelectedType: 'THÈME AMOUR',
                      showPageCallback: showPageCallback,
                    ));
                  }
                },
              ),
              _buildProductCard(
                title: 'Futur Proche',
                description:
                    'Un Guide Astrologique des Prochains Mois qui se base principalement sur les influences celestes.\nLes astres influencent chaque moment de notre vie, et comprendre leurs énergies vous permet d’avancer avec confiance. Grâce à ce guide astrologique personnalisé, plongez dans les influences célestes qui façonneront vos trois prochains mois. Amour, carrière, opportunités à saisir ou défis à relever… 🌟🔮',
                imagePath: 'assets/images/bg/website/1.png',
                onTap: () {
                  if (showPageCallback != null) {
                    showPageCallback!(ProduitTypeScreen(
                      initialSelectedType: 'FUTUR PROCHE',
                      showPageCallback: showPageCallback,
                    ));
                  }
                },
              ),
              _buildProductCard(
                title: 'Compatibilité Amoureuse',
                description:
                    'Votre lecture de Compatibilité Amoureuse est un précieux outil, conçu pour répondre à vos interrogations sentimentales en s\'appuyant sur votre profil astrologique, les mouvements des planètes et les énergies célestes du moment.\nEn analysant vos dates de naissance, vos signes astrologiques et l\'alignement des planètes, tant pour vous que pour votre partenaire, ce thème de compatibilité amoureuse met en lumière vos forces et vos défis. Il révèle également les influences astrales qui guident votre destinée sentimentale et évalue comment vos énergies se complètent.',
                imagePath: 'assets/images/product/amour1.jpg',
                onTap: () {
                  if (showPageCallback != null) {
                    showPageCallback!(ProduitTypeScreen(
                      initialSelectedType: 'COMPATIBILITÉ',
                      showPageCallback: showPageCallback,
                    ));
                  }
                },
              ),
              _buildProductCard(
                title: 'Pose Ta Question',
                description:
                    'Ce service est une opportunité unique d’obtenir des éclaircissements précis sur une situation qui vous préoccupe. En s’appuyant sur des outils divinatoires puissants tels que les cartes de tarot, la boule de cristal, les pierres énergétiques ou la numérologie.\nEn analysant vos énergies et les vibrations de votre question, cette consultation vous offre une guidance spirituelle adaptée à votre situation. Que ce soit en amour, en carrière ou pour une décision importante, cette lecture intuitive met en lumière les influences invisibles qui façonnent votre avenir et vous aide à avancer avec plus de clarté et de confiance.',
                imagePath: 'assets/images/product/amour2.jpg',
                onTap: () {
                  if (showPageCallback != null) {
                    showPageCallback!(ProduitTypeScreen(
                      initialSelectedType: 'QUESTION',
                      showPageCallback: showPageCallback,
                    ));
                  }
                },
              ),
              _buildProductCard(
                title: 'Horoscope de la semaine',
                description:
                    'Choisis ton·ta médium préféré·e et reçois pour cette semaine ton Horoscope personnalisé : amour, carrière, conseils et surprises, livré directement dans ton espace avenir-cosmique pour illuminer tes prochains jours !🌟🔮',
                imagePath: 'assets/images/category/h-semaine.png',
                onTap: () {
                  if (showPageCallback != null) {
                    showPageCallback!(ProduitTypeScreen(
                      initialSelectedType: 'H-SEMAINE',
                      showPageCallback: showPageCallback,
                    ));
                  }
                },
              ),
              _buildProductCard(
                title: 'Tchat',
                description:
                    'Choisis ton·ta médium préféré·e et reçois pour cette semaine ton Horoscope personnalisé : amour, carrière, conseils et surprises, livré directement dans ton espace avenir-cosmique pour illuminer tes prochains jours !🌟🔮',
                imagePath: 'assets/images/bg/6.png',
                onTap: () {
                  if (showPageCallback != null) {
                    showPageCallback!(ProduitTypeScreen(
                      initialSelectedType: 'TCHAT',
                      showPageCallback: showPageCallback,
                    ));
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
