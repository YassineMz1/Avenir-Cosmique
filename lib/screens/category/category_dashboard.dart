import 'package:avenir_cosmique_front/models/category_model/category.dart';
import 'package:flutter/material.dart';
import '../../services/category_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CategoryDashboard extends StatefulWidget {
  const CategoryDashboard({Key? key}) : super(key: key);

  @override
  State<CategoryDashboard> createState() => _CategoryDashboardState();
}

class _CategoryDashboardState extends State<CategoryDashboard> {
  List<Category> categories = [];
  List<Category> filteredCategories = [];
  bool _isLoading = true;
  String? _token;
  TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _loadTokenAndCategories();
    _searchController.addListener(_filterCategories);
  }

  void _filterCategories() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      filteredCategories = categories.where((category) {
        return category.nom.toLowerCase().contains(query) ||
            category.nom.toLowerCase().contains(query);
      }).toList();
    });
  }

  Future<void> _loadTokenAndCategories() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('auth_token');
    setState(() {
      _token = token;
    });
    await _fetchCategories();
  }

  Future<void> _fetchCategories() async {
    setState(() => _isLoading = true);
    try {
      final categories = await CategoryService.getAllCategories();
      setState(() {
        this.categories = categories;
        filteredCategories = categories;
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erreur: $e')),
      );
    } finally {
      setState(() => _isLoading = false);
    }
  }

  Future<void> _showCategoryDialog({Category? category}) async {
    final formKey = GlobalKey<FormState>();
    final nomController = TextEditingController(text: category?.nom ?? '');
    final titreController =
        TextEditingController(text: category?.titreArticle ?? '');
    final texteController =
        TextEditingController(text: category?.texteArticle ?? '');
    final photoController = TextEditingController(text: category?.photo ?? '');
    final commentController =
        TextEditingController(text: category?.commentCaMarche ?? '');
    final isEdit = category != null;

    await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(
          isEdit ? 'Modifier la catégorie' : 'Ajouter une catégorie',
          style: const TextStyle(color: Colors.black),
        ),
        content: Form(
          key: formKey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  controller: nomController,
                  style: const TextStyle(color: Colors.black),
                  decoration: const InputDecoration(
                    labelText: 'Nom',
                    labelStyle: TextStyle(color: Colors.black),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.blue),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey),
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Champ requis';
                    }
                    // Check for uniqueness, excluding the current category when editing
                    final nameExists = categories.any((c) =>
                        c.nom.toLowerCase() == value.toLowerCase() &&
                        c.id != category?.id);
                    if (nameExists) {
                      return 'Une catégorie avec ce nom existe déjà';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 10),
                TextFormField(
                  controller: titreController,
                  style: const TextStyle(color: Colors.black),
                  decoration: const InputDecoration(
                    labelText: 'Titre Article',
                    labelStyle: TextStyle(color: Colors.black),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.blue),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey),
                    ),
                  ),
                  validator: (v) =>
                      v == null || v.isEmpty ? 'Champ requis' : null,
                ),
                const SizedBox(height: 10),
                TextFormField(
                  controller: texteController,
                  style: const TextStyle(color: Colors.black),
                  decoration: const InputDecoration(
                    labelText: 'Texte Article',
                    labelStyle: TextStyle(color: Colors.black),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.blue),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey),
                    ),
                  ),
                  validator: (v) =>
                      v == null || v.isEmpty ? 'Champ requis' : null,
                ),
                const SizedBox(height: 10),
                TextFormField(
                  controller: photoController,
                  style: const TextStyle(color: Colors.black),
                  decoration: const InputDecoration(
                    labelText: 'Photo (URL)',
                    labelStyle: TextStyle(color: Colors.black),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.blue),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                TextFormField(
                  controller: commentController,
                  style: const TextStyle(color: Colors.black),
                  decoration: const InputDecoration(
                    labelText: 'Comment ça marche',
                    labelStyle: TextStyle(color: Colors.black),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.blue),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Annuler', style: TextStyle(color: Colors.black)),
          ),
          ElevatedButton(
            onPressed: () async {
              if (!formKey.currentState!.validate() || _token == null) return;
              final newCategory = Category(
                nom: nomController.text,
                titreArticle: titreController.text,
                texteArticle: texteController.text,
                photo: photoController.text,
                commentCaMarche: commentController.text,
                cId: category?.cId,
                id: category?.id,
              );
              try {
                if (isEdit) {
                  await CategoryService.updateCategory(
                      category.id!, newCategory, _token!);
                } else {
                  await CategoryService.addCategory(newCategory, _token!);
                }
                if (mounted) {
                  Navigator.pop(context);
                  await _fetchCategories();
                }
              } catch (e) {
                if (mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Erreur: $e')),
                  );
                }
              }
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
            child: Text(isEdit ? 'Enregistrer' : 'Ajouter',
                style: const TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  Future<void> _deleteCategory(Category category) async {
    if (_token == null) return;
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Supprimer la catégorie',
            style: TextStyle(color: Colors.black)),
        content: Text('Voulez-vous vraiment supprimer "${category.nom}" ?',
            style: const TextStyle(color: Colors.black)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Annuler', style: TextStyle(color: Colors.black)),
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
    if (confirm == true) {
      try {
        await CategoryService.deleteCategory(category.id!, _token!);
        await _fetchCategories();
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Erreur: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        iconTheme: const IconThemeData(color: Colors.black),
        title: const Text('Liste des Catégories de produit de la plateforme',
            style: TextStyle(color: Colors.black, fontSize: 18)),
        backgroundColor: Colors.white,
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.deepPurple,
        onPressed: () => _showCategoryDialog(),
        child: const Icon(Icons.add),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: TextField(
                    controller: _searchController,
                    onChanged: (value) {
                      setState(() {
                        _searchQuery = value.toLowerCase().trim();
                      });
                    },
                    style: const TextStyle(color: Colors.black),
                    decoration: InputDecoration(
                      labelText: 'Rechercher une catégorie',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      prefixIcon: const Icon(Icons.search),
                    ),
                  ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.vertical,
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: DataTable(
                        headingRowColor:
                            MaterialStateProperty.all(Colors.grey[100]),
                        dataRowColor: MaterialStateProperty.resolveWith<Color?>(
                          (Set<MaterialState> states) {
                            if (states.contains(MaterialState.selected)) {
                              return Colors.grey[300];
                            }
                            return null;
                          },
                        ),
                        columns: const [
                          DataColumn(
                            label: Text(
                              'ID',
                              style: TextStyle(color: Colors.black),
                            ),
                          ),
                          DataColumn(
                              label: Text(
                            'NAME',
                            style: TextStyle(color: Colors.black),
                          )),
                          DataColumn(
                              label: Text(
                            'STATUS',
                            style: TextStyle(color: Colors.black),
                          )),
                          DataColumn(
                              label: Text(
                            'PHOTO',
                            style: TextStyle(color: Colors.black),
                          )),
                          DataColumn(
                              label: Text(
                            'TITLE1',
                            style: TextStyle(color: Colors.black),
                          )),
                          DataColumn(
                              label: Text(
                            'DESCRIPTION',
                            style: TextStyle(color: Colors.black),
                          )),
                          DataColumn(
                              label: Text(
                            'HOWTO',
                            style: TextStyle(color: Colors.black),
                          )),
                          DataColumn(
                              label: Text(
                            'ACTIONS',
                            style: TextStyle(color: Colors.black),
                          )),
                        ],
                        rows: filteredCategories
                            .where((c) =>
                                c.nom.toLowerCase().contains(_searchQuery))
                            .map(
                              (category) => DataRow(
                                cells: [
                                  DataCell(Text(
                                    '${category.cId}',
                                    style: const TextStyle(color: Colors.black),
                                  )),
                                  DataCell(Text(
                                    category.nom,
                                    style: const TextStyle(color: Colors.black),
                                  )),
                                  DataCell(_buildTableIconCell(category.nom)),
                                  DataCell(_buildTableIconCell(category.photo)),
                                  DataCell(_buildTableIconCell(
                                      category.titreArticle)),
                                  DataCell(_buildTableIconCell(
                                      category.texteArticle)),
                                  DataCell(_buildTableIconCell(
                                      category.commentCaMarche)),
                                  DataCell(Row(
                                    children: [
                                      IconButton(
                                        icon: const Icon(Icons.edit,
                                            color: Colors.blue),
                                        onPressed: () => _showCategoryDialog(
                                            category: category),
                                      ),
                                      IconButton(
                                        icon: const Icon(Icons.delete,
                                            color: Colors.red),
                                        onPressed: () =>
                                            _deleteCategory(category),
                                      ),
                                    ],
                                  )),
                                ],
                              ),
                            )
                            .toList(),
                      ),
                    ),
                  ),
                ),
              ],
            ),
    );
  }

  Widget _buildTableIconCell(String? value, {double width = 60}) {
    bool hasValue = value != null && value.trim().isNotEmpty;
    return Container(
      width: width,
      alignment: Alignment.center,
      child: Icon(
        hasValue ? Icons.check_box : Icons.remove,
        color: hasValue ? Colors.green : Colors.grey[700],
      ),
    );
  }
}
