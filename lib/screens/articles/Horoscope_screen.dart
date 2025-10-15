import 'package:flutter/material.dart';

class HoroscopePage extends StatefulWidget {
  final Function(Widget?)? showPageCallback;

  const HoroscopePage({Key? key, this.showPageCallback}) : super(key: key);

  @override
  _HoroscopePageState createState() => _HoroscopePageState();
}

class _HoroscopePageState extends State<HoroscopePage> {
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToTop() {
    if (_scrollController.hasClients) {
      _scrollController.animateTo(
        0,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F8F8),
      body: SingleChildScrollView(
        controller: _scrollController,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title
            Wrap(
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 8.0,
              runSpacing: 4.0,
              children: [
                RichText(
                  text: const TextSpan(
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                      letterSpacing: 1.1,
                    ),
                    children: [
                      TextSpan(
                        text: "🔮 Votre Horoscope du Moment : Ce Que L",
                        style: TextStyle(
                          decoration: TextDecoration.underline,
                          decorationColor: Colors.blue,
                        ),
                      ),
                      TextSpan(
                        text: "es Étoiles Vous Réservent ✨",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            const Text(
              "L’horoscope est un guide céleste qui vous aide à mieux comprendre les énergies du moment. Quelles influences planétaires sont à l’œuvre ? Quels conseils pour votre signe astrologique ? Découvrez ce que l’univers vous réserve aujourd’hui !",
              style:
                  TextStyle(fontSize: 14, color: Colors.black87, height: 1.5),
            ),
            const SizedBox(height: 24),
            // Influence des planètes
            Row(
              children: const [
                Expanded(
                  child: Text(
                    '🌟 L\'Influence des Planètes sur Votre Semaine',
                    style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 17,
                        color: Colors.black),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            const Text(
              "Cette période est marquée par des mouvements planétaires intenses :",
              style: TextStyle(fontSize: 15, color: Colors.black87),
            ),
            const SizedBox(height: 6),
            const _HoroscopeBullet(
              icon: null,
              text: '🌕 Pleine Lune en Balance : ',
              description:
                  'Émotions amplifiées, équilibre à rechercher dans les relations.',
              color: Color(0xFFD83F87),
            ),
            const _HoroscopeBullet(
              icon: null,
              text: '🌀 Mercure rétrograde : ',
              description:
                  'Attention aux malentendus et aux retards, privilégiez la patience.',
              color: Color(0xFFD83F87),
            ),
            const _HoroscopeBullet(
              icon: null,
              text: '🔥 Mars en Bélier ',
              description:
                  'Boost d’énergie et de détermination, mais aussi d’impulsivité.',
              color: Color(0xFFD83F87),
            ),
            const _HoroscopeBullet(
              icon: null,
              text: '💖 Vénus en Poissons : ',
              description:
                  'Période idéale pour les rencontres et le romantisme.',
              color: Color(0xFFD83F87),
            ),
            const SizedBox(height: 24),
            // Horoscope signe par signe
            Row(
              children: const [
                Text(
                  '♈ Votre Horoscope Signe par Signe 🔮',
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 17,
                      color: Colors.black),
                ),
              ],
            ),
            const SizedBox(height: 12),
            // Horoscope cards
            _HoroscopeSignCard(
              icon: '♈',
              title: 'Bélier (21 mars - 19 avril)',
              description:
                  "Énergie au maximum grâce à Mars dans votre signe ! Profitez-en pour avancer sur vos projets, mais canalisez votre impulsivité. En amour, évitez les décisions hâtives.",
              color: Color(0xFF6C63FF),
              emoji: '🔥',
            ),
            _HoroscopeSignCard(
              icon: '♉️',
              title: 'Taureau (20 avril - 20 mai)',
              description:
                  "Vous avez besoin de stabilité, mais Mercure rétrograde peut semer le doute. Prenez du recul et laissez passer la tempête avant de prendre des décisions importantes.",
              color: Color(0xFF6C63FF),
              emoji: '🌿',
            ),
            _HoroscopeSignCard(
              icon: '♊️',
              title: 'Gémeaux (21 mai - 20 juin)',
              description:
                  "La communication est essentielle, mais avec Mercure rétrograde, choisissez bien vos mots. En amour, une personne du passé pourrait refaire surface.",
              color: Color(0xFF6C63FF),
              emoji: '💬',
            ),
            _HoroscopeSignCard(
              icon: '♋️',
              title: 'Cancer (21 juin - 22 juillet)',
              description:
                  "Votre sensibilité est amplifiée par la Pleine Lune. Écoutez votre intuition et privilégiez le dialogue en couple. Côté pro, une opportunité inattendue pourrait se présenter.",
              color: Color(0xFF6C63FF),
              emoji: '💖',
            ),
            _HoroscopeSignCard(
              icon: '♌️',
              title: 'Lion (23 juillet - 22 août)',
              description:
                  "Vous brillez plus que jamais ! Mars en Bélier booste votre charisme, mais attention à ne pas trop imposer vos idées. Côté finances, soyez prudent(e).",
              color: Color(0xFF6C63FF),
              emoji: '✨',
            ),
            _HoroscopeSignCard(
              icon: '♍️',
              title: 'Vierge (23 août - 22 septembre)',
              description:
                  "Mercure rétrograde vous pousse à revoir vos plans. Ne vous précipitez pas et laissez-vous guider par la patience. Amour et travail demandent des ajustements.",
              color: Color(0xFF6C63FF),
              emoji: '🌀',
            ),
            _HoroscopeSignCard(
              icon: '♎️',
              title: 'Balance (23 septembre - 22 octobre)',
              description:
                  "Avec la Pleine Lune dans votre signe, l’harmonie est votre quête du moment. Évitez les tensions inutiles et concentrez-vous sur vos objectifs relationnels.",
              color: Color(0xFF6C63FF),
              emoji: '⚖️',
            ),
            _HoroscopeSignCard(
              icon: '♏️',
              title: 'Scorpion (23 octobre - 21 novembre)',
              description:
                  "Vous ressentez un regain de passion et d’intensité. Exprimez vos désirs, mais évitez les conflits inutiles. En carrière, une surprise peut bouleverser votre routine.",
              color: Color(0xFF6C63FF),
              emoji: '🦂',
            ),
            _HoroscopeSignCard(
              icon: '♐️',
              title: 'Sagittaire (22 novembre - 21 décembre)',
              description:
                  "L’appel du voyage et de la nouveauté se fait sentir. Si un projet vous tient à cœur, lancez-vous ! En amour, un flirt pourrait devenir plus sérieux.",
              color: Color(0xFF6C63FF),
              emoji: '🏹',
            ),
            _HoroscopeSignCard(
              icon: '♑️',
              title: 'Capricorne (22 décembre - 19 janvier)',
              description:
                  "L’ambition est au rendez-vous, mais n’oubliez pas de ménager votre énergie. En amour, laissez tomber le contrôle et ouvrez-vous à la spontanéité.",
              color: Color(0xFF6C63FF),
              emoji: '🏆',
            ),
            _HoroscopeSignCard(
              icon: '♒️',
              title: 'Verseau (20 janvier - 18 février)',
              description:
                  "De nouvelles idées émergent, mais Mercure rétrograde vous oblige à affiner votre stratégie. En amour, un rapprochement inattendu pourrait vous surprendre.",
              color: Color(0xFF6C63FF),
              emoji: '💡',
            ),
            _HoroscopeSignCard(
              icon: '♓️',
              title: 'Poissons (19 février - 20 mars)',
              description:
                  "Vénus illumine votre signe, apportant douceur et romance. Profitez de cette période pour exprimer vos sentiments et suivre votre intuition.",
              color: Color(0xFF6C63FF),
              emoji: '🌊',
            ),
            // Conclusion section (no card)
            const SizedBox(height: 18),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: const [
                    Expanded(
                      // 👈 fixes overflow
                      child: Text(
                        '✨ Conclusion : Un Moment Idéal pour Se Réaligner',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          color: Colors.black,
                        ),
                        overflow: TextOverflow.visible, // allow wrapping
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                const Text(
                  "Les astres sont en mouvement, et chaque signe doit s’adapter aux énergies du moment. Restez à l’écoute des messages de l’univers et utilisez cet horoscope comme un guide pour avancer avec confiance !",
                  style: TextStyle(fontSize: 14, color: Colors.black87),
                ),
                const SizedBox(height: 14),
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.pink,
                      padding:
                          EdgeInsets.symmetric(vertical: 14, horizontal: 20),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.all(Radius.circular(12)),
                      ),
                      textStyle:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                      elevation: 4,
                    ),
                    onPressed: _scrollToTop,
                    child:
                        const Text('🔮 Découvrez votre Horoscope Complet 🔮'),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}

class _HoroscopeBullet extends StatelessWidget {
  final String? icon;
  final String text;
  final String description;
  final Color color;
  const _HoroscopeBullet(
      {this.icon,
      required this.text,
      required this.description,
      required this.color});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2.5),
      child: Wrap(
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: 4.0,
        runSpacing: 2.0,
        children: [
          if (icon != null) Text(icon!, style: TextStyle(fontSize: 16)),
          if (icon != null) const SizedBox(width: 4),
          Text('• ',
              style: TextStyle(
                  fontSize: 16, color: color, fontWeight: FontWeight.bold)),
          Text(
            text,
            style: TextStyle(
                fontWeight: FontWeight.bold, color: color, fontSize: 15),
          ),
          const SizedBox(width: 4),
          Text(
            '$description',
            style: const TextStyle(fontSize: 15, color: Colors.black87),
          ),
        ],
      ),
    );
  }
}

class _HoroscopeSignCard extends StatelessWidget {
  final String icon;
  final String title;
  final String description;
  final Color color;
  final String emoji;
  const _HoroscopeSignCard(
      {required this.icon,
      required this.title,
      required this.description,
      required this.color,
      required this.emoji});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black12.withOpacity(0.08),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 8.0,
            runSpacing: 4.0,
            children: [
              Text(icon, style: TextStyle(fontSize: 18, color: color)),
              Text(title,
                  style: TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 15, color: color)),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(emoji, style: const TextStyle(fontSize: 16)),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  description,
                  style: const TextStyle(fontSize: 14, color: Colors.black87),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
