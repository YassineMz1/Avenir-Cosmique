import 'package:avenir_cosmique_front/services/auth_service.dart';
import 'package:flutter/material.dart';
import 'reset_password_screen.dart';

class ForgotPasswordScreen extends StatefulWidget {
  final Function(Widget?)? showPageCallback;

  const ForgotPasswordScreen({
    super.key,
    this.showPageCallback,
  });

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  bool _isLoading = false;
  String? _message;

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      _isLoading = true;
      _message = null;
    });
    try {
      final response =
          await AuthService.forgotPassword(_emailController.text.trim());
      setState(() {
        _message = response['message'] ?? 'Instructions envoyées.';
      });
      if (response['token'] != null) {
        if (widget.showPageCallback != null) {
          widget.showPageCallback!(
            ResetPasswordScreen(
              token: response['token'],
              showPageCallback: widget.showPageCallback,
            ),
          );
        } else {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) =>
                  ResetPasswordScreen(token: response['token']),
            ),
          );
        }
      }
    } catch (e) {
      setState(() {
        final error = e.toString();
        String msg = error;
        if (msg.contains('Exception: ')) {
          msg = msg.substring(msg.indexOf('Exception: ') + 11);
        }
        if (msg.contains(':')) {
          msg = msg.split(':').last.trim();
        }
        _message = msg;
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.5,
        iconTheme: const IconThemeData(color: Colors.black),
        title: const Text(
          'Mot de passe oublié',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        centerTitle: true,
      ),
      body: Stack(children: [
        Padding(
          padding: const EdgeInsets.all(24.0),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  'Entrez votre adresse e-mail pour recevoir un lien de réinitialisation.',
                  style: TextStyle(
                      fontSize: 16,
                      color: Colors.black,
                      fontWeight: FontWeight.w500),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 24),
                TextFormField(
                  controller: _emailController,
                  style: const TextStyle(color: Colors.black),
                  decoration: const InputDecoration(
                    labelText: 'E-mail',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.email),
                  ),
                  keyboardType: TextInputType.emailAddress,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Veuillez entrer votre e-mail';
                    }
                    if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+').hasMatch(value)) {
                      return 'Veuillez entrer un e-mail valide';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black.withOpacity(0.8),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    textStyle: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.bold),
                    
                    elevation: 2,
                  ),
                  onPressed: _isLoading ? null : _submit,
                  child: _isLoading
                      ? Container(
                          width: 28,
                          height: 28,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          padding: const EdgeInsets.all(2),
                          child: const CircularProgressIndicator(
                            color: Color(0xFF22223b),
                            strokeWidth: 3,
                          ),
                        )
                      : const Text('Envoyer'),
                ),
                if (_message != null) ...[
                  const SizedBox(height: 24),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        vertical: 12, horizontal: 16),
                    margin: const EdgeInsets.only(top: 8),
                    decoration: BoxDecoration(
                      color: (_message!.toLowerCase().contains('envoy') ||
                              _message!.toLowerCase().contains('sent'))
                          ? const Color(0xFFeafaf1)
                          : const Color(0xFFFDEAEA),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: (_message!.toLowerCase().contains('envoy') ||
                                _message!.toLowerCase().contains('sent'))
                            ? const Color(0xFF34A853)
                            : const Color(0xFFEA4335),
                        width: 1.2,
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          (_message!.toLowerCase().contains('envoy') ||
                                  _message!.toLowerCase().contains('sent'))
                              ? Icons.check_circle_outline
                              : Icons.error_outline,
                          color: (_message!.toLowerCase().contains('envoy') ||
                                  _message!.toLowerCase().contains('sent'))
                              ? const Color(0xFF34A853)
                              : const Color(0xFFEA4335),
                          size: 22,
                        ),
                        const SizedBox(width: 10),
                        Flexible(
                          child: Text(
                            _message!,
                            style: TextStyle(
                              color: (_message!
                                          .toLowerCase()
                                          .contains('envoy') ||
                                      _message!.toLowerCase().contains('sent'))
                                  ? const Color(0xFF34A853)
                                  : const Color(0xFFEA4335),
                              fontWeight: FontWeight.w600,
                              fontSize: 15,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ],
                    ),
                  ),
                ]
              ],
            ),
          ),
        ),
      ]),
    );
  }
}
