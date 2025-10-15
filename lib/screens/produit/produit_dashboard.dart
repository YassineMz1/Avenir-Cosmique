import 'package:avenir_cosmique_front/models/category_model/category.dart';
import 'package:avenir_cosmique_front/models/expert_model/expert.dart';
import 'package:flutter/material.dart';
import 'package:avenir_cosmique_front/models/produit_model/produit.dart';
import 'package:avenir_cosmique_front/services/produit_service.dart';
import 'package:avenir_cosmique_front/services/category_service.dart';
import 'package:avenir_cosmique_front/services/expert_service.dart';

class ProduitDashboard extends StatefulWidget {
  const ProduitDashboard({Key? key}) : super(key: key);

  @override
  State<ProduitDashboard> createState() => _ProduitDashboardState();
}

class _ProduitDashboardState extends State<ProduitDashboard> {
  List<Produit> produits = [];
  List<Produit> filteredProduits = [];
  bool isLoading = true;
  final TextEditingController _searchController = TextEditingController();

  bool _isLoading = false;
  List<Category> _categories = [];
  List<Expert> _experts = [];
  late TextEditingController _prixController;
  late TextEditingController _tokenController;
  late TextEditingController _typeController;
  late TextEditingController _prixPromoController;
  late TextEditingController _photoController;

  @override
  void initState() {
    super.initState();
    _loadProduits();
    _loadInitialData();
    _initializeControllers();
    _searchController.addListener(_filterProduits);
  }

  void _initializeControllers() {
    _prixController = TextEditingController();
    _tokenController = TextEditingController();
    _typeController = TextEditingController();
    _prixPromoController = TextEditingController();
    _photoController = TextEditingController();
  }

  void _filterProduits() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      filteredProduits = produits.where((produit) {
        return (produit.type?.toLowerCase().contains(query) ?? false) ||
            produit.voyant.any((v) => v.toLowerCase().contains(query)) ||
            produit.category.any((cat) => cat.toLowerCase().contains(query)) ||
            produit.modaliteAchat.toLowerCase().contains(query);
      }).toList();
    });
  }

  Future<void> _loadProduits() async {
    try {
      final fetchedProduits = await ProduitService.getAllProduits();
      setState(() {
        produits = fetchedProduits;
        filteredProduits = fetchedProduits;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error loading products: $e')),
      );
    }
  }

  Future<void> _loadInitialData() async {
    try {
      final categories = await CategoryService.getAllCategories();
      final experts = await ExpertService.getExperts();
      setState(() {
        _categories = categories;
        _experts = experts;
      });
    } catch (e) {
      print('Error loading initial data: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Liste des Produit de la plateforme',
            style: TextStyle(color: Colors.black, fontSize: 18)),
        backgroundColor: Colors.white,
        elevation: 1,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showProduitDialog(),
        backgroundColor: Colors.deepPurple,
        child: const Icon(Icons.add, color: Colors.white),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: TextField(
                    controller: _searchController,
                    style: const TextStyle(color: Colors.black),
                    decoration: InputDecoration(
                      labelText: 'Rechercher un produit',
                      labelStyle: const TextStyle(color: Colors.black),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      filled: true,
                      fillColor: Colors.white,
                    ),
                  ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: SingleChildScrollView(
                      child: DataTable(
                        headingRowColor:
                            MaterialStateProperty.all(Colors.grey[100]),
                        dataRowColor: MaterialStateProperty.all(Colors.white),
                        columns: const [
                          DataColumn(
                              label: Text('ID',
                                  style: TextStyle(
                                      color: Colors.black,
                                      fontWeight: FontWeight.bold))),
                          DataColumn(
                              label: Text('NAME',
                                  style: TextStyle(
                                      color: Colors.black,
                                      fontWeight: FontWeight.bold))),
                          DataColumn(
                              label: Text('CATEGORY',
                                  style: TextStyle(
                                      color: Colors.black,
                                      fontWeight: FontWeight.bold))),
                          DataColumn(
                              label: Text('TYPE',
                                  style: TextStyle(
                                      color: Colors.black,
                                      fontWeight: FontWeight.bold))),
                          DataColumn(
                              label: Text('PRICE',
                                  style: TextStyle(
                                      color: Colors.black,
                                      fontWeight: FontWeight.bold))),
                          DataColumn(
                              label: Text('TOKENS',
                                  style: TextStyle(
                                      color: Colors.black,
                                      fontWeight: FontWeight.bold))),
                          DataColumn(
                              label: Text('AI',
                                  style: TextStyle(
                                      color: Colors.black,
                                      fontWeight: FontWeight.bold))),
                          DataColumn(
                              label: Text('MODALITY',
                                  style: TextStyle(
                                      color: Colors.black,
                                      fontWeight: FontWeight.bold))),
                          DataColumn(
                              label: Text('ACTIONS',
                                  style: TextStyle(
                                      color: Colors.black,
                                      fontWeight: FontWeight.bold))),
                        ],
                        rows: filteredProduits
                            .map((produit) => DataRow(
                                  cells: [
                                    DataCell(Text('${produit.pId}',
                                        style: const TextStyle(
                                            color: Colors.black))),
                                    DataCell(Text(produit.voyant.join(', '),
                                        style: const TextStyle(
                                            color: Colors.black))),
                                    DataCell(Text(produit.category.join(', '),
                                        style: const TextStyle(
                                            color: Colors.black))),
                                    DataCell(Text(produit.type ?? '',
                                        style: const TextStyle(
                                            color: Colors.black))),
                                    DataCell(Text(
                                      '${(produit.prix / 100).toStringAsFixed(2)}€',
                                      style:
                                          const TextStyle(color: Colors.black),
                                    )),
                                    DataCell(Text('${produit.token ?? 0}',
                                        style: const TextStyle(
                                            color: Colors.black))),
                                    DataCell(Icon(Icons.check_box,
                                        color: Colors.green[400])),
                                    DataCell(Text(produit.modaliteAchat,
                                        style: const TextStyle(
                                            color: Colors.black))),
                                    DataCell(Row(
                                      children: [
                                        IconButton(
                                          icon: const Icon(Icons.edit,
                                              color: Colors.blue),
                                          onPressed: () => _showProduitDialog(
                                              produit: produit),
                                        ),
                                        IconButton(
                                          icon: const Icon(Icons.delete,
                                              color: Colors.red),
                                          onPressed: () =>
                                              _deleteProduit(produit),
                                        ),
                                      ],
                                    )),
                                  ],
                                ))
                            .toList(),
                      ),
                    ),
                  ),
                ),
              ],
            ),
    );
  }

  int? parseIntSafely(String value) {
    if (value.isEmpty) return null;
    
    final cleanValue = value.replaceAll(RegExp(r'[^0-9.]'), '');
    
    try {
      if (cleanValue.contains('.')) {
        final double doubleValue = double.parse(cleanValue);
        return (doubleValue * 100).round();
      }
      return int.parse(cleanValue);
    } catch (e) {
      return null;
    }
  }

  Future<void> _showProduitDialog({Produit? produit}) async {
    // Reset controllers with existing data or defaults
    _prixController.text = produit?.prix.toString() ?? '';
    _tokenController.text = produit?.token?.toString() ?? '0';
    _typeController.text = produit?.type ?? '';
    _prixPromoController.text = produit?.prixPromo?.toString() ?? '';
    _photoController.text = produit?.photo ?? '';

    // Initialize local variables for dropdown values
    String _modaliteAchat = produit?.modaliteAchat ?? 'Solde';
    String _category = produit?.category.isNotEmpty == true 
        ? produit!.category.first 
        : (_categories.isNotEmpty ? _categories.first.nom : '');
    String _voyant = produit?.voyant.isNotEmpty == true 
        ? produit!.voyant.first 
        : (_experts.isNotEmpty ? _experts.first.nom : '');
    String _promo = produit?.promo ?? 'NON';

    final _formKey = GlobalKey<FormState>();

    final result = await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        title: Text(
          produit == null ? 'Ajouter un produit' : 'Modifier le produit',
          style: const TextStyle(
            color: Colors.black,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        content: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Prix', style: TextStyle(color: Colors.black)),
                const SizedBox(height: 4),
                TextFormField(
                  controller: _prixController,
                  style: const TextStyle(color: Colors.black),
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    hintText: 'Prix en centimes',
                    hintStyle:
                        TextStyle(color: Color.fromARGB(255, 62, 60, 60)),
                    labelStyle: TextStyle(color: Colors.black),
                    filled: true,
                    fillColor: Colors.white,
                  ),
                  keyboardType: TextInputType.number,
                  validator: (value) =>
                      value?.isEmpty ?? true ? 'Ce champ est requis' : null,
                ),
                const SizedBox(height: 16),
                const Text('Token', style: TextStyle(color: Colors.black)),
                const SizedBox(height: 4),
                TextFormField(
                  controller: _tokenController,
                  style: const TextStyle(color: Colors.black),
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    hintStyle:
                        TextStyle(color: Color.fromARGB(255, 62, 60, 60)),
                    labelStyle: TextStyle(color: Colors.black),
                    filled: true,
                    fillColor: Colors.white,
                  ),
                  keyboardType: TextInputType.number,
                ),
                const SizedBox(height: 16),
                const Text('Modalité d\'achats',
                    style: TextStyle(
                        color: Colors.black, fontWeight: FontWeight.w500)),
                const SizedBox(height: 4),
                DropdownButtonFormField<String>(
                  value: _modaliteAchat,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                  ),
                  items: ['Solde', 'Token', 'Hybrid']
                      .map((value) =>
                          DropdownMenuItem(value: value, child: Text(value)))
                      .toList(),
                  onChanged: (value) => _modaliteAchat = value ?? 'Solde',
                ),
                const SizedBox(height: 16),
                const Text('Category',
                    style: TextStyle(
                        color: Colors.black, fontWeight: FontWeight.w500)),
                const SizedBox(height: 4),
                DropdownButtonFormField<String>(
                  value: _category,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                  ),
                  items: _categories
                      .map((category) => DropdownMenuItem(
                          value: category.nom, child: Text(category.nom)))
                      .toList(),
                  onChanged: (value) =>
                      _category = value ?? _categories.first.nom,
                ),
                const SizedBox(height: 16),
                const Text('Type', style: TextStyle(color: Colors.black)),
                const SizedBox(height: 4),
                TextFormField(
                  controller: _typeController,
                  style: const TextStyle(color: Colors.black),
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    hintStyle:
                        TextStyle(color: Color.fromARGB(255, 62, 60, 60)),
                    labelStyle: TextStyle(color: Colors.black),
                    filled: true,
                    fillColor: Colors.white,
                  ),
                  validator: (value) =>
                      value?.isEmpty ?? true ? 'Ce champ est requis' : null,
                ),
                const SizedBox(height: 16),
                const Text('Expert',
                    style: TextStyle(
                        color: Colors.black, fontWeight: FontWeight.w500)),
                const SizedBox(height: 4),
                DropdownButtonFormField<String>(
                  value: _voyant,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                  ),
                  items: _experts
                      .map((expert) => DropdownMenuItem(
                          value: expert.nom, child: Text(expert.nom)))
                      .toList(),
                  onChanged: (value) => _voyant = value ?? _experts.first.nom,
                ),
                const SizedBox(height: 16),
                const Text('PROMO',
                    style: TextStyle(
                        color: Colors.black, fontWeight: FontWeight.w500)),
                const SizedBox(height: 4),
                StatefulBuilder(
                  builder: (context, setState) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        DropdownButtonFormField<String>(
                          value: _promo,
                          decoration: const InputDecoration(
                            border: OutlineInputBorder(),
                          ),
                          items: ['OUI', 'NON']
                              .map((value) => DropdownMenuItem(
                                  value: value, child: Text(value)))
                              .toList(),
                          onChanged: (value) {
                            setState(() {
                              _promo = value ?? 'NON';
                              if (_promo == 'NON') {
                                _prixPromoController.clear();
                              }
                            });
                          },
                        ),
                        if (_promo == 'OUI') ...[
                          const SizedBox(height: 16),
                          const Text('Prix Promo',
                              style: TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.w500)),
                          const SizedBox(height: 4),
                          TextFormField(
                            controller: _prixPromoController,
                            decoration: const InputDecoration(
                              border: OutlineInputBorder(),
                              hintText: 'Prix promo en centimes',
                              helperText:
                                  'Prix promo requis quand promo est active',
                              helperStyle: TextStyle(color: Colors.red),
                              labelStyle: TextStyle(color: Colors.black),
                            ),
                            keyboardType: TextInputType.number,
                            validator: (value) {
                              if (_promo == 'OUI' &&
                                  (value == null || value.isEmpty)) {
                                return 'Prix promo requis quand promo est active';
                              }
                              if (value != null && value.isNotEmpty) {
                                final promoPrice = parseIntSafely(value);
                                if (promoPrice == null) {
                                  return 'Entrez un nombre valide';
                                }
                                final originalPrice =
                                    parseIntSafely(_prixController.text) ?? 0;
                                if (promoPrice >= originalPrice) {
                                  return 'Le prix promo doit être inférieur au prix original';
                                }
                              }
                              return null;
                            },
                          ),
                        ],
                      ],
                    );
                  },
                ),
                const SizedBox(height: 16),
                const Text('Photo',
                    style: TextStyle(
                        color: Colors.black, fontWeight: FontWeight.w500)),
                const SizedBox(height: 4),
                TextFormField(
                  controller: _photoController,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    labelStyle: TextStyle(color: Colors.black),
                  ),
                ),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            style: TextButton.styleFrom(
              backgroundColor: Colors.grey[300],
            ),
            onPressed: () => Navigator.pop(context),
            child: const Text('Annuler', style: TextStyle(color: Colors.black)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
            child: Text(
              produit == null ? 'Ajouter' : 'Modifier',
              style: const TextStyle(color: Colors.white),
            ),
            onPressed: () {
              if (_formKey.currentState?.validate() ?? false) {
                final prix = parseIntSafely(_prixController.text);
                final token = parseIntSafely(_tokenController.text);
                final prixPromo = _promo == 'OUI'
                    ? parseIntSafely(_prixPromoController.text)
                    : null;

                if (prix == null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                        content: Text('Prix invalide'),
                        backgroundColor: Colors.red),
                  );
                  return;
                }

                final produitData = {
                  if (produit?.id != null) '_id': produit!.id,
                  'prix': prix,
                  'token': token ?? 0,
                  'modaliteAchat': _modaliteAchat,
                  'category': [_category],
                  'type': _typeController.text,
                  'voyant': [_voyant],
                  'promo': _promo,
                  if (_promo == 'OUI' && prixPromo != null)
                    'prixPromo': prixPromo,
                  'photo': _photoController.text,
                };
                Navigator.pop(context, produitData);
              }
            },
          ),
        ],
      ),
    );

    if (result != null) {
      setState(() => _isLoading = true);
      try {
        // Create Produit object with all required fields
        final produitData = Produit(
          id: produit?.id, // Include ID for updates
          pId: produit?.pId ?? 0,
          type: _typeController.text,
          prix: parseIntSafely(_prixController.text) ?? 0,
          token: parseIntSafely(_tokenController.text) ?? 0,
          modaliteAchat: _modaliteAchat,
          category: [_category],
          voyant: [_voyant],
          promo: _promo,
          prixPromo: _promo == 'OUI' 
              ? parseIntSafely(_prixPromoController.text) 
              : null,
          photo: _photoController.text,
        );

        if (produit == null) {
          // Create new product
          await ProduitService.createProduit(produitData);
        } else {
          // Update existing product
          if (produitData.id == null) {
            throw Exception('Product ID is required for update');
          }
          await ProduitService.updateProduit(produitData.id!, produitData);
        }

        // Refresh the products list
        await _loadProduits();
        
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(produit == null 
                  ? 'Produit ajouté avec succès' 
                  : 'Produit modifié avec succès'),
              backgroundColor: Colors.green,
            ),
          );
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Erreur: $e'),
              backgroundColor: Colors.red,
            ),
          );
        }
      } finally {
        if (mounted) setState(() => _isLoading = false);
      }
    }
  }

  Future<void> _deleteProduit(Produit produit) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        title: const Text(
          'Confirmer la suppression',
          style: TextStyle(
            color: Colors.black,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        content: Text(
          'Êtes-vous sûr de vouloir supprimer le produit "${produit.type}" ?',
          style: const TextStyle(
            color: Colors.black,
            fontSize: 16,
          ),
        ),
        actions: [
          TextButton(
            style: TextButton.styleFrom(backgroundColor: Colors.grey[300]),
            child: const Text('Annuler', style: TextStyle(color: Colors.black)),
            onPressed: () => Navigator.pop(context, false),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text(
              'Supprimer',
              style: TextStyle(
                color: Colors.red,
                fontSize: 16,
              ),
            ),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      setState(() => isLoading = true);
      try {
        await ProduitService.deleteProduit(produit.id!);
        setState(() {
          produits.removeWhere((p) => p.id == produit.id);
        });
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Produit supprimé avec succès'),
              backgroundColor: Colors.green,
            ),
          );
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Erreur lors de la suppression: $e'),
              backgroundColor: Colors.red,
            ),
          );
        }
      } finally {
        if (mounted) {
          setState(() => isLoading = false);
        }
      }
    }
  }
}
