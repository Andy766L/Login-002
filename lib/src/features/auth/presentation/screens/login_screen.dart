// In lib/src/features/auth/presentation/screens/login_screen.dart

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:login_app/src/features/home/presentation/screens/home_screen.dart';
// Importa las dependencias del Cubit y el Estado
import '../../application/login_cubit.dart';
import '../../application/login_state.dart'; 

/// ----------------------------------------------------
/// 1. LoginScreen (StatelessWidget)
/// Su única responsabilidad es proveer el LoginCubit al resto de la pantalla.
/// ----------------------------------------------------
class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      // Crea una instancia del Cubit y la pone a disposición del sub-árbol
      create: (context) => LoginCubit(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Login'),
        ),
        body: const SingleChildScrollView(
          padding: EdgeInsets.all(24.0),
          child: LoginForm(),
        ),
      ),
    );
  }
}

/// ----------------------------------------------------
/// 2. LoginForm (StatefulWidget)
/// Gestiona el estado local (visibilidad de la contraseña) y se conecta al Cubit
/// para el estado de negocio ("Remember Me").
/// ----------------------------------------------------
class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  
  // 🟡 ESTADO LOCAL (StatefulWidget): Visibilidad de la contraseña
  bool _isPasswordObscured = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Logotipo de la Aplicación
        SizedBox(
          height: 200, 
          width: 200,
          // Asegúrate de que assets/images/cuenta.png exista y esté en pubspec.yaml
          child: Image.asset('assets/images/cuenta.png'),
        ),
        const SizedBox(height: 32),

        Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              // 2.1 Campo de Email
              TextFormField(
                controller: _emailController,
                decoration: const InputDecoration(
                  labelText: 'Email Address',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.emailAddress,
                validator: (value) {
                  if (value == null || !value.contains('@') || value.isEmpty) {
                    return 'Please enter a valid email';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // 2.2 Campo de Contraseña (Maneja estado local)
              TextFormField(
                controller: _passwordController,
                // Controlado por el estado local _isPasswordObscured
                obscureText: _isPasswordObscured,
                decoration: InputDecoration(
                  labelText: 'Password',
                  border: const OutlineInputBorder(),
                  // El IconButton usa setState()
                  suffixIcon: IconButton(
                    icon: Icon(
                      _isPasswordObscured
                          ? Icons.visibility_off
                          : Icons.visibility,
                    ),
                    onPressed: () {
                      // 🟡 Cambia el estado local y reconstruye el widget
                      setState(() {
                        _isPasswordObscured = !_isPasswordObscured;
                      });
                    },
                  ),
                ),
                validator: (value) {
                  if (value == null || value.length < 6) {
                    return 'Password must be at least 6 characters';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // 2.3 Checkbox "Remember Me" (Maneja estado de aplicación con Cubit)
              BlocBuilder<LoginCubit, LoginState>(
                builder: (context, state) {
                  return CheckboxListTile(
                    title: const Text('Remember Me'),
                    // 🟢 El valor viene del estado del Cubit
                    value: state.isRememberMeChecked,
                    onChanged: (newValue) {
                      // 🟢 Llama al Cubit para actualizar el estado
                      context.read<LoginCubit>().toggleRememberMe(newValue ?? false);
                    },
                    controlAffinity: ListTileControlAffinity.leading,
                    contentPadding: EdgeInsets.zero,
                  );
                },
              ),
              const SizedBox(height: 24),

              // 2.4 Botón de Login
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  shape: const StadiumBorder(),
                  backgroundColor: Theme.of(context).colorScheme.primary,
                  foregroundColor: Theme.of(context).colorScheme.onPrimary,
                  padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                ),
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    final email = _emailController.text;
                    final password = _passwordController.text;

                    if (email == 'andy12@gmai.com' && password == 'AndyCS21') {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const HomeScreen()),
                      );
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Invalid credentials'),
                          backgroundColor: Colors.red,
                        ),
                      );
                    }
                  }
                },
                child: const Text(
                  'Login',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
