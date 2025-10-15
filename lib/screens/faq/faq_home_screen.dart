import 'package:flutter/material.dart';
import 'package:avenir_cosmique_front/models/faq_model/faq.dart';
import 'package:avenir_cosmique_front/services/faq_service.dart';

class FAQScreen extends StatefulWidget {
  final Function(Widget?)? showPageCallback;

  const FAQScreen({Key? key, this.showPageCallback}) : super(key: key);

  @override
  State<FAQScreen> createState() => _FAQScreenState();
}

class _FAQScreenState extends State<FAQScreen> {
  bool _isLoading = true;
  List<FAQ> _faqs = [];
  List<bool> _expandedList = [];
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _loadFAQs();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _loadFAQs() async {
    try {
      final faqs = await FAQService.getAllFAQs();
      if (mounted) {
        setState(() {
          _faqs = faqs;
          _expandedList = List.generate(faqs.length, (_) => false);
          _isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isLoading = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Erreur de chargement des FAQs: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _buildFAQList(),
    );
  }

  Widget _buildFAQList() {
    return SingleChildScrollView(
      controller: _scrollController,
      physics: const BouncingScrollPhysics(),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: Center(
                child: Text(
                  'Foire aux questions',
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFFB04BCC),
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            ..._faqs.asMap().entries.map((entry) {
              final index = entry.key;
              final faq = entry.value;

              // Determine background color based on content
              final bool isPinkBackground =
                  _shouldUsePinkBackground(faq.question);

              return Padding(
                padding: const EdgeInsets.only(bottom: 16.0),
                child: _buildFAQItem(faq, index, isPinkBackground),
              );
            }).toList(),
          ],
        ),
      ),
    );
  }

  bool _shouldUsePinkBackground(String question) {
    // Special case: this specific question should have white background
    if (question.trim() == 'Je ne trouve pas mon voyant préféré ?') {
      return false;
    }
    
    final List<String> pinkBackgroundKeywords = [
      'reçu',
      'payé',
      'mail',
      'thème',
      'plateforme',
      'achat',
      'consultation',
      'voyant'
    ];

    return pinkBackgroundKeywords.any(
        (keyword) => question.toLowerCase().contains(keyword.toLowerCase()));
  }

  Widget _buildFAQItem(FAQ faq, int index, bool isPinkBackground) {
    final isExpanded = _expandedList[index];

    return Container(
      decoration: BoxDecoration(
        color: isPinkBackground ? Color(0xFFF9F0F6) : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: !isPinkBackground
            ? Border.all(color: Colors.grey.shade200, width: 1)
            : null,
      ),
      child: Theme(
        data: Theme.of(context).copyWith(
          dividerColor: Colors.transparent,
        ),
        child: ExpansionTile(
          initiallyExpanded: isExpanded,
          onExpansionChanged: (expanded) {
            setState(() {
              _expandedList[index] = expanded;
            });
          },
          tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          title: Text(
            faq.question,
            style: TextStyle(
              fontWeight: isExpanded ? FontWeight.bold : FontWeight.w500,
              fontSize: 16,
              color: Colors.black87,
            ),
          ),
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Divider(
                      height: 1, thickness: 1, color: Color(0xFFECDDEA)),
                  const SizedBox(height: 12),
                  Text(
                    faq.reponse,
                    style: const TextStyle(
                      fontSize: 15,
                      color: Colors.black87,
                      height: 1.5,
                    ),
                  ),
                  if (faq.reponse.contains("mail") ||
                      faq.reponse.contains("Reste") ||
                      faq.reponse.contains("affût")) ...[
                    const SizedBox(height: 8),
                    Row(
                      children: const [
                        Icon(
                          Icons.emoji_emotions_outlined,
                          color: Color(0xFFB04BCC),
                          size: 18,
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ],
          iconColor: const Color(0xFFB04BCC),
          collapsedIconColor: Colors.grey,
        ),
      ),
    );
  }
}
