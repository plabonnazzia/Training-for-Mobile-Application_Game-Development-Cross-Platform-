import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../l10n/generated/app_localizations.dart';
import '../models/http_exception.dart';
import '../providers/auth_provider.dart';

enum AuthMode { login, signup }

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  static const String routeName = '/auth';

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen>
    with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();

  late final AnimationController _controller;
  late final Animation<double> _opacityAnimation;
  late final Animation<Offset> _slideAnimation;

  AuthMode _authMode = AuthMode.login;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 280),
    );
    _opacityAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, -0.25),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  Future<void> _showErrorDialog(String message) async {
    if (!mounted) return;
    await showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Authentication Failed'),
        content: Text(message),
        actions: [
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Okay'),
          ),
        ],
      ),
    );
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    setState(() => _isLoading = true);
    final auth = context.read<AuthProvider>();
    String? errorMessage;
    try {
      if (_authMode == AuthMode.login) {
        await auth.login(_emailController.text, _passwordController.text);
      } else {
        await auth.signup(_emailController.text, _passwordController.text);
      }
    } on AppHttpException catch (error) {
      errorMessage = error.message;
    } catch (error) {
      errorMessage = 'Could not authenticate: $error';
    }
    if (mounted) {
      setState(() => _isLoading = false);
    }
    if (errorMessage != null) {
      await _showErrorDialog(errorMessage);
    }
  }

  Future<void> _demoLogin() async {
    setState(() => _isLoading = true);
    String? errorMessage;
    try {
      await context.read<AuthProvider>().loginDemo();
    } catch (error) {
      errorMessage = 'Demo login failed: $error';
    }
    if (mounted) {
      setState(() => _isLoading = false);
    }
    if (errorMessage != null) {
      await _showErrorDialog(errorMessage);
    }
  }

  void _switchAuthMode() {
    if (_authMode == AuthMode.login) {
      setState(() => _authMode = AuthMode.signup);
      _controller.forward();
    } else {
      setState(() => _authMode = AuthMode.login);
      _controller.reverse();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;
    final isSignup = _authMode == AuthMode.signup;

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              colorScheme.primaryContainer,
              colorScheme.surface,
            ],
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  AnimatedBuilder(
                    animation: _controller,
                    builder: (_, child) => Transform.scale(
                      scale: 1.0 + (_controller.value * 0.04),
                      child: child,
                    ),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 28,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        color: colorScheme.primary,
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Text(
                        'Dokan',
                        style: TextStyle(
                          color: colorScheme.onPrimary,
                          fontSize: 34,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Card(
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 280),
                      curve: Curves.easeInOut,
                      padding: EdgeInsets.all(isSignup ? 22 : 20),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            TextFormField(
                              controller: _emailController,
                              decoration: const InputDecoration(
                                labelText: 'Email Address',
                                prefixIcon: Icon(Icons.email_outlined),
                              ),
                              keyboardType: TextInputType.emailAddress,
                              validator: (value) {
                                final text = value?.trim() ?? '';
                                if (text.isEmpty || !text.contains('@')) {
                                  return 'Enter a valid email address.';
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 12),
                            TextFormField(
                              controller: _passwordController,
                              decoration: const InputDecoration(
                                labelText: 'Password',
                                prefixIcon: Icon(Icons.lock_outline),
                              ),
                              obscureText: true,
                              validator: (value) {
                                if (value == null || value.length < 6) {
                                  return 'Password must be at least 6 characters.';
                                }
                                return null;
                              },
                            ),
                            AnimatedContainer(
                              duration: const Duration(milliseconds: 280),
                              curve: Curves.easeInOut,
                              constraints: BoxConstraints(
                                minHeight: isSignup ? 68 : 0,
                                maxHeight: isSignup ? 100 : 0,
                              ),
                              child: ClipRect(
                                child: FadeTransition(
                                  opacity: _opacityAnimation,
                                  child: SlideTransition(
                                    position: _slideAnimation,
                                    child: Padding(
                                      padding: const EdgeInsets.only(top: 12),
                                      child: TextFormField(
                                        enabled: isSignup,
                                        controller: _confirmController,
                                        decoration: const InputDecoration(
                                          labelText: 'Confirm Password',
                                          prefixIcon:
                                              Icon(Icons.lock_reset_outlined),
                                        ),
                                        obscureText: true,
                                        validator: isSignup
                                            ? (value) {
                                                if (value !=
                                                    _passwordController.text) {
                                                  return 'Passwords do not match.';
                                                }
                                                return null;
                                              }
                                            : null,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 20),
                            if (_isLoading)
                              const CircularProgressIndicator()
                            else ...[
                              SizedBox(
                                width: double.infinity,
                                child: FilledButton(
                                  onPressed: _submit,
                                  child: Text(isSignup ? l10n.signUp : l10n.login),
                                ),
                              ),
                              const SizedBox(height: 8),
                              TextButton(
                                onPressed: _switchAuthMode,
                                child: Text(
                                  isSignup
                                      ? 'Already have an account? Login'
                                      : 'Create a new account',
                                ),
                              ),
                              const Divider(height: 20),
                              SizedBox(
                                width: double.infinity,
                                child: OutlinedButton.icon(
                                  onPressed: _demoLogin,
                                  icon: const Icon(Icons.bolt_outlined),
                                  label: Text(l10n.demoLogin),
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
