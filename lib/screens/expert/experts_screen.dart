import 'package:avenir_cosmique_front/models/expert_model/expert.dart';
import 'package:avenir_cosmique_front/screens/expert/expert_profilescreen.dart';
import 'package:avenir_cosmique_front/services/auth_service.dart';
import 'package:flutter/material.dart';
import '../../services/expert_service.dart';

class ExpertHomeScreen extends StatefulWidget {
  final Function(Widget?)? showPageCallback;

  const ExpertHomeScreen({
    super.key,
    this.showPageCallback,
  });

  @override
  State<ExpertHomeScreen> createState() => _ExpertHomeScreenState();
}

class _ExpertHomeScreenState extends State<ExpertHomeScreen> {
  Map<String, dynamic>? userData;
  List<Expert> experts = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadUserData();
    _loadExperts();
  }

  Future<void> _loadUserData() async {
    try {
      final data = await AuthService.getUserData();
      if (!mounted) return;
      setState(() {
        userData = data;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        userData = null;
      });
    }
  }

  Future<void> _loadExperts() async {
    try {
      final fetchedExperts = await ExpertService.getExperts();
      if (!mounted) return;
      setState(() {
        experts = fetchedExperts;
        isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erreur: $e')),
      );
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final isSmallScreen = MediaQuery.of(context).size.width < 400;

    return Scaffold(
      body: Container(
        color: Colors.white,
        child: SafeArea(
          child: Column(
            children: [
              Text(
                'Nos experts',
                style: TextStyle(
                  fontSize: isSmallScreen ? 20 : 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.purple,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Choisissez votre voyant préféré',
                style: TextStyle(
                  fontSize: isSmallScreen ? 16 : 18,
                  color: Colors.black87,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Expanded(
                child: RefreshIndicator(
                  onRefresh: _loadExperts,
                  child: isLoading
                      ? const Center(child: CircularProgressIndicator())
                      : experts.isEmpty
                          ? const Center(
                              child: Text("Aucun expert disponible."))
                          : Padding(
                              padding: EdgeInsets.all(isSmallScreen ? 16 : 24),
                              child: GridView.builder(
                                gridDelegate:
                                    SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 1,
                                  crossAxisSpacing: 16,
                                  mainAxisSpacing: 16,
                                  childAspectRatio: 0.85,
                                ),
                                itemCount: experts.length,
                                itemBuilder: (context, index) {
                                  final expert = experts[index];
                                  return _buildExpertCard(
                                      expert, isSmallScreen);
                                },
                              ),
                            ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildExpertCard(Expert expert, bool isSmallScreen) {
    return GestureDetector(
      child: Container(
        height: 400,
        padding: EdgeInsets.all(isSmallScreen ? 12 : 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade300),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            ClipOval(
              child: Image.asset(
                expert.photo ?? 'https://via.placeholder.com/80',
                width: 200,
                height: 200,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) =>
                    const CircleAvatar(child: Icon(Icons.person, size: 40)),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              expert.nom,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 6),
            Text(
              '${expert.mastery}',
              style: const TextStyle(
                fontSize: 12,
                color: Color.fromARGB(255, 54, 53, 53),
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 40),
            SizedBox(
              height: 50,
              width: 180,
              child: ElevatedButton(
                 onPressed: () {
                widget.showPageCallback?.call(
                  ExpertProfileScreen(
                    expert: expert,
                    showPageCallback: widget.showPageCallback,
                  ),
                );
              },
                style: ElevatedButton.styleFrom(
                  foregroundColor: Colors.white,
                  backgroundColor: Colors.black,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                  textStyle: const TextStyle(fontSize: 20),
                ),
                child: const Text('Choisir'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
