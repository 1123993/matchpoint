import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'firebase_firestore_service.dart';
import 'profile_setup_screen.dart';
import 'main.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({Key? key}) : super(key: key);

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController(text: "+92 ");
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();
  final TextEditingController casteController = TextEditingController();
  final TextEditingController cityController = TextEditingController(text: "Peshawar, KPK");

  String _profileCreatedFor = 'Self';
  String _gender = 'Bride (Female)';
  String _religion = 'Islam (Sunni)';
  String _motherTongue = 'Pashto';
  bool _isLoading = false;
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  final List<String> _relations = ['Self', 'Son', 'Daughter', 'Brother', 'Sister', 'Relative'];
  final List<String> _religions = ['Islam (Sunni)', 'Islam (Shia)', 'Islam (Other)', 'Christianity', 'Other'];
  final List<String> _motherTongues = ['Pashto', 'Urdu', 'Punjabi', 'Sindhi', 'Balochi', 'English'];

  Future<void> _handleSignup() async {
    if (!_formKey.currentState!.validate()) return;

    final email = emailController.text.trim();
    final password = passwordController.text.trim();
    final confirmPassword = confirmPasswordController.text.trim();

    if (password != confirmPassword) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Passwords do not match! Please check again.")),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      try {
        await FirebaseAuth.instance
            .createUserWithEmailAndPassword(
          email: email,
          password: password,
        )
            .timeout(const Duration(seconds: 10));
      } on FirebaseAuthException catch (e) {
        if (e.code == 'email-already-in-use') {
          await FirebaseAuth.instance.signInWithEmailAndPassword(
            email: email,
            password: password,
          );
        } else {
          if (!mounted) return;
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(e.message ?? "Signup failed (${e.code})"),
              backgroundColor: Colors.red.shade800,
            ),
          );
          return;
        }
      }

      await FirebaseFirestoreService.saveUserProfile(
        fullName: fullNameController.text.trim().isEmpty
            ? (email.contains('@') ? email.split('@').first : "User")
            : fullNameController.text.trim(),
        phoneNumber: phoneController.text.trim(),
        email: email,
        caste: casteController.text.trim().isEmpty ? "Pashtun" : casteController.text.trim(),
        religion: _religion,
        profession: "Professional",
        profilePicUrl: _gender.contains("Female")
            ? "https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=500&q=80"
            : "https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=500&q=80",
        personalInfo:
        "Profile for $_profileCreatedFor, Mother Tongue: $_motherTongue, City: ${cityController.text.trim()}",
      );

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Account registered and profile saved to Firestore!"),
          backgroundColor: Color(0xFF2E7D32),
          duration: Duration(seconds: 3),
        ),
      );

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const ProfileSetupScreen()),
      );
    } on FirebaseException catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.message ?? "Firebase error: ${e.code}"),
          backgroundColor: Colors.red.shade800,
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Something went wrong: $e"),
          backgroundColor: Colors.red.shade800,
        ),
      );
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  void dispose() {
    fullNameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    casteController.dispose();
    cityController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Create Marriage Account",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontStyle: FontStyle.italic,
            color: isDark ? Colors.white : Colors.black87,
          ),
        ),
        backgroundColor: isDark ? const Color(0xFF1E102A) : Colors.white,
        elevation: 0.5,
        actions: [
          IconButton(
            icon: Icon(
              isDark ? Icons.light_mode : Icons.dark_mode,
              color: isDark ? Colors.amber : const Color(0xFF1E102A),
            ),
            tooltip: "Toggle Theme",
            onPressed: () {
              themeModeNotifier.value = isDark ? ThemeMode.light : ThemeMode.dark;
            },
          ),
        ],
      ),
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
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Center(
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: isDark ? const Color(0xFF1E102A) : Colors.white,
                      shape: BoxShape.circle,
                      border: Border.all(color: const Color(0xFFFF2A6D), width: 2),
                    ),
                    child: const Icon(Icons.person_add, size: 48, color: Color(0xFFFF2A6D)),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  "Register Matrimony Account",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    fontStyle: FontStyle.italic,
                    color: isDark ? Colors.white : Colors.black87,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  "Create verified bio-data & save directly to Cloud Firestore",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 13,
                    color: isDark ? Colors.white70 : Colors.black54,
                    fontStyle: FontStyle.italic,
                  ),
                ),
                const SizedBox(height: 24),

                // Profile Created For
                Text(
                  "This Profile is For:",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontStyle: FontStyle.italic,
                    fontSize: 15,
                    color: isDark ? Colors.white : Colors.black87,
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: _relations.map((relation) {
                    final isSelected = _profileCreatedFor == relation;
                    return ChoiceChip(
                      label: Text(
                        relation,
                        style: TextStyle(
                          color: isSelected
                              ? Colors.white
                              : (isDark ? Colors.white70 : Colors.black87),
                          fontWeight: FontWeight.bold,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                      selected: isSelected,
                      selectedColor: const Color(0xFFFF2A6D),
                      backgroundColor: isDark ? const Color(0xFF1E102A) : Colors.white,
                      onSelected: (_) => setState(() => _profileCreatedFor = relation),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 20),

                // Full Name
                TextFormField(
                  controller: fullNameController,
                  style: TextStyle(
                    color: isDark ? Colors.white : Colors.black87,
                    fontStyle: FontStyle.italic,
                  ),
                  decoration: InputDecoration(
                    labelText: "Candidate Full Name",
                    labelStyle: TextStyle(
                      color: isDark ? Colors.white70 : Colors.black54,
                      fontStyle: FontStyle.italic,
                    ),
                    prefixIcon: const Icon(Icons.person, color: Color(0xFFFF2A6D)),
                    filled: true,
                    fillColor: isDark ? const Color(0xFF1E102A) : Colors.white,
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
                  ),
                ),
                const SizedBox(height: 14),

                // Email
                TextFormField(
                  controller: emailController,
                  keyboardType: TextInputType.emailAddress,
                  style: TextStyle(
                    color: isDark ? Colors.white : Colors.black87,
                    fontStyle: FontStyle.italic,
                  ),
                  validator: (val) =>
                  val == null || !val.contains('@') ? "Enter a valid email" : null,
                  decoration: InputDecoration(
                    labelText: "Email Address *",
                    labelStyle: TextStyle(
                      color: isDark ? Colors.white70 : Colors.black54,
                      fontStyle: FontStyle.italic,
                    ),
                    prefixIcon: const Icon(Icons.email, color: Color(0xFFFF2A6D)),
                    filled: true,
                    fillColor: isDark ? const Color(0xFF1E102A) : Colors.white,
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
                  ),
                ),
                const SizedBox(height: 14),

                // Phone
                TextFormField(
                  controller: phoneController,
                  keyboardType: TextInputType.phone,
                  style: TextStyle(
                    color: isDark ? Colors.white : Colors.black87,
                    fontStyle: FontStyle.italic,
                  ),
                  validator: (val) =>
                  val == null || val.length < 10 ? "Enter valid phone (+92)" : null,
                  decoration: InputDecoration(
                    labelText: "Mobile Phone (+92) *",
                    labelStyle: TextStyle(
                      color: isDark ? Colors.white70 : Colors.black54,
                      fontStyle: FontStyle.italic,
                    ),
                    prefixIcon: const Icon(Icons.phone, color: Color(0xFFFF2A6D)),
                    filled: true,
                    fillColor: isDark ? const Color(0xFF1E102A) : Colors.white,
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
                  ),
                ),
                const SizedBox(height: 14),

                // Gender & Religion Dropdowns
                Row(
                  children: [
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        value: _gender,
                        dropdownColor: isDark ? const Color(0xFF1E102A) : Colors.white,
                        style: TextStyle(
                          color: isDark ? Colors.white : Colors.black87,
                          fontStyle: FontStyle.italic,
                          fontWeight: FontWeight.bold,
                        ),
                        decoration: InputDecoration(
                          labelText: "Gender",
                          labelStyle: TextStyle(
                            color: isDark ? Colors.white70 : Colors.black54,
                            fontStyle: FontStyle.italic,
                          ),
                          filled: true,
                          fillColor: isDark ? const Color(0xFF1E102A) : Colors.white,
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
                        ),
                        items: ['Bride (Female)', 'Groom (Male)']
                            .map((g) => DropdownMenuItem(value: g, child: Text(g)))
                            .toList(),
                        onChanged: (val) {
                          if (val != null) setState(() => _gender = val);
                        },
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        value: _religion,
                        dropdownColor: isDark ? const Color(0xFF1E102A) : Colors.white,
                        style: TextStyle(
                          color: isDark ? Colors.white : Colors.black87,
                          fontStyle: FontStyle.italic,
                          fontWeight: FontWeight.bold,
                        ),
                        decoration: InputDecoration(
                          labelText: "Religion",
                          labelStyle: TextStyle(
                            color: isDark ? Colors.white70 : Colors.black54,
                            fontStyle: FontStyle.italic,
                          ),
                          filled: true,
                          fillColor: isDark ? const Color(0xFF1E102A) : Colors.white,
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
                        ),
                        items: _religions
                            .map((r) => DropdownMenuItem(value: r, child: Text(r)))
                            .toList(),
                        onChanged: (val) {
                          if (val != null) setState(() => _religion = val);
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),

                // Caste & Mother Tongue
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: casteController,
                        style: TextStyle(
                          color: isDark ? Colors.white : Colors.black87,
                          fontStyle: FontStyle.italic,
                        ),
                        decoration: InputDecoration(
                          labelText: "Caste / Tribe",
                          hintText: "Pashtun, Yousafzai...",
                          labelStyle: TextStyle(
                            color: isDark ? Colors.white70 : Colors.black54,
                            fontStyle: FontStyle.italic,
                          ),
                          filled: true,
                          fillColor: isDark ? const Color(0xFF1E102A) : Colors.white,
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        value: _motherTongue,
                        dropdownColor: isDark ? const Color(0xFF1E102A) : Colors.white,
                        style: TextStyle(
                          color: isDark ? Colors.white : Colors.black87,
                          fontStyle: FontStyle.italic,
                          fontWeight: FontWeight.bold,
                        ),
                        decoration: InputDecoration(
                          labelText: "Mother Tongue",
                          labelStyle: TextStyle(
                            color: isDark ? Colors.white70 : Colors.black54,
                            fontStyle: FontStyle.italic,
                          ),
                          filled: true,
                          fillColor: isDark ? const Color(0xFF1E102A) : Colors.white,
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
                        ),
                        items: _motherTongues
                            .map((m) => DropdownMenuItem(value: m, child: Text(m)))
                            .toList(),
                        onChanged: (val) {
                          if (val != null) setState(() => _motherTongue = val);
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),

                // City
                TextFormField(
                  controller: cityController,
                  style: TextStyle(
                    color: isDark ? Colors.white : Colors.black87,
                    fontStyle: FontStyle.italic,
                  ),
                  decoration: InputDecoration(
                    labelText: "City & Location",
                    labelStyle: TextStyle(
                      color: isDark ? Colors.white70 : Colors.black54,
                      fontStyle: FontStyle.italic,
                    ),
                    prefixIcon: const Icon(Icons.location_city, color: Color(0xFFFF2A6D)),
                    filled: true,
                    fillColor: isDark ? const Color(0xFF1E102A) : Colors.white,
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
                  ),
                ),
                const SizedBox(height: 14),

                // Password
                TextFormField(
                  controller: passwordController,
                  obscureText: _obscurePassword,
                  style: TextStyle(
                    color: isDark ? Colors.white : Colors.black87,
                    fontStyle: FontStyle.italic,
                  ),
                  validator: (val) => val == null || val.length < 6
                      ? "Password must be at least 6 characters"
                      : null,
                  decoration: InputDecoration(
                    labelText: "Password *",
                    labelStyle: TextStyle(
                      color: isDark ? Colors.white70 : Colors.black54,
                      fontStyle: FontStyle.italic,
                    ),
                    prefixIcon: const Icon(Icons.lock, color: Color(0xFFFF2A6D)),
                    suffixIcon: IconButton(
                      icon: Icon(
                        _obscurePassword ? Icons.visibility_off : Icons.visibility,
                        color: Colors.grey,
                      ),
                      onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
                    ),
                    filled: true,
                    fillColor: isDark ? const Color(0xFF1E102A) : Colors.white,
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
                  ),
                ),
                const SizedBox(height: 14),

                // Confirm Password
                TextFormField(
                  controller: confirmPasswordController,
                  obscureText: _obscureConfirmPassword,
                  style: TextStyle(
                    color: isDark ? Colors.white : Colors.black87,
                    fontStyle: FontStyle.italic,
                  ),
                  validator: (val) =>
                  val == null || val.isEmpty ? "Confirm your password" : null,
                  decoration: InputDecoration(
                    labelText: "Confirm Password *",
                    labelStyle: TextStyle(
                      color: isDark ? Colors.white70 : Colors.black54,
                      fontStyle: FontStyle.italic,
                    ),
                    prefixIcon: const Icon(Icons.lock_outline, color: Color(0xFFFF2A6D)),
                    suffixIcon: IconButton(
                      icon: Icon(
                        _obscureConfirmPassword ? Icons.visibility_off : Icons.visibility,
                        color: Colors.grey,
                      ),
                      onPressed: () =>
                          setState(() => _obscureConfirmPassword = !_obscureConfirmPassword),
                    ),
                    filled: true,
                    fillColor: isDark ? const Color(0xFF1E102A) : Colors.white,
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
                  ),
                ),
                const SizedBox(height: 24),

                // Submit Button
                SizedBox(
                  height: 52,
                  child: ElevatedButton(
                    onPressed: _isLoading ? null : _handleSignup,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFFF2A6D),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                      elevation: 3,
                    ),
                    child: _isLoading
                        ? const CircularProgressIndicator(color: Colors.white)
                        : const Text(
                      "Register & Proceed to Bio-Data Setup →",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        fontStyle: FontStyle.italic,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}