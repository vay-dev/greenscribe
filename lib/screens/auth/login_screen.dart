import 'dart:ui';

import 'package:dummy_app/main.dart';
import 'package:dummy_app/screens/auth/register_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../home_screen.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(
      context,
      listen: false,
    );

    VoidCallback toggleTheme = () {
      final isDark =
          themeProvider.themeMode == ThemeMode.dark;
      themeProvider.toggleTheme(!isDark);
    };

    final formKey = GlobalKey<FormState>();
    final emailController = TextEditingController();
    final passwordController = TextEditingController();

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Background image
          Image.asset(
            'assets/images/image.jpg', // Add your beautiful background here
            fit: BoxFit.cover,
            width: double.infinity,
            height: double.infinity,
          ),

          // Dark overlay for readability
          Container(
            color: Colors.black.withValues(alpha: 0.6),
          ),

          // Main content with glassmorphism
          SafeArea(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  children: [
                    // Glass card
                    ClipRRect(
                      borderRadius: BorderRadius.circular(
                        24,
                      ),
                      child: BackdropFilter(
                        filter: ImageFilter.blur(
                          sigmaX: 10,
                          sigmaY: 10,
                        ),
                        child: Container(
                          padding: const EdgeInsets.all(32),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(
                              alpha: 0.1,
                            ),
                            borderRadius:
                                BorderRadius.circular(24),
                            border: Border.all(
                              color: Colors.white
                                  .withValues(alpha: 0.2),
                              width: 1.5,
                            ),
                          ),
                          child: Form(
                            key: formKey,
                            child: Column(
                              children: [
                                const Text(
                                  'Welcome Back!',
                                  style: TextStyle(
                                    fontSize: 32,
                                    fontWeight:
                                        FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  'Sign in to continue',
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: Colors.white
                                        .withValues(
                                          alpha: 0.8,
                                        ),
                                  ),
                                ),
                                const SizedBox(height: 40),

                                TextFormField(
                                  controller:
                                      emailController,
                                  style: const TextStyle(
                                    color: Colors.white,
                                  ),
                                  decoration: InputDecoration(
                                    labelText: 'Email',
                                    labelStyle: TextStyle(
                                      color: Colors.white70,
                                    ),
                                    enabledBorder:
                                        UnderlineInputBorder(
                                          borderSide: BorderSide(
                                            color: Colors
                                                .white
                                                .withValues(
                                                  alpha:
                                                      0.5,
                                                ),
                                          ),
                                        ),
                                    focusedBorder:
                                        const UnderlineInputBorder(
                                          borderSide:
                                              BorderSide(
                                                color: Colors
                                                    .white,
                                              ),
                                        ),
                                  ),
                                  validator: (value) =>
                                      value!.isEmpty
                                      ? 'Enter email'
                                      : null,
                                ),
                                const SizedBox(height: 24),

                                TextFormField(
                                  controller:
                                      passwordController,
                                  style: const TextStyle(
                                    color: Colors.white,
                                  ),
                                  obscureText: true,
                                  decoration: InputDecoration(
                                    labelText: 'Password',
                                    labelStyle: TextStyle(
                                      color: Colors.white70,
                                    ),
                                    enabledBorder:
                                        UnderlineInputBorder(
                                          borderSide: BorderSide(
                                            color: Colors
                                                .white
                                                .withValues(
                                                  alpha:
                                                      0.5,
                                                ),
                                          ),
                                        ),
                                    focusedBorder:
                                        const UnderlineInputBorder(
                                          borderSide:
                                              BorderSide(
                                                color: Colors
                                                    .white,
                                              ),
                                        ),
                                  ),
                                  validator: (value) =>
                                      value!.isEmpty
                                      ? 'Enter password'
                                      : null,
                                ),
                                const SizedBox(height: 40),

                                SizedBox(
                                  width: double.infinity,
                                  height: 56,
                                  child: ElevatedButton(
                                    onPressed: () {
                                      if (formKey
                                          .currentState!
                                          .validate()) {
                                        Navigator.pushReplacement(
                                          context,
                                          MaterialPageRoute(
                                            builder:
                                                (
                                                  context,
                                                ) => HomeScreen(
                                                  toggleTheme:
                                                      toggleTheme,
                                                ),
                                          ),
                                        );
                                      }
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor:
                                          Colors.teal,
                                      shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(
                                              16,
                                            ),
                                      ),
                                    ),
                                    child: const Text(
                                      'Sign In',
                                      style: TextStyle(
                                        fontSize: 18,
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(height: 10),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment
                                          .center,
                                  children: [
                                    Text(
                                      "Don't have an account? ",
                                      style: TextStyle(
                                        color:
                                            Colors.white70,
                                        fontSize: 16.0,
                                      ),
                                    ),
                                    TextButton(
                                      onPressed: () {
                                        Navigator.pushReplacement(
                                          context,
                                          MaterialPageRoute(
                                            builder:
                                                (context) =>
                                                    RegisterScreen(),
                                          ),
                                        );
                                      },
                                      child: Text(
                                        "Sign Up",
                                        style: TextStyle(
                                          color:
                                              Colors.teal,
                                          fontWeight:
                                              FontWeight
                                                  .bold,
                                          fontSize: 16.0,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
