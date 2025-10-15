import 'package:avenir_cosmique_front/services/auth_service.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class ProfileScreen extends StatefulWidget {
  final Function(Widget?)? showPageCallback;

  const ProfileScreen({
    super.key,
    this.showPageCallback,
  });

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  Map<String, dynamic>? userData;
  bool _isLoading = true;
  bool _isEditing = false;

  final _prenomController = TextEditingController();
  final _nomController = TextEditingController();
  final _telController = TextEditingController();
  final _emailController = TextEditingController();

  String _selectedGenre = 'Homme';
  DateTime? _selectedDate;
  final List<String> _genres = ['Homme', 'Femme'];

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  @override
  void dispose() {
    _prenomController.dispose();
    _nomController.dispose();
    _telController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _loadUserData() async {
    setState(() => _isLoading = true);

    try {
      final currentUser = await AuthService.getUserData();
      final userId =
          currentUser?['_id'] ?? currentUser?['id'] ?? currentUser?['sub'];
      if (userId == null) {
        throw Exception(
            'User ID introuvable - vérifiez que l\'utilisateur est connecté');
      }

      final profileResponse = await AuthService.getProfileByUserId(userId);

      final profile = profileResponse['profile'];
      if (profile == null) throw Exception('Profil introuvable');

      setState(() {
        userData = profile;
        _prenomController.text = profile['prenom'] ?? '';
        _nomController.text = profile['nom'] ?? '';
        _telController.text = profile['tel'] ?? '';
        _emailController.text = profile['email'] ?? '';
        _selectedGenre = profile['genre'] ?? 'Homme';

        if (profile['dateNaissance'] != null) {
          _selectedDate = DateTime.parse(profile['dateNaissance']);
        }
      });
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Erreur lors du chargement des données: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  Future<void> _selectDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate:
          _selectedDate ?? DateTime.now().subtract(const Duration(days: 6570)),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  Future<void> _saveProfile() async {
    if (!_isEditing) return;

    setState(() {
      _isLoading = true;
    });

    try {
      final userData = await AuthService.getUserData();
      if (userData == null) {
        throw Exception('Utilisateur non connecté');
      }

      final updateData = {
        'prenom': _prenomController.text.trim(),
        'nom': _nomController.text.trim(),
        'tel': _telController.text.trim(),
        'genre': _selectedGenre,
        if (_selectedDate != null)
          'dateNaissance': _selectedDate!.toIso8601String(),
      };

      final updatedUserData = Map<String, dynamic>.from(userData);
      updatedUserData.addAll(updateData);

      await AuthService.updateProfile(userData['sub'], updatedUserData);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Profil mis à jour avec succès'),
            backgroundColor: Colors.green,
          ),
        );

        await _loadUserData();

        setState(() {
          _isEditing = false;
        });
      }
    } catch (e) {
      if (mounted) {
        String errorMessage = e.toString();
        if (errorMessage.startsWith('Exception: ')) {
          errorMessage = errorMessage.substring('Exception: '.length);
        }

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(errorMessage),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    final isSmallScreen = screenSize.width < 400;
    final isLargeScreen = screenSize.width > 600;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: _isLoading
            ? const Center(
                child: CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                ),
              )
            : SingleChildScrollView(
                padding: EdgeInsets.all(isSmallScreen ? 16 : 24),
                child: Column(
                  children: [
                    SizedBox(height: isSmallScreen ? 24 : 32),
                    _buildProfileCard(isSmallScreen, isLargeScreen),
                    SizedBox(height: isSmallScreen ? 24 : 32),
                    _buildProfileForm(isSmallScreen, isLargeScreen),
                  ],
                ),
              ),
      ),
    );
  }

  Widget _buildProfileCard(bool isSmallScreen, bool isLargeScreen) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(isSmallScreen ? 20 : 24),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.grey.shade300,
        ),
      ),
      child: Column(
        children: [
          Container(
            width: isSmallScreen ? 80 : 100,
            height: isSmallScreen ? 80 : 100,
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Center(
              child: Text(
                userData?['prenom']?.substring(0, 1).toUpperCase() ?? 'U',
                style: TextStyle(
                  fontSize: isSmallScreen ? 32 : 40,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
            ),
          ),
          SizedBox(height: isSmallScreen ? 16 : 20),
          Text(
            userData?['prenom'] ?? 'Utilisateur',
            style: TextStyle(
              fontSize: isSmallScreen ? 24 : 28,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          SizedBox(height: 8),
          Text(
            userData?['email'] ?? 'email@example.com',
            style: TextStyle(
              fontSize: isSmallScreen ? 14 : 16,
              color: Colors.black54,
            ),
          ),
          SizedBox(height: isSmallScreen ? 16 : 20),
        ],
      ),
    );
  }

  Widget _buildProfileForm(bool isSmallScreen, bool isLargeScreen) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          width: double.infinity,
          padding: EdgeInsets.all(isSmallScreen ? 20 : 24),
          decoration: BoxDecoration(
            color: Colors.grey.shade100,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: Colors.grey.shade300,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Informations personnelles',
                style: TextStyle(
                  fontSize: isSmallScreen ? 20 : 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              SizedBox(height: isSmallScreen ? 20 : 24),
              _buildTextField(
                controller: _prenomController,
                label: 'Prénom',
                icon: Icons.person,
                enabled: _isEditing,
                isSmallScreen: isSmallScreen,
              ),
              SizedBox(height: 16),
              _buildTextField(
                controller: _nomController,
                label: 'Nom',
                icon: Icons.person_outline,
                enabled: _isEditing,
                isSmallScreen: isSmallScreen,
              ),
              SizedBox(height: 16),
              if (_isEditing) ...[
                DropdownButtonFormField<String>(
                  value: _selectedGenre,
                  style: const TextStyle(color: Colors.black87),
                  dropdownColor: Colors.white,
                  decoration: InputDecoration(
                    labelText: 'Genre',
                    labelStyle: const TextStyle(color: Colors.black54),
                    prefixIcon:
                        const Icon(Icons.person_outline, color: Colors.black54),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide(color: Colors.grey.shade400),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide(color: Colors.grey.shade400),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: const BorderSide(color: Colors.blue),
                    ),
                  ),
                  items: _genres.map((String genre) {
                    return DropdownMenuItem<String>(
                      value: genre,
                      child: Text(
                        genre,
                        style: const TextStyle(color: Colors.black87),
                      ),
                    );
                  }).toList(),
                  onChanged: (String? newValue) {
                    setState(() {
                      _selectedGenre = newValue!;
                    });
                  },
                ),
              ] else ...[
                _buildInfoRow(
                    'Genre', _selectedGenre, Icons.person_outline, isSmallScreen),
              ],
              SizedBox(height: 16),
              if (_isEditing) ...[
                InkWell(
                  onTap: _selectDate,
                  child: InputDecorator(
                    decoration: InputDecoration(
                      labelText: 'Date de naissance',
                      labelStyle: const TextStyle(color: Colors.black54),
                      prefixIcon:
                          const Icon(Icons.calendar_today, color: Colors.black54),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(color: Colors.grey.shade400),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(color: Colors.grey.shade400),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: const BorderSide(color: Colors.blue),
                      ),
                    ),
                    child: Text(
                      _selectedDate == null
                          ? 'Sélectionner une date'
                          : DateFormat('dd/MM/yyyy').format(_selectedDate!),
                      style: TextStyle(
                        color:
                            _selectedDate == null ? Colors.black45 : Colors.black87,
                      ),
                    ),
                  ),
                ),
              ] else ...[
                _buildInfoRow(
                  'Date de naissance',
                  _selectedDate == null
                      ? 'Non définie'
                      : DateFormat('dd/MM/yyyy').format(_selectedDate!),
                  Icons.calendar_today,
                  isSmallScreen,
                ),
              ],
              SizedBox(height: 16),
              _buildTextField(
                controller: _telController,
                label: 'Téléphone',
                icon: Icons.phone,
                enabled: _isEditing,
                isSmallScreen: isSmallScreen,
                keyboardType: TextInputType.phone,
              ),
              SizedBox(height: 16),
              _buildTextField(
                controller: _emailController,
                label: 'Email',
                icon: Icons.email,
                enabled: false,
                isSmallScreen: isSmallScreen,
                keyboardType: TextInputType.emailAddress,
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        // Add update button at the bottom
        ElevatedButton(
          onPressed: _isEditing ? _saveProfile : () => setState(() => _isEditing = true),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.black.withOpacity(0.8),
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          child: Text(
            _isEditing ? 'Enregistrer' : 'Modifier',
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    required bool enabled,
    required bool isSmallScreen,
    TextInputType? keyboardType,
  }) {
    return TextFormField(
      controller: controller,
      enabled: enabled,
      keyboardType: keyboardType,
      style: const TextStyle(color: Colors.black87),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: Colors.black54),
        prefixIcon: Icon(icon, color: Colors.black54),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: Colors.grey.shade400),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: Colors.grey.shade400),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: Colors.blue),
        ),
        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
      ),
    );
  }

  Widget _buildInfoRow(
      String label, String value, IconData icon, bool isSmallScreen) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: Colors.grey.shade300,
        ),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.black54, size: isSmallScreen ? 20 : 24),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: isSmallScreen ? 12 : 14,
                    color: Colors.black54,
                  ),
                ),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: isSmallScreen ? 14 : 16,
                    color: Colors.black87,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
