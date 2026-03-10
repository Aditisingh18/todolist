import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../blocs/auth/auth_bloc.dart';
import '../blocs/auth/auth_event.dart';
import '../blocs/auth/auth_state.dart';

class SignupScreen extends StatefulWidget {

  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(title: const Text("Sign Up")),

      body: BlocConsumer<AuthBloc, AuthState>(

        listener: (context, state) {

          if (state is AuthInitial) {

            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("Signup successful! Please login")),
            );

            Navigator.pop(context);
          }

          if (state is AuthFailure) {

            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message)),
            );
          }
        },

        builder: (context, state) {

          return Padding(

            padding: const EdgeInsets.all(20),

            child: Form(

              key: _formKey,

              child: Column(

                mainAxisAlignment: MainAxisAlignment.center,

                children: [

                  const Text(
                    "Create Account",
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 30),

                  TextFormField(

                    controller: emailController,

                    decoration: const InputDecoration(
                      labelText: "Email",
                      border: OutlineInputBorder(),
                    ),

                    validator: (value) =>
                    value!.isEmpty ? "Enter email" : null,
                  ),

                  const SizedBox(height: 20),

                  TextFormField(

                    controller: passwordController,

                    obscureText: true,

                    decoration: const InputDecoration(
                      labelText: "Password",
                      border: OutlineInputBorder(),
                    ),

                    validator: (value) =>
                    value!.length < 6 ? "Min 6 characters" : ""),

                  const SizedBox(height: 25),

                  if (state is AuthLoading)
                    const CircularProgressIndicator()
                  else
                    ElevatedButton(

                      style: ElevatedButton.styleFrom(
                        minimumSize: const Size(double.infinity, 50),
                      ),

                      onPressed: () {

                        if (_formKey.currentState!.validate()) {

                          context.read<AuthBloc>().add(

                            SignupEvent(
                              emailController.text.trim(),
                              passwordController.text.trim(),
                            ),
                          );
                        }
                      },

                      child: const Text("Sign Up"),
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}