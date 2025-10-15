import 'package:flutter/material.dart';
import 'package:avenir_cosmique_front/models/produit_model/produit.dart';
import 'package:avenir_cosmique_front/models/expert_model/expert.dart';

Widget getProductPersonalizationCard(Produit product,
    {Expert? expert,
    Map<String, dynamic>? userData,
    Function(Map<String, dynamic>)? onFormDataChanged,
    Function(List<String>)? onThemematiquesChanged,
    Function(List<String>)? onThemesChanged}) {
  switch (product.type?.toUpperCase()) {
    case 'THÈME ASTRAL':
      return ThemeAstralCard(
        product: product,
        expert: expert ?? Expert(eId: 1, nom: 'Elsa'),
        userData: userData,
        onFormDataChanged: onFormDataChanged,
        onThemesChanged: onThemesChanged,
      );
    case 'COMPATIBILITÉ':
      return CompatibilityCard(
        product: product,
        expert: expert,
        userData: userData,
        onFormDataChanged: onFormDataChanged,
      );
    case 'QUESTION':
      return QuestionCard(
        product: product,
        expert: expert,
        userData: userData,
        onFormDataChanged: onFormDataChanged,
      );
    case 'FUTUR PROCHE':
      return FuturProcheCard(
        product: product,
        expert: expert,
        userData: userData,
        onFormDataChanged: onFormDataChanged,
        onThemesChanged: onThemesChanged,
      );
    case 'THÈME AMOUR':
      return ThemeAmourCard(
        product: product,
        expert: expert,
        userData: userData,
        onFormDataChanged: onFormDataChanged,
      );
    case 'H-SEMAINE':
      return HoroscopeHebdoCard(
        product: product,
        expert: expert,
        userData: userData,
        onFormDataChanged: onFormDataChanged,
        onThemematiquesChanged: onThemematiquesChanged,
      );
    default:
      return DefaultProductCard(
        product: product,
        expert: expert,
        userData: userData,
      );
  }
}

// QuestionCard
class QuestionCard extends StatefulWidget {
  final Produit product;
  final Expert? expert;
  final Map<String, dynamic>? userData;
  final ValueChanged<Map<String, dynamic>>? onFormDataChanged;

  const QuestionCard({
    Key? key,
    required this.product,
    this.expert,
    this.userData,
    this.onFormDataChanged,
  }) : super(key: key);

  @override
  State<QuestionCard> createState() => _QuestionCardState();
}

class _QuestionCardState extends State<QuestionCard> {
  final TextEditingController _prenomController = TextEditingController();
  final TextEditingController _dateNaissanceController =
      TextEditingController();
  final TextEditingController _questionController = TextEditingController();
  String _selectedGenre = 'Homme';

  @override
  void initState() {
    super.initState();
    _populateFieldsFromUserData();
  }

  void _populateFieldsFromUserData() {
    if (widget.userData != null) {
      final userData = widget.userData!;
      _prenomController.text = userData['prenom'] ?? '';
      _selectedGenre = userData['genre'] ?? 'Homme';

      if (userData['dateNaissance'] != null) {
        try {
          DateTime birthDate = DateTime.parse(userData['dateNaissance']);
          _dateNaissanceController.text =
              '${birthDate.day.toString().padLeft(2, '0')}/${birthDate.month.toString().padLeft(2, '0')}/${birthDate.year}';
        } catch (e) {}
      }
    }
  }

  @override
  void dispose() {
    _prenomController.dispose();
    _dateNaissanceController.dispose();

    super.dispose();
  }

  void _notifyFormDataChanged() {
    if (widget.onFormDataChanged != null) {
      final formData = {
        'prenom': _prenomController.text,
        'genre': _selectedGenre,
        'dateNaissance': _dateNaissanceController.text,
        'question': _questionController.text
      };
      widget.onFormDataChanged!(formData);
    }
  }

  @override
  Widget build(BuildContext context) {
    Color cardBackgroundColor = Colors.white;
    if (widget.expert?.backgroundColor != null) {
      try {
        cardBackgroundColor = Color(
            int.parse(widget.expert!.backgroundColor!.replaceAll('#', '0xFF')));
      } catch (e) {
        cardBackgroundColor = Colors.white;
      }
    }

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: cardBackgroundColor,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            ),
            child: Image.asset(
              widget.product.photo ?? 'https://via.placeholder.com/600x400',
              height: 300,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20.0),
            decoration: BoxDecoration(
              color: cardBackgroundColor,
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(20),
                bottomRight: Radius.circular(20),
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Pose ta Question',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                    letterSpacing: 1.2,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  '${widget.expert?.nom ?? 'Expert'} te réponds',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.black54,
                  ),
                ),
                SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Prix: ${widget.product.prix / 100}€',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                        decoration: widget.product.promo == 'OUI'
                            ? TextDecoration.lineThrough
                            : null,
                        decorationColor: Colors.black,
                      ),
                    ),
                    if (widget.product.promo == 'OUI' &&
                        widget.product.prixPromo != null) ...[
                      SizedBox(width: 8),
                      Text(
                        '${widget.product.prixPromo! / 100}€',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.green,
                        ),
                      ),
                    ],
                    if (widget.product.promo == 'OUI') ...[
                      SizedBox(width: 8),
                      Container(
                        padding:
                            EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.green,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          'Promo',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 16),
                _buildQuestionsSection(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuestionsSection() {
    const int maxChars = 750;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Réponds à ces questions pour pérsonaliser ton thème",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.black,
            fontSize: 16,
            decoration: TextDecoration.underline,
            decorationColor: Colors.black,
          ),
        ),
        SizedBox(height: 18),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextFormField(
              controller: _prenomController,
              style: TextStyle(color: Colors.black),
              decoration: InputDecoration(
                labelText: 'Prénom *',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                filled: true,
                fillColor: Colors.white,
              ),
            ),
            SizedBox(height: 12),
            DropdownButtonFormField<String>(
              value: _selectedGenre,
              style: TextStyle(color: Colors.black),
              dropdownColor: Colors.white,
              decoration: InputDecoration(
                labelText: 'Genre *',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                filled: true,
                fillColor: Colors.white,
              ),
              items: ['Homme', 'Femme'].map((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(value, style: TextStyle(color: Colors.black)),
                );
              }).toList(),
              selectedItemBuilder: (BuildContext context) {
                return ['Homme', 'Femme'].map((String value) {
                  return Text(value, style: TextStyle(color: Colors.black));
                }).toList();
              },
              onChanged: (String? newValue) {
                _selectedGenre = newValue!;
                _notifyFormDataChanged();
              },
            ),
            SizedBox(height: 12),
            TextFormField(
              controller: _dateNaissanceController,
              style: TextStyle(color: Colors.black),
              decoration: InputDecoration(
                labelText: 'Date de naissance *',
                hintText: 'dd/mm/yyyy',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                filled: true,
                fillColor: Colors.white,
                suffixIcon: Icon(Icons.calendar_today),
              ),
              readOnly: true,
              onTap: () async {
                DateTime initialDate = DateTime.now();
                if (_dateNaissanceController.text.isNotEmpty) {
                  try {
                    final parts = _dateNaissanceController.text.split('/');
                    if (parts.length == 3) {
                      initialDate = DateTime(
                        int.parse(parts[2]),
                        int.parse(parts[1]),
                        int.parse(parts[0]),
                      );
                    }
                  } catch (_) {}
                }
                final DateTime? picked = await showDatePicker(
                  context: context,
                  initialDate: initialDate,
                  firstDate: DateTime(1900),
                  lastDate: DateTime.now(),
                );
                if (picked != null) {
                  _dateNaissanceController.text =
                      '${picked.day.toString().padLeft(2, '0')}/${picked.month.toString().padLeft(2, '0')}/${picked.year}';
                  setState(() {
                    _dateNaissanceController.text =
                        '${picked.day.toString().padLeft(2, '0')}/${picked.month.toString().padLeft(2, '0')}/${picked.year}';
                  });
                }
              },
            ),
            SizedBox(height: 18),
            // Question field with helper and counter
            Text(
              'Votre Question *',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.black,
                fontSize: 15,
              ),
            ),
            SizedBox(height: 6),
            TextFormField(
              controller: _questionController,
              maxLines: 6,
              maxLength: maxChars,
              style: TextStyle(color: Colors.black),
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                filled: true,
                fillColor: Color(0xFFF6F8FE),
                counterText: '', // Hide default counter
              ),
              onChanged: (_) {
                setState(() {});
              },
            ),
            Padding(
              padding: const EdgeInsets.only(top: 4.0, left: 2.0),
              child: Text(
                "Pose moi ta question, en y mettant le plus de détail possible.",
                style: TextStyle(
                  color: Colors.black54,
                  fontSize: 13,
                ),
              ),
            ),
            SizedBox(height: 8),
            Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(vertical: 10, horizontal: 12),
              decoration: BoxDecoration(
                color: Color(0xFFF9D6DD),
                borderRadius: BorderRadius.circular(6),
              ),
              child: RichText(
                text: TextSpan(
                  style: TextStyle(fontSize: 14, color: Colors.black87),
                  children: [
                    TextSpan(
                      text: 'Vous avez encore: ',
                      style: TextStyle(color: Color(0xFF7A0026)),
                    ),
                    TextSpan(
                      text:
                          '${maxChars - _questionController.text.length} caractères restants',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF7A0026),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 18),
      ],
    );
  }
}

/// Thème Compatibilité card
class CompatibilityCard extends StatefulWidget {
  final Produit product;
  final Expert? expert;
  final Map<String, dynamic>? userData;
  final ValueChanged<Map<String, dynamic>>? onFormDataChanged;

  const CompatibilityCard({
    Key? key,
    required this.product,
    this.expert,
    this.userData,
    this.onFormDataChanged,
  }) : super(key: key);

  @override
  State<CompatibilityCard> createState() => _CompatibilityCardState();
}

class _CompatibilityCardState extends State<CompatibilityCard> {
  final TextEditingController _prenomController = TextEditingController();
  final TextEditingController _dateNaissanceController =
      TextEditingController();
  final TextEditingController _prenomPartenaireController =
      TextEditingController();
  final TextEditingController _dateNaissancePartenaireController =
      TextEditingController();
  String? _selectedSituation;
  String? _selectedAttente;
  String _selectedGenre = 'Homme';
  String _selectedGenrePartenaire = 'Femme';

  @override
  void initState() {
    super.initState();
    _populateFieldsFromUserData();
  }

  void _populateFieldsFromUserData() {
    if (widget.userData != null) {
      final userData = widget.userData!;
      _prenomController.text = userData['prenom'] ?? '';
      _selectedGenre = userData['genre'] ?? 'Homme';

      if (userData['dateNaissance'] != null) {
        try {
          DateTime birthDate = DateTime.parse(userData['dateNaissance']);
          _dateNaissanceController.text =
              '${birthDate.day.toString().padLeft(2, '0')}/${birthDate.month.toString().padLeft(2, '0')}/${birthDate.year}';
        } catch (e) {}
      }
    }
  }

  @override
  void dispose() {
    _prenomController.dispose();
    _dateNaissanceController.dispose();
    _prenomPartenaireController.dispose();
    _dateNaissancePartenaireController.dispose();
    _selectedSituation = null;
    _selectedAttente = null;
    super.dispose();
  }

  void _notifyFormDataChanged() {
    if (widget.onFormDataChanged != null) {
      final formData = {
        'prenom': _prenomController.text,
        'genre': _selectedGenre,
        'dateNaissance': _dateNaissanceController.text,
        'prenomPartenaire': _prenomPartenaireController.text,
        'dateNaissancePartenaire': _dateNaissancePartenaireController.text,
        'genrePartenaire': _selectedGenrePartenaire,
        'situation': _selectedSituation,
        'attente': _selectedAttente,
      };
      widget.onFormDataChanged!(formData);
    }
  }

  @override
  Widget build(BuildContext context) {
    Color cardBackgroundColor = Colors.white;
    if (widget.expert?.backgroundColor != null) {
      try {
        cardBackgroundColor = Color(
            int.parse(widget.expert!.backgroundColor!.replaceAll('#', '0xFF')));
      } catch (e) {
        cardBackgroundColor = Colors.white;
      }
    }

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: cardBackgroundColor,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            ),
            child: Image.asset(
              widget.product.photo ?? 'https://via.placeholder.com/600x400',
              height: 300,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20.0),
            decoration: BoxDecoration(
              color: cardBackgroundColor,
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(20),
                bottomRight: Radius.circular(20),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  'COMPTABILITÉ',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                    letterSpacing: 1.2,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Préparé par : ${widget.expert?.nom ?? 'Expert'}',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.black54,
                  ),
                ),
                SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Prix: ${widget.product.prix / 100}€',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                        decoration: widget.product.promo == 'OUI'
                            ? TextDecoration.lineThrough
                            : null,
                        decorationColor: Colors.black,
                      ),
                    ),
                    if (widget.product.promo == 'OUI' &&
                        widget.product.prixPromo != null) ...[
                      SizedBox(width: 8),
                      Text(
                        '${widget.product.prixPromo! / 100}€',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.green,
                        ),
                      ),
                    ],
                    if (widget.product.promo == 'OUI') ...[
                      SizedBox(width: 8),
                      Container(
                        padding:
                            EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.green,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          'Promo',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 16),
                _buildComptabiliteQuestionsSection(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildComptabiliteQuestionsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Réponds à ces questions pour personnaliser ton thème",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.black,
            fontSize: 16,
            decoration: TextDecoration.underline,
            decorationColor: Colors.black,
          ),
        ),
        SizedBox(height: 18),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextFormField(
              controller: _prenomController,
              style: TextStyle(color: Colors.black),
              decoration: InputDecoration(
                labelText: 'Prénom *',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                filled: true,
                fillColor: Colors.white,
              ),
              onChanged: (value) {
                setState(() {
                  _prenomController.text = value;
                  _notifyFormDataChanged();
                });
              },
            ),
            SizedBox(height: 12),
            DropdownButtonFormField<String>(
              value: _selectedGenre,
              style: TextStyle(color: Colors.black),
              dropdownColor: Colors.white,
              decoration: InputDecoration(
                labelText: 'Genre *',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                filled: true,
                fillColor: Colors.white,
              ),
              items: ['Homme', 'Femme'].map((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(value, style: TextStyle(color: Colors.black)),
                );
              }).toList(),
              selectedItemBuilder: (BuildContext context) {
                return ['Homme', 'Femme'].map((String value) {
                  return Text(value, style: TextStyle(color: Colors.black));
                }).toList();
              },
              onChanged: (String? newValue) {
                _selectedGenre = newValue!;
                _notifyFormDataChanged();
              },
            ),
            SizedBox(height: 12),
            TextFormField(
              controller: _dateNaissanceController,
              style: TextStyle(color: Colors.black),
              decoration: InputDecoration(
                labelText: 'Date de naissance *',
                hintText: 'dd/mm/yyyy',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                filled: true,
                fillColor: Colors.white,
                suffixIcon: Icon(Icons.calendar_today),
              ),
              readOnly: true,
              onTap: () async {
                DateTime initialDate = DateTime.now();
                // Try to parse the current value if present
                if (_dateNaissanceController.text.isNotEmpty) {
                  try {
                    final parts = _dateNaissanceController.text.split('/');
                    if (parts.length == 3) {
                      initialDate = DateTime(
                        int.parse(parts[2]),
                        int.parse(parts[1]),
                        int.parse(parts[0]),
                      );
                    }
                  } catch (_) {}
                }
                final DateTime? picked = await showDatePicker(
                  context: context,
                  initialDate: initialDate,
                  firstDate: DateTime(1900),
                  lastDate: DateTime.now(),
                );
                if (picked != null) {
                  _dateNaissanceController.text =
                      '${picked.day.toString().padLeft(2, '0')}/${picked.month.toString().padLeft(2, '0')}/${picked.year}';
                  setState(() {
                    _dateNaissanceController.text =
                        '${picked.day.toString().padLeft(2, '0')}/${picked.month.toString().padLeft(2, '0')}/${picked.year}';
                  _notifyFormDataChanged();
                  });
                }
              },
            ),
          ],
        ),
        SizedBox(height: 18),
        Text('Statut sentimental *',
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            RadioListTile(
              title: Text('Célibataire',
                  style: TextStyle(color: Colors.black, fontSize: 14)),
              value: 'Célibataire',
              groupValue: _selectedSituation,
              onChanged: (val) {
                setState(() {
                  _selectedSituation = val;
                });
              },
              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            RadioListTile(
              title: Text('En Couple',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 14,
                  )),
              value: 'En Couple',
              groupValue: _selectedSituation,
              onChanged: (val) {
                setState(() {
                  _selectedSituation = val;
                });
              },
            ),
            RadioListTile(
              title: Text('Situation Compliqué',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 14,
                  )),
              value: 'Situation Compliqué',
              groupValue: _selectedSituation,
              onChanged: (val) {
                setState(() {
                  _selectedSituation = val;
                });
              },
            ),
          ],
        ),
        SizedBox(height: 18),
        // Durée de votre relation
        Text("Durée de votre relation *",
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),
        Column(
          children: [
            RadioListTile(
              title: Text('Nouvelle Rencontre',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 14,
                  )),
              value: 'Nouvelle Rencontre',
              groupValue: _selectedAttente,
              onChanged: (val) {
                setState(() {
                  _selectedAttente = val;
                });
              },
            ),
            RadioListTile(
              title: Text('Relation Naissante',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 14,
                  )),
              value: 'Relation Naissante',
              groupValue: _selectedAttente,
              onChanged: (val) {
                setState(() {
                  _selectedAttente = val;
                });
              },
            ),
            RadioListTile(
              title: Text('Une vieille relation',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 14,
                  )),
              value: 'Une vieille relation',
              groupValue: _selectedAttente,
              onChanged: (val) {
                setState(() {
                  _selectedAttente = val;
                });
              },
            ),
          ],
        ),
        SizedBox(height: 18),
        // Prénom du partenaire
        Text("Prénom de votre partenaire *",
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),
        const SizedBox(height: 8),
        TextFormField(
          controller: _prenomPartenaireController,
          style: TextStyle(color: Colors.black),
          decoration: InputDecoration(
            labelText: 'Prénom de votre partenaire ',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            filled: true,
            fillColor: Colors.white,
          ),
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Veuillez entrer le prénom de votre partenaire';
            }
            return null;
          },
        ),
        const SizedBox(height: 12),

        // Genre du partenaire
        Text("Genre de votre partenaire *",
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),
        const SizedBox(height: 8),
        DropdownButtonFormField<String>(
          value: _selectedGenrePartenaire,
          style: TextStyle(color: Colors.black),
          dropdownColor: Colors.white,
          decoration: InputDecoration(
            labelText: 'Genre',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            filled: true,
            fillColor: Colors.white,
          ),
          items: ['Homme', 'Femme'].map((String value) {
            return DropdownMenuItem<String>(
              value: value,
              child: Text(value, style: TextStyle(color: Colors.black)),
            );
          }).toList(),
          selectedItemBuilder: (BuildContext context) {
            return ['Homme', 'Femme'].map((String value) {
              return Text(value, style: TextStyle(color: Colors.black));
            }).toList();
          },
          onChanged: (String? newValue) {
            if (newValue != null) {
              setState(() {
                _selectedGenrePartenaire = newValue;
              });
              _notifyFormDataChanged();
            }
          },
        ),
        const SizedBox(height: 12),
        //Date naissance de votre partenaire
        Text("Date de naissance de votre partenaire *",
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),
        SizedBox(height: 8),
        TextFormField(
          controller: _dateNaissancePartenaireController,
          style: TextStyle(color: Colors.black),
          decoration: InputDecoration(
            labelText: 'Date de naissance *',
            hintText: 'dd/mm/yyyy',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            filled: true,
            fillColor: Colors.white,
            suffixIcon: Icon(Icons.calendar_today),
          ),
          readOnly: true,
          onTap: () async {
            DateTime initialDate = DateTime.now();
            // Try to parse the current value if present
            if (_dateNaissancePartenaireController.text.isNotEmpty) {
              try {
                final parts =
                    _dateNaissancePartenaireController.text.split('/');
                if (parts.length == 3) {
                  initialDate = DateTime(
                    int.parse(parts[2]),
                    int.parse(parts[1]),
                    int.parse(parts[0]),
                  );
                }
              } catch (_) {}
            }
            final DateTime? picked = await showDatePicker(
              context: context,
              initialDate: initialDate,
              firstDate: DateTime(1900),
              lastDate: DateTime.now(),
            );
            if (picked != null) {
              _dateNaissancePartenaireController.text =
                  '${picked.day.toString().padLeft(2, '0')}/${picked.month.toString().padLeft(2, '0')}/${picked.year}';
              setState(() {});
            }
          },
        ),
      ],
    );
  }
}

// Thème Amour card
class ThemeAmourCard extends StatefulWidget {
  final Produit product;
  final Expert? expert;
  final Map<String, dynamic>? userData;
  final ValueChanged<Map<String, dynamic>>? onFormDataChanged;
  const ThemeAmourCard({
    Key? key,
    required this.product,
    this.expert,
    this.userData,
    this.onFormDataChanged,
  }) : super(key: key);

  @override
  State<ThemeAmourCard> createState() => _ThemeAmourCardState();
}

class _ThemeAmourCardState extends State<ThemeAmourCard> {
  final List<String> selectedThemes = [];
  final int maxThemeSelections = 3;

  // Controllers for form fields
  final TextEditingController _prenomController = TextEditingController();
  final TextEditingController _dateNaissanceController =
      TextEditingController();
  final TextEditingController _heureNaissanceController =
      TextEditingController();
  final TextEditingController _lieuNaissanceController =
      TextEditingController();
  String _selectedGenre = 'Homme';

  String? _selectedSituation;
  String? _selectedAttente;
  String? _selectedPersonne;

  @override
  void initState() {
    super.initState();
    _populateFieldsFromUserData();
  }

  void _populateFieldsFromUserData() {
    if (widget.userData != null) {
      print('userData: ${widget.userData}');
      final userData = widget.userData!;
      _prenomController.text = userData['prenom'] ?? '';
      if (userData['dateNaissance'] != null) {
        try {
          DateTime birthDate = DateTime.parse(userData['dateNaissance']);
          _dateNaissanceController.text =
              '${birthDate.day.toString().padLeft(2, '0')}/${birthDate.month.toString().padLeft(2, '0')}/${birthDate.year}';
        } catch (e) {}
      }
      if (userData['heureNaissance'] != null) {
        _heureNaissanceController.text = userData['heureNaissance'];
      }
    }
    if (selectedThemes.isEmpty) {
      selectedThemes.addAll(['Soleil', 'Lune', 'Vénus']);
    }
  }

  @override
  void dispose() {
    _prenomController.dispose();
    _dateNaissanceController.dispose();
    _heureNaissanceController.dispose();
    _lieuNaissanceController.dispose();
    super.dispose();
  }

  void _notifyFormDataChanged() {
    if (widget.onFormDataChanged != null) {
      final formData = {
        'prenom': _prenomController.text,
        'genre': _selectedGenre,
        'dateNaissance': _dateNaissanceController.text,
        'situation': _selectedSituation,
        'attente': _selectedAttente,
        'personne': _selectedPersonne,
      };
      widget.onFormDataChanged!(formData);
    }
  }

  @override
  Widget build(BuildContext context) {
    Color cardBackgroundColor = Colors.white;
    if (widget.expert?.backgroundColor != null) {
      try {
        cardBackgroundColor = Color(
            int.parse(widget.expert!.backgroundColor!.replaceAll('#', '0xFF')));
      } catch (e) {
        cardBackgroundColor = Colors.white;
      }
    }

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: cardBackgroundColor,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            ),
            child: Image.asset(
              widget.product.photo ?? 'https://via.placeholder.com/600x400',
              height: 300,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20.0),
            decoration: BoxDecoration(
              color: cardBackgroundColor,
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(20),
                bottomRight: Radius.circular(20),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  'THÈME AMOUR',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                    letterSpacing: 1.2,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Préparé par : ${widget.expert?.nom ?? 'Expert'}',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.black54,
                  ),
                ),
                SizedBox(height: 16),
                _buildAmourQuestionsSection(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAmourQuestionsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Réponds à ces questions pour personnaliser ton thème",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.black,
            fontSize: 16,
            decoration: TextDecoration.underline,
          ),
        ),
        SizedBox(height: 18),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextFormField(
              controller: _prenomController,
              style: TextStyle(color: Colors.black),
              decoration: InputDecoration(
                labelText: 'Prénom *',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                filled: true,
                fillColor: Colors.white,
              ),
            ),
            SizedBox(height: 12),
            DropdownButtonFormField<String>(
              value: _selectedGenre,
              style: TextStyle(color: Colors.black),
              dropdownColor: Colors.white,
              decoration: InputDecoration(
                labelText: 'Genre *',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                filled: true,
                fillColor: Colors.white,
              ),
              items: ['Homme', 'Femme'].map((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(value, style: TextStyle(color: Colors.black)),
                );
              }).toList(),
              selectedItemBuilder: (BuildContext context) {
                return ['Homme', 'Femme'].map((String value) {
                  return Text(value, style: TextStyle(color: Colors.black));
                }).toList();
              },
              onChanged: (String? newValue) {
                _selectedGenre = newValue!;
                _notifyFormDataChanged();
              },
            ),
            SizedBox(height: 12),
            TextFormField(
              controller: _dateNaissanceController,
              style: TextStyle(color: Colors.black),
              decoration: InputDecoration(
                labelText: 'Date de naissance *',
                hintText: 'dd/mm/yyyy',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                filled: true,
                fillColor: Colors.white,
                suffixIcon: Icon(Icons.calendar_today),
              ),
              readOnly: true,
              onTap: () async {
                DateTime initialDate = DateTime.now();
                // Try to parse the current value if present
                if (_dateNaissanceController.text.isNotEmpty) {
                  try {
                    final parts = _dateNaissanceController.text.split('/');
                    if (parts.length == 3) {
                      initialDate = DateTime(
                        int.parse(parts[2]),
                        int.parse(parts[1]),
                        int.parse(parts[0]),
                      );
                    }
                  } catch (_) {}
                }
                final DateTime? picked = await showDatePicker(
                  context: context,
                  initialDate: initialDate,
                  firstDate: DateTime(1900),
                  lastDate: DateTime.now(),
                );
                if (picked != null) {
                  _dateNaissanceController.text =
                      '${picked.day.toString().padLeft(2, '0')}/${picked.month.toString().padLeft(2, '0')}/${picked.year}';
                  setState(() {}); // Update UI if needed
                }
              },
            ),
          ],
        ),
        SizedBox(height: 18),
        // Situation amoureuse
        Text('Situation amoureuse *',
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            RadioListTile(
              title: Text('Célibataire',
                  style: TextStyle(color: Colors.black, fontSize: 14)),
              value: 'Célibataire',
              groupValue: _selectedSituation,
              onChanged: (val) {
                setState(() {
                  _selectedSituation = val;
                });
              },
              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            RadioListTile(
              title: Text('En Couple',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 14,
                  )),
              value: 'En Couple',
              groupValue: _selectedSituation,
              onChanged: (val) {
                setState(() {
                  _selectedSituation = val;
                });
              },
            ),
            RadioListTile(
              title: Text('Situation Compliqué',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 14,
                  )),
              value: 'Situation Compliqué',
              groupValue: _selectedSituation,
              onChanged: (val) {
                setState(() {
                  _selectedSituation = val;
                });
              },
            ),
          ],
        ),
        SizedBox(height: 18),
        // Qu’attends-tu de l’amour ?
        Text("Qu'attends-tu de l'amour ? *",
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),
        Column(
          children: [
            RadioListTile(
              title: Text('Une passion brûlante',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 14,
                  )),
              value: 'une passion brûlante',
              groupValue: _selectedAttente,
              onChanged: (val) {
                setState(() {
                  _selectedAttente = val;
                });
              },
            ),
            RadioListTile(
              title: Text('une stabilité rassurante',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 14,
                  )),
              value: 'une stabilité rassurante',
              groupValue: _selectedAttente,
              onChanged: (val) {
                setState(() {
                  _selectedAttente = val;
                });
              },
            ),
            RadioListTile(
              title: Text('une guérison après une blessure',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 14,
                  )),
              value: 'une guérison après une blessure',
              groupValue: _selectedAttente,
              onChanged: (val) {
                setState(() {
                  _selectedAttente = val;
                });
              },
            ),
          ],
        ),
        SizedBox(height: 18),
        // As-tu une personne en tête ?
        Text("As-tu une personne en tête ? *",
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),
        Column(
          children: [
            RadioListTile(
              title: Text('Un amour passé',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 14,
                  )),
              value: 'Un amour passé',
              groupValue: _selectedPersonne,
              onChanged: (val) {
                setState(() {
                  _selectedPersonne = val;
                });
              },
            ),
            RadioListTile(
              title: Text('Un amour présent',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 14,
                  )),
              value: 'Un amour présent',
              groupValue: _selectedPersonne,
              onChanged: (val) {
                setState(() {
                  _selectedPersonne = val;
                });
              },
            ),
            RadioListTile(
              title: Text('un idéal que tu espères rencontrer',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 14,
                  )),
              value: 'un idéal que tu espères rencontrer',
              groupValue: _selectedPersonne,
              onChanged: (val) {
                setState(() {
                  _selectedPersonne = val;
                });
              },
            ),
          ],
        ),
      ],
    );
  }
}

// Horoscope Hebdomadaire card
class HoroscopeHebdoCard extends StatefulWidget {
  final Produit product;
  final Expert? expert;
  final Map<String, dynamic>? userData;
  final ValueChanged<Map<String, dynamic>>? onFormDataChanged;
  final ValueChanged<List<String>>? onThemematiquesChanged;
  const HoroscopeHebdoCard({
    Key? key,
    required this.product,
    this.expert,
    this.userData,
    this.onFormDataChanged,
    this.onThemematiquesChanged,
  }) : super(key: key);

  @override
  State<HoroscopeHebdoCard> createState() => _HoroscopeHebdoCardState();
}

class _HoroscopeHebdoCardState extends State<HoroscopeHebdoCard> {
  final TextEditingController _prenomController = TextEditingController();
  final TextEditingController _dateNaissanceController =
      TextEditingController();

  String _selectedGenre = 'Homme';
  final List<String> _selectedThematiques = [];

  @override
  void initState() {
    super.initState();
    _populateFieldsFromUserData();
  }

  void _populateFieldsFromUserData() {
    if (widget.userData != null) {
      final userData = widget.userData!;
      _prenomController.text = userData['prenom'] ?? '';
      _selectedGenre = userData['genre'] ?? 'Homme';

      if (userData['dateNaissance'] != null) {
        try {
          DateTime birthDate = DateTime.parse(userData['dateNaissance']);
          _dateNaissanceController.text =
              '${birthDate.day.toString().padLeft(2, '0')}/${birthDate.month.toString().padLeft(2, '0')}/${birthDate.year}';
        } catch (e) {}
      }
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _notifyFormDataChanged();
      _notifyThemematiquesChanged();
    });
  }

  @override
  void dispose() {
    _prenomController.dispose();
    _dateNaissanceController.dispose();

    super.dispose();
  }

  void _notifyFormDataChanged() {
    if (widget.onFormDataChanged != null) {
      final formData = {
        'prenom': _prenomController.text,
        'genre': _selectedGenre,
        'dateNaissance': _dateNaissanceController.text,
      };
      widget.onFormDataChanged!(formData);
    }
  }

  void _notifyThemematiquesChanged() {
    if (widget.onThemematiquesChanged != null) {
      widget.onThemematiquesChanged!(_selectedThematiques);
    }
  }

  @override
  Widget build(BuildContext context) {
    Color cardBackgroundColor = Colors.white;
    if (widget.expert?.backgroundColor != null) {
      try {
        cardBackgroundColor = Color(
            int.parse(widget.expert!.backgroundColor!.replaceAll('#', '0xFF')));
      } catch (e) {
        cardBackgroundColor = Colors.white;
      }
    }

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: cardBackgroundColor,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            ),
            child: Image.asset(
              widget.product.photo ?? 'https://via.placeholder.com/600x400',
              height: 300,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20.0),
            decoration: BoxDecoration(
              color: cardBackgroundColor,
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(20),
                bottomRight: Radius.circular(20),
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Ton horoscope de la semaine',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                    letterSpacing: 1.2,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Préparé par : ${widget.expert?.nom ?? 'Expert'}',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.black54,
                  ),
                ),
                SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Prix: ${widget.product.prix / 100}€',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                        decoration: widget.product.promo == 'OUI'
                            ? TextDecoration.lineThrough
                            : null,
                        decorationColor: Colors.black,
                      ),
                    ),
                    if (widget.product.promo == 'OUI' &&
                        widget.product.prixPromo != null) ...[
                      SizedBox(width: 8),
                      Text(
                        '${widget.product.prixPromo! / 100}€',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.green,
                        ),
                      ),
                    ],
                    if (widget.product.promo == 'OUI') ...[
                      SizedBox(width: 8),
                      Container(
                        padding:
                            EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.green,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          'Promo',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 16),
                _buildComptabiliteQuestionsSection(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildComptabiliteQuestionsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Réponds à ces questions pour plus de précision",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.black,
            fontSize: 16,
            decoration: TextDecoration.underline,
            decorationColor: Colors.black,
          ),
        ),
        SizedBox(height: 18),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextFormField(
              controller: _prenomController,
              style: TextStyle(color: Colors.black),
              decoration: InputDecoration(
                labelText: 'Prénom *',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                filled: true,
                fillColor: Colors.white,
              ),
            ),
            SizedBox(height: 12),
            DropdownButtonFormField<String>(
              value: _selectedGenre,
              style: TextStyle(color: Colors.black),
              dropdownColor: Colors.white,
              decoration: InputDecoration(
                labelText: 'Genre *',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                filled: true,
                fillColor: Colors.white,
              ),
              items: ['Homme', 'Femme'].map((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(value, style: TextStyle(color: Colors.black)),
                );
              }).toList(),
              selectedItemBuilder: (BuildContext context) {
                return ['Homme', 'Femme'].map((String value) {
                  return Text(value, style: TextStyle(color: Colors.black));
                }).toList();
              },
              onChanged: (String? newValue) {
                _selectedGenre = newValue!;
                _notifyFormDataChanged();
              },
            ),
            SizedBox(height: 12),
            TextFormField(
              controller: _dateNaissanceController,
              style: TextStyle(color: Colors.black),
              decoration: InputDecoration(
                labelText: 'Date de naissance *',
                hintText: 'dd/mm/yyyy',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                filled: true,
                fillColor: Colors.white,
                suffixIcon: Icon(Icons.calendar_today),
              ),
              readOnly: true,
              onTap: () async {
                DateTime initialDate = DateTime.now();
                if (_dateNaissanceController.text.isNotEmpty) {
                  try {
                    final parts = _dateNaissanceController.text.split('/');
                    if (parts.length == 3) {
                      initialDate = DateTime(
                        int.parse(parts[2]),
                        int.parse(parts[1]),
                        int.parse(parts[0]),
                      );
                    }
                  } catch (_) {}
                }
                final DateTime? picked = await showDatePicker(
                  context: context,
                  initialDate: initialDate,
                  firstDate: DateTime(1900),
                  lastDate: DateTime.now(),
                );
                if (picked != null) {
                  _dateNaissanceController.text =
                      '${picked.day.toString().padLeft(2, '0')}/${picked.month.toString().padLeft(2, '0')}/${picked.year}';
                  setState(() {
                    _dateNaissanceController.text =
                        '${picked.day.toString().padLeft(2, '0')}/${picked.month.toString().padLeft(2, '0')}/${picked.year}';
                  });
                }
              },
            ),
            SizedBox(height: 18),
            Text(
              'Choisis les 3 thématiques qui t’intéressent *',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.black,
                fontSize: 15,
              ),
            ),
            SizedBox(height: 10),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: _thematiques.map((thematique) {
                final isSelected =
                    _selectedThematiques.contains(thematique.label);

                return GestureDetector(
                  onTap: () {
                    setState(() {
                      if (isSelected) {
                        _selectedThematiques.remove(thematique.label);
                        _notifyThemematiquesChanged();
                      } else if (_selectedThematiques.length < 3) {
                        _selectedThematiques.add(thematique.label);
                        _notifyThemematiquesChanged();
                      }
                    });
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 10),
                    decoration: BoxDecoration(
                      gradient: thematique.gradient,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: isSelected ? Colors.white : Colors.transparent,
                        width: 1.5,
                      ),
                      boxShadow: [
                        if (isSelected)
                          BoxShadow(
                            color: Colors.black26,
                            blurRadius: 4,
                            offset: Offset(0, 2),
                          ),
                      ],
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Custom checkbox replacement
                        Container(
                          width: 20,
                          height: 20,
                          decoration: BoxDecoration(
                            color:
                                isSelected ? Colors.white : Colors.transparent,
                            border: Border.all(color: Colors.white, width: 1.5),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: isSelected
                              ? Icon(Icons.check, size: 16, color: Colors.red)
                              : null,
                        ),
                        const SizedBox(width: 8),
                        Flexible(
                          child: Text(
                            '${thematique.icon} ${thematique.label}',
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                              fontSize: 13,
                              shadows: [
                                Shadow(color: Colors.black26, blurRadius: 2),
                              ],
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            )
          ],
        ),
        SizedBox(height: 18),
      ],
    );
  }
}

final List<_Thematique> _thematiques = [
  _Thematique(
    label: 'Vie amoureuse & relations',
    icon: '❤️',
    gradient: LinearGradient(
      colors: [
        Color(0xFF667eea),
        Color(0xFF764ba2),
      ],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
  ),
  _Thematique(
    label: 'Carrière & ambitions',
    icon: '🚀',
    gradient: LinearGradient(
      colors: [
        Color(0xFFD83F87),
        Color(0xFF430120),
        Color(0xFF82043f),
      ],
      begin: Alignment.centerLeft,
      end: Alignment.centerRight,
    ),
  ),
  _Thematique(
    label: 'Argent & stabilité financière',
    icon: '💰',
    gradient: LinearGradient(
      colors: [
        Color(0xFFD83F87),
        Color(0xFF430120),
        Color(0xFF82043f),
      ],
      begin: Alignment.centerLeft,
      end: Alignment.centerRight,
    ),
  ),
  _Thematique(
    label: 'Bien-être émotionnel & équilibre personnel',
    icon: '🧘',
    gradient: LinearGradient(
      colors: [
        Color(0xFF667eea),
        Color(0xFF764ba2),
      ],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
  ),
  _Thematique(
    label: 'Projets & décisions à venir',
    icon: '🗂️',
    gradient: LinearGradient(
      colors: [
        Color(0xFFD83F87),
        Color(0xFF430120),
        Color(0xFF82043f),
      ],
      begin: Alignment.centerLeft,
      end: Alignment.centerRight,
    ),
  ),
];

class _Thematique {
  final String label;
  final String icon;
  final Gradient gradient;

  _Thematique({
    required this.label,
    required this.icon,
    required this.gradient,
  });
}

// Base class for all product personalization cards
class BaseProductCard extends StatelessWidget {
  final Produit product;
  final Expert? expert;

  const BaseProductCard({
    Key? key,
    required this.product,
    this.expert,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset(
                product.photo ?? 'https://via.placeholder.com/80',
                height: 80,
                width: 80,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.type ?? 'Produit',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Prix: ${(product.promo == 'OUI' && product.prixPromo != null) ? "${product.prixPromo! / 100}€" : "${product.prix / 100}€"}',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.black87,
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

// Theme Astral specialized card with Elsa's portrait
class ThemeAstralCard extends StatefulWidget {
  final Produit product;
  final Expert expert;
  final Map<String, dynamic>? userData;
  final Function(Map<String, dynamic>)? onFormDataChanged;
  final Function(List<String>)? onThemesChanged;

  const ThemeAstralCard({
    Key? key,
    required this.product,
    required this.expert,
    this.userData,
    this.onFormDataChanged,
    this.onThemesChanged,
  }) : super(key: key);

  @override
  State<ThemeAstralCard> createState() => _ThemeAstralCardState();
}

class _ThemeAstralCardState extends State<ThemeAstralCard> {
  final List<String> selectedThemes = [];
  final int maxThemeSelections = 3;

  // Controllers for form fields
  final TextEditingController _prenomController = TextEditingController();
  final TextEditingController _dateNaissanceController =
      TextEditingController();
  final TextEditingController _heureNaissanceController =
      TextEditingController();
  final TextEditingController _lieuNaissanceController =
      TextEditingController();
  String _selectedGenre = 'Homme';

  @override
  void initState() {
    super.initState();
    _populateFieldsFromUserData();
  }

  void _populateFieldsFromUserData() {
    if (widget.userData != null) {
      print('userData: ${widget.userData}');
      final userData = widget.userData!;

      // Auto-fill fields with user data
      _prenomController.text = userData['prenom'] ?? '';
      _selectedGenre = userData['genre'] ?? 'Homme';

      if (userData['dateNaissance'] != null) {
        try {
          DateTime birthDate = DateTime.parse(userData['dateNaissance']);
          _dateNaissanceController.text =
              '${birthDate.day.toString().padLeft(2, '0')}/${birthDate.month.toString().padLeft(2, '0')}/${birthDate.year}';
          _heureNaissanceController.text =
              birthDate.hour.toString().padLeft(2, '0') +
                  ':' +
                  birthDate.minute.toString().padLeft(2, '0');
        } catch (e) {
          print('Error parsing birth date: $e');
        }
      }
    }

    // Set default themes: Soleil, Lune, Venus
    if (selectedThemes.isEmpty) {
      selectedThemes.addAll(['Soleil', 'Lune', 'Vénus']);
    }

    // Defer callback notification until after build phase
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _notifyFormDataChanged();
      _notifyThemesChanged();
    });
  }

  void _notifyFormDataChanged() {
    if (widget.onFormDataChanged != null) {
      final formData = {
        'prenom': _prenomController.text,
        'genre': _selectedGenre,
        'dateNaissance': _dateNaissanceController.text,
        'heureNaissance': _heureNaissanceController.text,
        'lieuNaissance': _lieuNaissanceController.text,
      };
      widget.onFormDataChanged!(formData);
    }
  }

  void _notifyThemesChanged() {
    if (widget.onThemesChanged != null) {
      widget.onThemesChanged!(selectedThemes);
    }
  }

  // Public method to get current form data
  Map<String, dynamic> getFormData() {
    return {
      'prenom': _prenomController.text,
      'genre': _selectedGenre,
      'dateNaissance': _dateNaissanceController.text,
      'heureNaissance': _heureNaissanceController.text,
      'lieuNaissance': _lieuNaissanceController.text,
    };
  }

  // Public method to get selected themes
  List<String> getSelectedThemes() {
    return List<String>.from(selectedThemes);
  }

  @override
  void dispose() {
    _prenomController.dispose();
    _dateNaissanceController.dispose();
    _heureNaissanceController.dispose();
    _lieuNaissanceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Color cardBackgroundColor = _getExpertBackgroundColor();

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: cardBackgroundColor,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Expert image with elegant styling
          ClipRRect(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            ),
            child: Image.asset(
              widget.product.photo ?? 'https://via.placeholder.com/600x400',
              height: 300,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          // Title and description section with form fields
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20.0),
            decoration: BoxDecoration(
              color: cardBackgroundColor,
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(20),
                bottomRight: Radius.circular(20),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  'THÈME ASTRAL',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                    letterSpacing: 1.2,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Préparé par : ${widget.expert.nom}',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.black54,
                  ),
                ),
                SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Prix: ${widget.product.prix / 100}€',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                        decoration: widget.product.promo == 'OUI'
                            ? TextDecoration.lineThrough
                            : null,
                        decorationColor: Colors.black,
                      ),
                    ),
                    if (widget.product.promo == 'OUI' &&
                        widget.product.prixPromo != null) ...[
                      SizedBox(width: 8),
                      Text(
                        '${widget.product.prixPromo! / 100}€',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.green,
                        ),
                      ),
                    ],
                    if (widget.product.promo == 'OUI') ...[
                      SizedBox(width: 8),
                      Container(
                        padding:
                            EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.green,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          'Promo',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
                SizedBox(height: 12),
                Text(
                  'Je prépare pour vous la lecture de votre thème astral, avec la possibilité de choisir jusqu\'à trois thématiques spécifiques que vous aimeriez explorer.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.black54,
                    height: 1.4,
                  ),
                ),
                SizedBox(height: 24),

                // Form fields for personal information
                _buildThemeSelectionSection(),
                SizedBox(height: 24),

                // Theme selection section
                _buildPersonalInfoSection(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Color _getExpertBackgroundColor() {
    if (widget.expert.backgroundColor != null) {
      try {
        return Color(
            int.parse(widget.expert.backgroundColor!.replaceAll('#', '0xFF')));
      } catch (e) {
        return Colors.white;
      }
    }
    return Colors.white;
  }

  Widget _buildPersonalInfoSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Pour qui voulez-vous que je prépare ce thème astral?',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        SizedBox(height: 16),
        TextFormField(
          controller: _prenomController,
          style: TextStyle(color: Colors.black),
          decoration: InputDecoration(
            labelText: 'Prénom *',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            filled: true,
            fillColor: Colors.white.withOpacity(0.8),
          ),
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Veuillez entrer votre prénom';
            }
            return null;
          },
          onChanged: (value) => _notifyFormDataChanged(),
        ),
        SizedBox(height: 16),
        DropdownButtonFormField<String>(
          value: _selectedGenre,
          style: TextStyle(color: Colors.black),
          dropdownColor: Colors.white,
          decoration: InputDecoration(
            labelText: 'Genre',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            filled: true,
            fillColor: Colors.white,
          ),
          items: ['Homme', 'Femme'].map((String value) {
            return DropdownMenuItem<String>(
              value: value,
              child: Text(value, style: TextStyle(color: Colors.black)),
            );
          }).toList(),
          selectedItemBuilder: (BuildContext context) {
            return ['Homme', 'Femme'].map((String value) {
              return Text(value, style: TextStyle(color: Colors.black));
            }).toList();
          },
          onChanged: (String? newValue) {
            if (newValue != null) {
              setState(() {
                _selectedGenre = newValue;
              });
              _notifyFormDataChanged();
            }
          },
        ),
        SizedBox(height: 16),
        TextFormField(
          controller: _dateNaissanceController,
          style: TextStyle(color: Colors.black),
          decoration: InputDecoration(
            labelText: 'Date de naissance',
            hintText: 'dd/mm/yyyy',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            filled: true,
            fillColor: Colors.white.withOpacity(0.8),
            suffixIcon: Icon(Icons.calendar_today),
          ),
          readOnly: true,
          onTap: () async {
            DateTime initialDate = DateTime.now();
            // Try to parse the current value if present
            if (_dateNaissanceController.text.isNotEmpty) {
              try {
                final parts = _dateNaissanceController.text.split('/');
                if (parts.length == 3) {
                  initialDate = DateTime(
                    int.parse(parts[2]),
                    int.parse(parts[1]),
                    int.parse(parts[0]),
                  );
                }
              } catch (_) {}
            }
            final DateTime? picked = await showDatePicker(
              context: context,
              initialDate: initialDate,
              firstDate: DateTime(1900),
              lastDate: DateTime.now(),
            );
            if (picked != null) {
              _dateNaissanceController.text =
                  '${picked.day.toString().padLeft(2, '0')}/${picked.month.toString().padLeft(2, '0')}/${picked.year}';
              setState(() {}); // Update UI if needed
            }
          },
        ),
        SizedBox(height: 16),
        TextFormField(
          controller: _heureNaissanceController,
          style: TextStyle(color: Colors.black),
          decoration: InputDecoration(
            labelText: 'Heure de naissance',
            hintText: '10:00',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            filled: true,
            fillColor: Colors.white.withOpacity(0.8),
            suffixIcon: Icon(Icons.access_time),
          ),
          onChanged: (value) => _notifyFormDataChanged(),
          onTap: () async {
            // Show time picker
            final TimeOfDay? picked = await showTimePicker(
              context: context,
              initialTime: TimeOfDay.now(),
            );

            if (picked != null) {
              _heureNaissanceController.text =
                  '${picked.hour.toString().padLeft(2, '0')}:${picked.minute.toString().padLeft(2, '0')}';
              _notifyFormDataChanged();
            }
          },
        ),
        SizedBox(height: 16),
        TextFormField(
          controller: _lieuNaissanceController,
          style: TextStyle(color: Colors.black),
          decoration: InputDecoration(
            labelText: 'Lieu de naissance',
            hintText: 'Nice, France',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            filled: true,
            fillColor: Colors.white.withOpacity(0.8),
            suffixIcon: Icon(Icons.location_on),
          ),
          onChanged: (value) => _notifyFormDataChanged(),
        ),
      ],
    );
  }

  Widget _buildThemeSelectionSection() {
    return Container(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Choix des 3 thèmes de la lecture:',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          SizedBox(height: 12),
          Text(
            'Pour commencer votre lecture de futur proche, je vous invite à choisir trois thématiques qui vous intéressent le plus',
            style: TextStyle(
              fontSize: 14,
              color: Colors.black87,
            ),
          ),
          SizedBox(height: 16),
          ..._buildThemeChoices(),
        ],
      ),
    );
  }

  List<Widget> _buildThemeChoices() {
    final themes = [
      {
        'title': 'Soleil',
        'description':
            'Position et signe, symbolisant l\'ego, la vitalité et l\'identité de la personne.'
      },
      {
        'title': 'Lune',
        'description':
            'Émotions et monde intérieur, la façon de réagir émotionnellement.'
      },
      {
        'title': 'Maison IV (Famille et foyer)',
        'description': 'Les racines, le foyer familial et les parents.'
      },
      {
        'title': 'Maison VI (Santé et travail)',
        'description': 'Habitudes de travail, santé quotidienne.'
      },
      {
        'title': 'Noeud Nord',
        'description': 'But de vie et le chemin de croissance.'
      },
      {
        'title': 'Noeud Sud',
        'description': 'Habitudes karmiques et zones de confort.'
      },
      {
        'title': 'Vénus',
        'description': 'Amour, relations affectives, beauté et goûts.'
      },
      {
        'title': 'Uranus',
        'description': 'Changement, innovation et indépendance.'
      },
      {
        'title': 'Chiron',
        'description': 'Blessure profonde et processus de guérison.'
      },
      {
        'title': 'Points de tension',
        'description':
            'Aspects conflictuels, représentant des défis ou épreuves.'
      },
    ];

    return themes.map((theme) {
      final title = theme['title']!;
      final description = theme['description']!;
      final isSelected = selectedThemes.contains(title);

      return CheckboxListTile(
        contentPadding: EdgeInsets.zero,
        controlAffinity: ListTileControlAffinity.leading,
        fillColor: MaterialStateProperty.all(Colors.white),
        title: Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: '$title: ',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              TextSpan(
                text: description,
                style: TextStyle(
                  color: Colors.black87,
                ),
              ),
            ],
          ),
        ),
        value: isSelected,
        onChanged: selectedThemes.length >= maxThemeSelections && !isSelected
            ? null
            : (bool? value) {
                setState(() {
                  if (value == true) {
                    if (!selectedThemes.contains(title)) {
                      selectedThemes.add(title);
                    }
                  } else {
                    selectedThemes.remove(title);
                  }
                });
                _notifyThemesChanged();
              },
      );
    }).toList();
  }
}

// Futur Proche card
class FuturProcheCard extends StatefulWidget {
  final Produit product;
  final Expert? expert;
  final Map<String, dynamic>? userData;
  final ValueChanged<Map<String, dynamic>>? onFormDataChanged;
  final ValueChanged<List<String>>? onThemesChanged;

  const FuturProcheCard({
    Key? key,
    required this.product,
    this.expert,
    this.userData,
    this.onFormDataChanged,
    this.onThemesChanged,
  }) : super(key: key);

  @override
  State<FuturProcheCard> createState() => _FuturProcheCardState();
}

class _FuturProcheCardState extends State<FuturProcheCard> {
  final List<String> selectedThemes = [];
  final int maxThemeSelections = 3;

  // Controllers for form fields
  final TextEditingController _prenomController = TextEditingController();
  final TextEditingController _dateNaissanceController =
      TextEditingController();
  final TextEditingController _heureNaissanceController =
      TextEditingController();
  final TextEditingController _lieuNaissanceController =
      TextEditingController();
  String _selectedGenre = 'Homme';

  @override
  void initState() {
    super.initState();
    _populateFieldsFromUserData();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _notifyFormDataChanged();
      _notifyThemesChanged();
    });
  }

  void _populateFieldsFromUserData() {
    if (widget.userData != null) {
      final userData = widget.userData!;

      // Auto-fill fields with user data
      _prenomController.text = userData['prenom'] ?? '';
      _selectedGenre = userData['genre'] ?? 'Homme';

      // Format birth date if available
      if (userData['dateNaissance'] != null) {
        try {
          DateTime birthDate = DateTime.parse(userData['dateNaissance']);
          _dateNaissanceController.text =
              '${birthDate.day.toString().padLeft(2, '0')}/${birthDate.month.toString().padLeft(2, '0')}/${birthDate.year}';
          _heureNaissanceController.text =
              birthDate.hour.toString().padLeft(2, '0') +
                  ':' +
                  birthDate.minute.toString().padLeft(2, '0');
        } catch (e) {
          print('Error parsing birth date: $e');
        }
      }
    }

    // Set default themes: Soleil, Lune, Venus
    if (selectedThemes.isEmpty) {
      selectedThemes.addAll(['Soleil', 'Lune', 'Vénus']);
    }

    // Defer callback notification until after build phase
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _notifyFormDataChanged();
      _notifyThemesChanged();
    });
  }

  void _notifyFormDataChanged() {
    if (widget.onFormDataChanged != null) {
      final formData = {
        'prenom': _prenomController.text,
        'genre': _selectedGenre,
        'dateNaissance': _dateNaissanceController.text,
        'heureNaissance': _heureNaissanceController.text,
        'lieuNaissance': _lieuNaissanceController.text,
      };
      widget.onFormDataChanged!(formData);
    }
  }

  void _notifyThemesChanged() {
    if (widget.onThemesChanged != null) {
      widget.onThemesChanged!(selectedThemes);
    }
  }

  // Public method to get current form data
  Map<String, dynamic> getFormData() {
    return {
      'prenom': _prenomController.text,
      'genre': _selectedGenre,
      'dateNaissance': _dateNaissanceController.text,
      'heureNaissance': _heureNaissanceController.text,
      'lieuNaissance': _lieuNaissanceController.text,
    };
  }

  // Public method to get selected themes
  List<String> getSelectedThemes() {
    return List<String>.from(selectedThemes);
  }

  @override
  void dispose() {
    _prenomController.dispose();
    _dateNaissanceController.dispose();
    _heureNaissanceController.dispose();
    _lieuNaissanceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Use expert's background color
    Color cardBackgroundColor = Colors.white;
    if (widget.expert?.backgroundColor != null) {
      try {
        cardBackgroundColor = Color(
            int.parse(widget.expert!.backgroundColor!.replaceAll('#', '0xFF')));
      } catch (e) {
        cardBackgroundColor = Colors.white; // Fallback
      }
    }

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: cardBackgroundColor,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Expert image with elegant styling
          ClipRRect(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                // Background image - Use product's photo as primary background
                Image.asset(
                  widget.product.photo ?? 'https://via.placeholder.com/600x400',
                  height: 300,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
                // Overlay with gradient for better text readability
                Container(
                  height: 300,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        Colors.black.withOpacity(0.3),
                        Colors.black.withOpacity(0.6),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Title and description section with form fields
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  'FUTUR PROCHE',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                    letterSpacing: 1.2,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Préparé par : ${widget.expert?.nom ?? 'Expert'}',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.black54,
                  ),
                ),
                SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Prix: ${widget.product.prix / 100}€',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                        decoration: widget.product.promo == 'OUI'
                            ? TextDecoration.lineThrough
                            : null,
                        decorationColor: Colors.black,
                      ),
                    ),
                    if (widget.product.promo == 'OUI' &&
                        widget.product.prixPromo != null) ...[
                      SizedBox(width: 8),
                      Text(
                        '${widget.product.prixPromo! / 100}€',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.green,
                        ),
                      ),
                    ],
                    if (widget.product.promo == 'OUI') ...[
                      SizedBox(width: 8),
                      Container(
                        padding:
                            EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.green,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          'Promo',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),

                SizedBox(height: 24),

                // Form fields for personal information
                _buildThemeSelectionSection(),
                SizedBox(height: 24),

                // Theme selection section
                _buildPersonalInfoSection(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPersonalInfoSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Pour qui voulez-vous que je prépare ce thème',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        SizedBox(height: 16),
        TextFormField(
          controller: _prenomController,
          style: TextStyle(color: Colors.black),
          decoration: InputDecoration(
            labelText: 'Prénom *',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            filled: true,
            fillColor: Colors.white.withOpacity(0.8),
          ),
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Veuillez entrer votre prénom';
            }
            return null;
          },
          onChanged: (value) => _notifyFormDataChanged(),
        ),
        SizedBox(height: 16),
        DropdownButtonFormField<String>(
          value: _selectedGenre,
          style: TextStyle(color: Colors.black),
          dropdownColor: Colors.white,
          decoration: InputDecoration(
            labelText: 'Genre',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            filled: true,
            fillColor: Colors.white,
          ),
          items: ['Homme', 'Femme'].map((String value) {
            return DropdownMenuItem<String>(
              value: value,
              child: Text(value, style: TextStyle(color: Colors.black)),
            );
          }).toList(),
          selectedItemBuilder: (BuildContext context) {
            return ['Homme', 'Femme'].map((String value) {
              return Text(value, style: TextStyle(color: Colors.black));
            }).toList();
          },
          onChanged: (String? newValue) {
            if (newValue != null) {
              setState(() {
                _selectedGenre = newValue;
              });
              _notifyFormDataChanged();
            }
          },
        ),
        SizedBox(height: 16),
        TextFormField(
          controller: _dateNaissanceController,
          style: TextStyle(color: Colors.black),
          decoration: InputDecoration(
            labelText: 'Date de naissance',
            hintText: 'dd/mm/yyyy',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            filled: true,
            fillColor: Colors.white.withOpacity(0.8),
            suffixIcon: Icon(Icons.calendar_today),
          ),
          readOnly: true,
          onTap: () async {
            DateTime initialDate = DateTime.now();
            // Try to parse the current value if present
            if (_dateNaissanceController.text.isNotEmpty) {
              try {
                final parts = _dateNaissanceController.text.split('/');
                if (parts.length == 3) {
                  initialDate = DateTime(
                    int.parse(parts[2]),
                    int.parse(parts[1]),
                    int.parse(parts[0]),
                  );
                }
              } catch (_) {}
            }
            final DateTime? picked = await showDatePicker(
              context: context,
              initialDate: initialDate,
              firstDate: DateTime(1900),
              lastDate: DateTime.now(),
            );
            if (picked != null) {
              _dateNaissanceController.text =
                  '${picked.day.toString().padLeft(2, '0')}/${picked.month.toString().padLeft(2, '0')}/${picked.year}';
              setState(() {}); // Update UI if needed
            }
          },
        ),
        SizedBox(height: 16),
        TextFormField(
          controller: _heureNaissanceController,
          style: TextStyle(color: Colors.black),
          decoration: InputDecoration(
            labelText: 'Heure de naissance',
            hintText: '10:00',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            filled: true,
            fillColor: Colors.white.withOpacity(0.8),
            suffixIcon: Icon(Icons.access_time),
          ),
          onChanged: (value) => _notifyFormDataChanged(),
          onTap: () async {
            // Show time picker
            final TimeOfDay? picked = await showTimePicker(
              context: context,
              initialTime: TimeOfDay.now(),
            );

            if (picked != null) {
              _heureNaissanceController.text =
                  '${picked.hour.toString().padLeft(2, '0')}:${picked.minute.toString().padLeft(2, '0')}';
              _notifyFormDataChanged();
            }
          },
        ),
        SizedBox(height: 16),
        TextFormField(
          controller: _lieuNaissanceController,
          style: TextStyle(color: Colors.black),
          decoration: InputDecoration(
            labelText: 'Lieu de naissance',
            hintText: 'Nice, France',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            filled: true,
            fillColor: Colors.white.withOpacity(0.8),
            suffixIcon: Icon(Icons.location_on),
          ),
          onChanged: (value) => _notifyFormDataChanged(),
        ),
      ],
    );
  }

  Widget _buildThemeSelectionSection() {
    return Container(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Choix des 3 thèmes de la lecture:',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          SizedBox(height: 12),
          Text(
            'Pour commencer votre lecture de futur proche, je vous invite à choisir trois thématiques qui vous intéressent le plus',
            style: TextStyle(
              fontSize: 14,
              color: Colors.black87,
            ),
          ),
          SizedBox(height: 16),
          ..._buildThemeChoices(),
        ],
      ),
    );
  }

  List<Widget> _buildThemeChoices() {
    final themes = [
      {
        'title': 'Soleil',
        'description':
            'Position et signe, symbolisant l\'ego, la vitalité et l\'identité de la personne.'
      },
      {
        'title': 'Lune',
        'description':
            'Émotions et monde intérieur, la façon de réagir émotionnellement.'
      },
      {
        'title': 'Maison IV (Famille et foyer)',
        'description': 'Les racines, le foyer familial et les parents.'
      },
      {
        'title': 'Maison VI (Santé et travail)',
        'description': 'Habitudes de travail, santé quotidienne.'
      },
      {
        'title': 'Noeud Nord',
        'description': 'But de vie et le chemin de croissance.'
      },
      {
        'title': 'Noeud Sud',
        'description': 'Habitudes karmiques et zones de confort.'
      },
      {
        'title': 'Vénus',
        'description': 'Amour, relations affectives, beauté et goûts.'
      },
      {
        'title': 'Uranus',
        'description': 'Changement, innovation et indépendance.'
      },
      {
        'title': 'Chiron',
        'description': 'Blessure profonde et processus de guérison.'
      },
      {
        'title': 'Points de tension',
        'description':
            'Aspects conflictuels, représentant des défis ou épreuves.'
      },
    ];

    return themes.map((theme) {
      final title = theme['title']!;
      final description = theme['description']!;
      final isSelected = selectedThemes.contains(title);

      return CheckboxListTile(
        contentPadding: EdgeInsets.zero,
        controlAffinity: ListTileControlAffinity.leading,
        fillColor: MaterialStateProperty.all(Colors.white),
        title: Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: '$title: ',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              TextSpan(
                text: description,
                style: TextStyle(
                  color: Colors.black87,
                ),
              ),
            ],
          ),
        ),
        value: isSelected,
        onChanged: selectedThemes.length >= maxThemeSelections && !isSelected
            ? null
            : (bool? value) {
                setState(() {
                  if (value == true) {
                    if (!selectedThemes.contains(title)) {
                      selectedThemes.add(title);
                    }
                  } else {
                    selectedThemes.remove(title);
                  }
                });
                _notifyThemesChanged();
              },
      );
    }).toList();
  }
}

// Default card for any other product types
class DefaultProductCard extends StatelessWidget {
  final Produit product;
  final Expert? expert;
  final Map<String, dynamic>? userData;

  const DefaultProductCard({
    Key? key,
    required this.product,
    this.expert,
    this.userData,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BaseProductCard(product: product, expert: expert);
  }
}
