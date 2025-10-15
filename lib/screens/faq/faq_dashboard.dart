import 'package:flutter/material.dart';
import 'package:avenir_cosmique_front/models/faq_model/faq.dart';
import 'package:avenir_cosmique_front/services/faq_service.dart';

class FAQDashboard extends StatefulWidget {
  const FAQDashboard({Key? key}) : super(key: key);

  @override
  State<FAQDashboard> createState() => _FAQDashboardState();
}

class _FAQDashboardState extends State<FAQDashboard> {
  List<FAQ> faqs = [];
  List<FAQ> filteredFaqs = [];
  bool isLoading = true;
  final TextEditingController _searchController = TextEditingController();
  late TextEditingController _questionController;
  late TextEditingController _reponseController;

  @override
  void initState() {
    super.initState();
    _loadFAQs();
    _initializeControllers();
    _searchController.addListener(_filterFaqs);
  }

  void _initializeControllers() {
    _questionController = TextEditingController();
    _reponseController = TextEditingController();
  }

  void _filterFaqs() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      filteredFaqs = faqs.where((faq) {
        return faq.question.toLowerCase().contains(query) ||
               faq.reponse.toLowerCase().contains(query);
      }).toList();
    });
  }

  Future<void> _loadFAQs() async {
    try {
      final fetchedFAQs = await FAQService.getAllFAQs();
      setState(() {
        faqs = fetchedFAQs;
        filteredFaqs = fetchedFAQs;
        isLoading = false;
      });
    } catch (e) {
      setState(() => isLoading = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error loading FAQs: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Liste des Questions FAQ',
            style: TextStyle(color: Colors.black, fontSize: 18)),
        backgroundColor: Colors.white,
        elevation: 1,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showFAQDialog(),
        backgroundColor: Colors.deepPurple,
        child: const Icon(Icons.add, color: Colors.white),
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: TextField(
                    controller: _searchController,
                    style: const TextStyle(color: Colors.black),
                    decoration: InputDecoration(
                      labelText: 'Rechercher une FAQ',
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
                    child: DataTable(
                      headingRowColor: MaterialStateProperty.all(Colors.grey[100]),
                      dataRowColor: MaterialStateProperty.all(Colors.white),
                      columnSpacing: 16,
                      horizontalMargin: 16,
                      dataRowHeight: 200,
                      columns: const [
                        DataColumn(
                          label: Text('QUESTION',
                              style: TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold)),
                        ),
                        DataColumn(
                          label: Text('RÉPONSE',
                              style: TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold)),
                        ),
                        DataColumn(
                          label: Text('ACTIONS',
                              style: TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold)),
                        ),
                      ],
                      rows: filteredFaqs
                          .map(
                            (faq) => DataRow(
                              cells: [
                                DataCell(Text(faq.question,
                                    style: const TextStyle(color: Colors.black))),
                                DataCell(Text(faq.reponse,
                                    style: const TextStyle(color: Colors.black))),
                                DataCell(Row(
                                  children: [
                                    IconButton(
                                      icon: const Icon(Icons.edit,
                                          color: Colors.blue),
                                      onPressed: () =>
                                          _showFAQDialog(faq: faq),
                                    ),
                                    IconButton(
                                      icon: const Icon(Icons.delete,
                                          color: Colors.red),
                                      onPressed: () => _deleteFAQ(faq),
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
                const SizedBox(height: 100,)
              ],
            ),
    );
  }

  Future<void> _showFAQDialog({FAQ? faq}) async {
    _questionController.text = faq?.question ?? '';
    _reponseController.text = faq?.reponse ?? '';

    final _formKey = GlobalKey<FormState>();

    final result = await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        title: Text(
          faq == null ? 'Ajouter une FAQ' : 'Modifier la FAQ',
          style: const TextStyle(
            color: Colors.black,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        content: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Question', style: TextStyle(color: Colors.black)),
              const SizedBox(height: 4),
              TextFormField(
                controller: _questionController,
                style: const TextStyle(color: Colors.black),
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  hintStyle: TextStyle(color: Color.fromARGB(255, 62, 60, 60)),
                  labelStyle: TextStyle(color: Colors.black),
                  filled: true,
                  fillColor: Colors.white,
                ),
                validator: (value) =>
                    value?.isEmpty ?? true ? 'Ce champ est requis' : null,
              ),
              const SizedBox(height: 16),
              const Text('Réponse', style: TextStyle(color: Colors.black)),
              const SizedBox(height: 4),
              TextFormField(
                controller: _reponseController,
                style: const TextStyle(color: Colors.black),
                maxLines: 3,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  hintStyle: TextStyle(color: Color.fromARGB(255, 62, 60, 60)),
                  labelStyle: TextStyle(color: Colors.black),
                  filled: true,
                  fillColor: Colors.white,
                ),
                validator: (value) =>
                    value?.isEmpty ?? true ? 'Ce champ est requis' : null,
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            style: TextButton.styleFrom(backgroundColor: Colors.grey[300]),
            child: const Text('Annuler', style: TextStyle(color: Colors.black)),
            onPressed: () => Navigator.pop(context),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
            child: Text(
              faq == null ? 'Ajouter' : 'Modifier',
              style: const TextStyle(color: Colors.white),
            ),
            onPressed: () {
              if (_formKey.currentState?.validate() ?? false) {
                final faqData = FAQ(
                  id: faq?.id,
                  question: _questionController.text,
                  reponse: _reponseController.text,
                );
                Navigator.pop(context, faqData);
              }
            },
          ),
        ],
      ),
    );

    if (result != null) {
      setState(() => isLoading = true);
      try {
        if (faq == null) {
          await FAQService.createFAQ(result);
        } else {
          await FAQService.updateFAQ(faq.id!, result);
        }
        await _loadFAQs();
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                  faq == null ? 'FAQ ajoutée avec succès' : 'FAQ modifiée avec succès'),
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
        if (mounted) setState(() => isLoading = false);
      }
    }
  }

  Future<void> _deleteFAQ(FAQ faq) async {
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
          'Êtes-vous sûr de vouloir supprimer cette FAQ ?',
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
            onPressed: () => Navigator.pop(context, true),
            child: const Text(
              'Supprimer',
              style: TextStyle(color: Colors.red, fontSize: 16),
            ),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      setState(() => isLoading = true);
      try {
        await FAQService.deleteFAQ(faq.id!);
        await _loadFAQs();
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('FAQ supprimée avec succès'),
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
        if (mounted) setState(() => isLoading = false);
      }
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    _questionController.dispose();
    _reponseController.dispose();
    super.dispose();
  }
}