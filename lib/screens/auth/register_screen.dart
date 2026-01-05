// ignore_for_file: unused_local_variable, unused_element

import 'dart:ui';

import 'package:dummy_app/screens/auth/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import '../../main.dart'; // ThemeProvider
import '../home_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() =>
      _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen>
    with TickerProviderStateMixin {
  late AnimationController lottieController;
  bool showSuccess = false;

  @override
  void initState() {
    super.initState();
    lottieController = AnimationController(vsync: this);
    lottieController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        // lottie finished => go to Home
        final themeProvider = Provider.of<ThemeProvider>(
          context,
          listen: false,
        );

        void toggleTheme() {
          final isDark =
              themeProvider.themeMode == ThemeMode.dark;
          themeProvider.toggleTheme(!isDark);
        }

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) =>
                HomeScreen(toggleTheme: toggleTheme),
          ),
        );
      }
    });
  }

  @override
  void dispose() {
    lottieController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(
      context,
      listen: false,
    );

    void toggleTheme() {
      final isDark =
          themeProvider.themeMode == ThemeMode.dark;
      themeProvider.toggleTheme(!isDark);
    }

    final formKey = GlobalKey<FormState>();
    final nameController = TextEditingController();
    final emailController = TextEditingController();
    final passwordController = TextEditingController();
    final confirmPasswordController =
        TextEditingController();

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Background image (same as login)
          Image.asset(
            'assets/images/image.jpg', // Use same background
            fit: BoxFit.cover,
            width: double.infinity,
            height: double.infinity,
          ),

          // Dark overlay
          Container(
            color: Colors.black.withValues(alpha: 0.6),
          ),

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
                                // MAGIC PART: Smooth transition between title and Lottie
                                AnimatedSwitcher(
                                  duration: const Duration(
                                    milliseconds: 600,
                                  ),
                                  transitionBuilder:
                                      (child, animation) {
                                        return ScaleTransition(
                                          scale: animation,
                                          child: child,
                                        );
                                      },
                                  child: showSuccess
                                      ? Lottie.asset(
                                          'assets/lotties/Success.json',
                                          key:
                                              const ValueKey(
                                                'lottie',
                                              ),
                                          controller:
                                              lottieController,
                                          onLoaded: (composition) {
                                            lottieController
                                              ..duration =
                                                  composition
                                                      .duration
                                              ..forward();
                                          },
                                          width: 200,
                                          height: 200,
                                        )
                                      : Column(
                                          key:
                                              const ValueKey(
                                                'title',
                                              ),
                                          children: [
                                            const Text(
                                              'Get Started Free',
                                              style: TextStyle(
                                                fontSize:
                                                    32,
                                                fontWeight:
                                                    FontWeight
                                                        .bold,
                                                color: Colors
                                                    .white,
                                              ),
                                            ),
                                            const SizedBox(
                                              height: 8,
                                            ),
                                            Text(
                                              'Create your account',
                                              style: TextStyle(
                                                fontSize:
                                                    16,
                                                color: Colors
                                                    .white
                                                    .withOpacity(
                                                      0.8,
                                                    ),
                                              ),
                                            ),
                                          ],
                                        ),
                                ),
                                const SizedBox(height: 40),

                                // Name Field
                                TextFormField(
                                  controller:
                                      nameController,
                                  style: const TextStyle(
                                    color: Colors.white,
                                  ),
                                  decoration: InputDecoration(
                                    labelText: 'Full Name',
                                    labelStyle:
                                        const TextStyle(
                                          color: Colors
                                              .white70,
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
                                      ? 'Enter name'
                                      : null,
                                ),
                                const SizedBox(height: 24),

                                // Email
                                TextFormField(
                                  controller:
                                      emailController,
                                  style: const TextStyle(
                                    color: Colors.white,
                                  ),
                                  decoration: InputDecoration(
                                    labelText: 'Email',
                                    labelStyle:
                                        const TextStyle(
                                          color: Colors
                                              .white70,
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
                                  keyboardType:
                                      TextInputType
                                          .emailAddress,
                                  validator: (value) =>
                                      value!.isEmpty
                                      ? 'Enter email'
                                      : null,
                                ),
                                const SizedBox(height: 24),

                                // Password
                                TextFormField(
                                  controller:
                                      passwordController,
                                  style: const TextStyle(
                                    color: Colors.white,
                                  ),
                                  obscureText: true,
                                  decoration: InputDecoration(
                                    labelText: 'Password',
                                    labelStyle:
                                        const TextStyle(
                                          color: Colors
                                              .white70,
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
                                const SizedBox(height: 24),

                                // Confirm Password
                                TextFormField(
                                  controller:
                                      confirmPasswordController,
                                  style: const TextStyle(
                                    color: Colors.white,
                                  ),
                                  obscureText: true,
                                  decoration: InputDecoration(
                                    labelText:
                                        'Confirm Password',
                                    labelStyle:
                                        const TextStyle(
                                          color: Colors
                                              .white70,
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
                                  validator: (value) {
                                    if (value!.isEmpty)
                                      return 'Confirm password';
                                    if (value !=
                                        passwordController
                                            .text)
                                      return 'Passwords do not match';
                                    return null;
                                  },
                                ),
                                const SizedBox(height: 40),

                                // Sign Up Button
                                SizedBox(
                                  width: double.infinity,
                                  height: 56,
                                  child: ElevatedButton(
                                    onPressed: () {
                                      if (formKey
                                          .currentState!
                                          .validate()) {
                                        setState(() {
                                          showSuccess =
                                              true;
                                        });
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
                                      'Sign Up',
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
                                      "Already have an account? ",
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
                                                    LoginScreen(),
                                          ),
                                        );
                                      },
                                      child: Text(
                                        "Sign in",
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
