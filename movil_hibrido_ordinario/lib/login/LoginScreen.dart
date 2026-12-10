import 'package:flutter/material.dart';
import 'package:movil_hibrido_ordinario/login/LoginService.dart';
import 'package:movil_hibrido_ordinario/navigation/navigation.dart';
import 'package:movil_hibrido_ordinario/members/MembersService.dart';
import 'package:movil_hibrido_ordinario/members/SaveMemberService.dart';
import 'package:movil_hibrido_ordinario/teams/SaveTeamService.dart';
import 'package:movil_hibrido_ordinario/teams/TeamMembersService.dart';
import 'package:movil_hibrido_ordinario/teams/TeamsService.dart';

class LoginScreen extends StatefulWidget {
  final LoginService loginService;
  final MembersService membersService;
  final TeamsService teamsService;
  final SaveMemberService saveMemberService;
  final SaveTeamService saveTeamService;
  final TeamMembersService teamMembersService;

  const LoginScreen({
    super.key,
    required this.loginService,
    required this.membersService,
    required this.teamsService,
    required this.saveMemberService,
    required this.saveTeamService,
    required this.teamMembersService,
  });

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _isLoading = false;
  String? _errorMessage;

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      await widget.loginService.login(
        _usernameController.text.trim(),
        _passwordController.text,
      );
      if (!mounted) return;

      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (_) => NavigatorBar(
            membersService: widget.membersService,
            teamsService: widget.teamsService,
            saveMemberService: widget.saveMemberService,
            saveTeamService: widget.saveTeamService,
            teamMembersService: widget.teamMembersService,
          ),
        ),
      );
    } catch (_) {
      if (!mounted) return;
      setState(() => _errorMessage = 'Incorrect information.');
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sign in')),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 400),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  TextFormField(
                    controller: _usernameController,
                    decoration: const InputDecoration(labelText: 'Email'),
                    textInputAction: TextInputAction.next,
                    validator: (value) =>
                        (value == null || value.trim().isEmpty)
                        ? 'Email is required'
                        : null,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _passwordController,
                    decoration: const InputDecoration(labelText: 'Password'),
                    obscureText: true,
                    onFieldSubmitted: (_) => _submit(),
                    validator: (value) => (value == null || value.isEmpty)
                        ? 'Password is required'
                        : null,
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: _isLoading ? null : _submit,
                    child: _isLoading
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Text('Sign in'),
                  ),
                  if (_errorMessage != null) ...[
                    const SizedBox(height: 16),
                    Text(
                      _errorMessage!,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.error,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
