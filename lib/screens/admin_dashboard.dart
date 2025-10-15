import 'package:avenir_cosmique_front/screens/contact/contact_notifications_dashboard.dart';
import 'package:avenir_cosmique_front/screens/expert/expert_dashboard.dart';
import 'package:avenir_cosmique_front/screens/faq/faq_dashboard.dart';
import 'package:avenir_cosmique_front/screens/produit/produit_dashboard.dart';
import 'package:avenir_cosmique_front/screens/user/user_dashboard.dart';
import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import 'home_screen.dart';
import 'category/category_dashboard.dart';

class AdminDashboard extends StatefulWidget {
  const AdminDashboard({super.key});

  @override
  State<AdminDashboard> createState() => _AdminDashboardState();
}

class _AdminDashboardState extends State<AdminDashboard> {
  Map<String, dynamic>? userData;
  Widget _currentPage = const DashboardHome(); // Default view

  void _changePage(Widget page) {
    setState(() {
      _currentPage = page;
    });
  }

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    final data = await AuthService.getUserData();
    setState(() {
      userData = data;
    });
  }


  Future<void> _logout() async {
    try {
      await AuthService.logout();
      if (mounted) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (context) => const HomeScreen()),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Erreur lors de la déconnexion: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        iconTheme: const IconThemeData(color: Colors.black),
        actions: [
          if (userData != null && userData!['prenom'] != null)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Center(
                child: Text(
                  'Platform-admin : ${userData!['prenom']}',
                  style: const TextStyle(color: Colors.black, fontSize: 16),
                ),
              ),
            ),
        ],
      ),
      drawer: Drawer(
        backgroundColor: Colors.white,
        shape: const RoundedRectangleBorder(),
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.grey),
              margin: EdgeInsets.zero,
              padding: EdgeInsets.zero,
              child: SizedBox(
                height: 80,
                child: Row(
                  children: [
                    SizedBox(width: 50),
                    Image(
                      image: AssetImage('assets/images/logo/logo-gold.png'),
                      width: 150,
                      height: 60,
                      fit: BoxFit.contain,
                    ),
                  ],
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.home, color: Colors.black),
              title:
                  const Text('Accueil', style: TextStyle(color: Colors.black)),
              onTap: () {
                Navigator.of(context).pushReplacement(
                  MaterialPageRoute(builder: (context) => const HomeScreen()),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.notifications, color: Colors.black),
              title: const Text('Notifications',
                  style: TextStyle(color: Colors.black)),
              onTap: () {
                _changePage(ContactNotificationsDashboard(onNavigate: _changePage));
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.settings, color: Colors.black),
              title:
                  const Text('Pilotage', style: TextStyle(color: Colors.black)),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.card_giftcard, color: Colors.black),
              title: const Text('Gift center',
                  style: TextStyle(color: Colors.black)),
              onTap: () {},
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.people, color: Colors.black),
              title: const Text('Analyse des users',
                  style: TextStyle(color: Colors.black)),
              onTap: () {
                _changePage(const UserDashboard());
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.chat, color: Colors.black),
              title: const Text('Tchat', style: TextStyle(color: Colors.black)),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.shopping_cart, color: Colors.black),
              title: const Text('Vente', style: TextStyle(color: Colors.black)),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.bar_chart, color: Colors.black),
              title: const Text('Analyse des ventes',
                  style: TextStyle(color: Colors.black)),
              onTap: () {},
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.lock, color: Colors.black),
              title: const Text('Gestion des accés',
                  style: TextStyle(color: Colors.black)),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.person_add, color: Colors.black),
              title: const Text('Gestion des experts',
                  style: TextStyle(color: Colors.black)),
              onTap: () {
                _changePage(const ExpertDashboard());
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.help, color: Colors.black),
              title: const Text('Foire aux Questions',
                  style: TextStyle(color: Colors.black)),
              onTap: () {
                _changePage(const FAQDashboard());
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.inventory, color: Colors.black),
              title: const Text('Products manager',
                  style: TextStyle(color: Colors.black)),
              onTap: () {
                _changePage(const ProduitDashboard());
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.category, color: Colors.black),
              title: const Text('Catégories manager',
                  style: TextStyle(color: Colors.black)),
              onTap: () {
                _changePage(const CategoryDashboard());
                Navigator.pop(context);
              },
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.logout, color: Colors.black),
              title: const Text('Déconnexion',
                  style: TextStyle(color: Colors.black)),
              onTap: _logout,
            ),
          ],
        ),
      ),
      body: _currentPage, // Display the current selected page
    );
  }
}
class DashboardHome extends StatelessWidget {
  const DashboardHome({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        'Welcome to Admin Dashboard',
        style: TextStyle(fontSize: 24, color: Colors.black),
      ),
    );
  }
}