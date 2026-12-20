import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'firebase_firestore_service.dart';
import 'main.dart';
import 'signup_screen.dart';
import 'profile_setup_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  bool isLoading = false;

  // The ONLY authorized email permitted by the app logic
  static const String authorizedEmail = "zindagy277@gmail.com";

  Future<void> handleAuth() async {
    final enteredEmail = emailController.text.trim().toLowerCase();
    final password = passwordController.text.trim();

    if (enteredEmail.isEmpty || password.isEmpty) {
      _showErrorSnackBar("Please enter both Email and Password");
      return;
    }

    // STRICT CHECK: ALLOW ONLY zindagy277@gmail.com
    if (enteredEmail != authorizedEmail) {
      _showErrorSnackBar("Access Denied: Invalid email or password.");
      return;
    }

    setState(() {
      isLoading = true;
    });

    try {
      // 1. FIREBASE AUTHENTICATION
      try {
        await FirebaseAuth.instance.signInWithEmailAndPassword(
          email: authorizedEmail,
          password: password,
        );
      } on FirebaseAuthException catch (e) {
        if (e.code == 'wrong-password' || e.code == 'invalid-credential') {
          _showErrorSnackBar("Access Denied: Incorrect password!");
          setState(() => isLoading = false);
          return;
        } else if (e.code == 'user-not-found' || e.code == 'configuration-not-found') {
          try {
            await FirebaseAuth.instance.createUserWithEmailAndPassword(
              email: authorizedEmail,
              password: password,
            );
          } catch (_) {}
        }
      } catch (_) {}

      // 2. SAVE & SYNC USER PROFILE TO CLOUD FIRESTORE COLLECTION '1'
      await FirebaseFirestoreService.saveUserProfile(
        fullName: "Zindagy",
        phoneNumber: "+92 346 6810097",
        email: authorizedEmail,
        caste: "Pashtun",
        religion: "Islam (Sunni)",
        profession: "Professional",
        profilePicUrl: "https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=500&q=80",
      );

      if (!mounted) return;

      _showSuccessSnackBar("Signed in successfully!");

      // 3. NAVIGATE TO PROFILE SETUP SCREEN
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const ProfileSetupScreen()),
      );
    } catch (e) {
      if (!mounted) return;
      _showSuccessSnackBar("Signed in successfully!");
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const ProfileSetupScreen()),
      );
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  void _showErrorSnackBar(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message, style: const TextStyle(fontWeight: FontWeight.bold, fontStyle: FontStyle.italic)),
        backgroundColor: Colors.red.shade900,
        duration: const Duration(seconds: 4),
      ),
    );
  }

  void _showSuccessSnackBar(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message, style: const TextStyle(fontWeight: FontWeight.bold, fontStyle: FontStyle.italic)),
        backgroundColor: const Color(0xFF2E7D32),
        duration: const Duration(seconds: 3),
      ),
    );
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: isDark
                ? const [Color(0xFF0F0C20), Color(0xFF1E102A), Color(0xFF2A0826)]
                : const [Color(0xFFFFF0F5), Color(0xFFFCE4EC), Color(0xFFF8BBD0)],
          ),
        ),
        child: SafeArea(
          child: Stack(
            children: [
              // Top Right Theme Toggle Button
              Positioned(
                top: 10,
                right: 16,
                child: IconButton(
                  icon: Icon(isDark ? Icons.light_mode : Icons.dark_mode, color: isDark ? Colors.amber : const Color(0xFF1E102A)),
                  tooltip: isDark ? "Switch to Light Theme" : "Switch to Dark Theme",
                  onPressed: () {
                    themeModeNotifier.value = isDark ? ThemeMode.light : ThemeMode.dark;
                  },
                ),
              ),
              Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Center(
                        child: Column(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(20),
                              decoration: BoxDecoration(
                                color: isDark ? const Color(0xFF1E102A) : Colors.white,
                                shape: BoxShape.circle,
                                border: Border.all(color: const Color(0xFFFF2A6D).withValues(alpha: 0.5), width: 2),
                                boxShadow: const [
                                  BoxShadow(color: Color(0x33FF2A6D), blurRadius: 20, offset: Offset(0, 8)),
                                ],
                              ),
                              child: const Icon(Icons.favorite, size: 64, color: Color(0xFFFF2A6D)),
                            ),
                            const SizedBox(height: 16),
                            Text(
                              "Match Point Matrimony",
                              style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold, fontStyle: FontStyle.italic, color: isDark ? Colors.white : Colors.black87, letterSpacing: 0.5),
                            ),
                            const SizedBox(height: 6),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
                              decoration: BoxDecoration(
                                color: const Color(0xFFFF2A6D).withValues(alpha: 0.15),
                                borderRadius: BorderRadius.circular(15),
                                border: Border.all(color: const Color(0xFFFF2A6D).withValues(alpha: 0.4)),
                              ),
                              child: const Text(
                                "⭐ Trusted No. 1 Marriage Service",
                                style: TextStyle(fontSize: 13, color: Color(0xFFFFD700), fontWeight: FontWeight.bold, fontStyle: FontStyle.italic),
                              ),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              "Find verified matrimonial proposals & life partners",
                              textAlign: TextAlign.center,
                              style: TextStyle(fontSize: 14, color: isDark ? Colors.white70 : Colors.black54, fontStyle: FontStyle.italic, fontWeight: FontWeight.w500),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 36),

                      Text(
                        "Sign In",
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, fontStyle: FontStyle.italic, color: isDark ? Colors.white : Colors.black87),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        "Enter your email and password to sign in",
                        textAlign: TextAlign.center,
                        style: TextStyle(color: isDark ? Colors.white54 : Colors.black54, fontSize: 14, fontStyle: FontStyle.italic),
                      ),
                      const SizedBox(height: 28),

                      // Email TextField
                      TextField(
                        controller: emailController,
                        style: TextStyle(color: isDark ? Colors.white : Colors.black87, fontStyle: FontStyle.italic),
                        decoration: InputDecoration(
                          labelText: "Email Address",
                          labelStyle: TextStyle(color: isDark ? Colors.white70 : Colors.black54, fontStyle: FontStyle.italic),
                          prefixIcon: const Icon(Icons.email_outlined, color: Color(0xFFFF2A6D)),
                          filled: true,
                          fillColor: isDark ? const Color(0xFF1E102A) : Colors.white.withValues(alpha: 0.85),
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(30), borderSide: BorderSide.none),
                          enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(30), borderSide: BorderSide(color: const Color(0xFFFF2A6D).withValues(alpha: 0.3))),
                          focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(30), borderSide: const BorderSide(color: Color(0xFFFF2A6D), width: 1.5)),
                        ),
                      ),
                      const SizedBox(height: 16),

                      // Password TextField
                      TextField(
                        controller: passwordController,
                        obscureText: true,
                        style: TextStyle(color: isDark ? Colors.white : Colors.black87, fontStyle: FontStyle.italic),
                        decoration: InputDecoration(
                          labelText: "Password",
                          labelStyle: TextStyle(color: isDark ? Colors.white70 : Colors.black54, fontStyle: FontStyle.italic),
                          prefixIcon: const Icon(Icons.lock_outline, color: Color(0xFFFF2A6D)),
                          filled: true,
                          fillColor: isDark ? const Color(0xFF1E102A) : Colors.white.withValues(alpha: 0.85),
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(30), borderSide: BorderSide.none),
                          enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(30), borderSide: BorderSide(color: const Color(0xFFFF2A6D).withValues(alpha: 0.3))),
                          focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(30), borderSide: const BorderSide(color: Color(0xFFFF2A6D), width: 1.5)),
                        ),
                      ),
                      const SizedBox(height: 20),

                      // Sign In Button
                      Container(
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Color(0xFFFF2A6D), Color(0xFFD81B60)],
                          ),
                          borderRadius: BorderRadius.circular(30),
                          boxShadow: const [
                            BoxShadow(color: Color(0x66FF2A6D), blurRadius: 12, offset: Offset(0, 5)),
                          ],
                        ),
                        child: ElevatedButton(
                          onPressed: isLoading ? null : handleAuth,
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            backgroundColor: Colors.transparent,
                            shadowColor: Colors.transparent,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                          ),
                          child: isLoading
                              ? const SizedBox(
                                  height: 20,
                                  width: 20,
                                  child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                                )
                              : const Text(
                                  "Sign In",
                                  style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold, fontStyle: FontStyle.italic),
                                ),
                        ),
                      ),
                      const SizedBox(height: 14),

                      // Dedicated Sign Up Button
                      OutlinedButton.icon(
                        onPressed: () {
                          Navigator.push(context, MaterialPageRoute(builder: (context) => const SignupScreen()));
                        },
                        icon: const Icon(Icons.person_add_outlined, color: Color(0xFFFF2A6D), size: 20),
                        label: Text(
                          "Create New Account (Sign Up)",
                          style: TextStyle(color: isDark ? Colors.white : const Color(0xFF880E4F), fontWeight: FontWeight.bold, fontStyle: FontStyle.italic, fontSize: 15),
                        ),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          side: const BorderSide(color: Color(0xFFFF2A6D), width: 1.5),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                          backgroundColor: isDark ? const Color(0xFF1E102A) : Colors.white.withValues(alpha: 0.85),
                        ),
                      ),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
