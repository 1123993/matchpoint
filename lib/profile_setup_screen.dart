import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'firebase_firestore_service.dart';
import 'main.dart';
import 'login_screen.dart';
import 'photo_upload_screen.dart';
import 'home_screen.dart';

class ProfileSetupScreen extends StatefulWidget {
  const ProfileSetupScreen({Key? key}) : super(key: key);

  @override
  State<ProfileSetupScreen> createState() => _ProfileSetupScreenState();
}

class _ProfileSetupScreenState extends State<ProfileSetupScreen> {
  final _formKey = GlobalKey<FormState>();
  String _profileCreatedFor = 'Self';
  String _selectedGender = 'Male';
  String _selectedReligion = 'Islam (Sunni)';
  String _selectedMotherTongue = 'Pashto';
  String _selectedMaritalStatus = 'Never Married';
  bool _isSaving = false;

  final TextEditingController nameController =
  TextEditingController(text: "Zarak Khan Khattak");
  final TextEditingController phoneController =
  TextEditingController(text: "+92 300 1234567");
  final TextEditingController dobController =
  TextEditingController(text: "15/08/1996");
  final TextEditingController casteController =
  TextEditingController(text: "Pashtun (Khattak / Yousafzai)");
  final TextEditingController cityController =
  TextEditingController(text: "Peshawar, KPK, Pakistan");

  final List<String> _relations = [
    'Self',
    'Son',
    'Daughter',
    'Brother',
    'Sister',
    'Relative'
  ];
  final List<String> _religions = [
    'Islam (Sunni)',
    'Islam (Shia)',
    'Islam (Other)',
    'Christianity',
    'Other'
  ];
  final List<String> _motherTongues = [
    'Pashto',
    'Urdu',
    'Punjabi',
    'Sindhi',
    'Balochi',
    'Saraiki',
    'Hindko',
    'Kashmiri',
    'English'
  ];
  final List<String> _maritalStatuses = [
    'Never Married',
    'Divorced',
    'Widowed',
    'Awaiting Divorce'
  ];

  @override
  void dispose() {
    nameController.dispose();
    phoneController.dispose();
    dobController.dispose();
    casteController.dispose();
    cityController.dispose();
    super.dispose();
  }

  Future<void> _saveAndNext() async {
    if (_isSaving) return;
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSaving = true);

    try {
      final currentEmail = FirebaseAuth.instance.currentUser?.email ?? "";

      await FirebaseFirestoreService.saveUserProfile(
        fullName: nameController.text.trim(),
        phoneNumber: phoneController.text.trim(),
        email: currentEmail,
        caste: casteController.text.trim(),
        religion: _selectedReligion,
        profession: "Software Engineer",
        profilePicUrl: _selectedGender == 'Male'
            ? "https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=500&q=80"
            : "https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=500&q=80",
        personalInfo:
        "Profile for: $_profileCreatedFor, DOB: ${dobController.text.trim()}, Marital Status: $_selectedMaritalStatus, Mother Tongue: $_selectedMotherTongue, Location: ${cityController.text.trim()}",
      );

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Bio-Data saved to Cloud Firestore!"),
          backgroundColor: Color(0xFF2E7D32),
        ),
      );

      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const PhotoUploadScreen()),
      );
    } on FirebaseException catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.message ?? "Firestore error: ${e.code}"),
          backgroundColor: Colors.red.shade800,
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Could not save bio-data: $e"),
          backgroundColor: Colors.red.shade800,
        ),
      );
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor:
      isDark ? const Color(0xFF0F0C20) : const Color(0xFFFFF0F5),
      appBar: AppBar(
        title: const Text(
          "Create Marriage Bio-Data",
          style: TextStyle(
              fontWeight: FontWeight.bold,
              fontStyle: FontStyle.italic,
              color: Colors.white),
        ),
        backgroundColor:
        isDark ? const Color(0xFF1E102A) : const Color(0xFFD81B60),
        elevation: 0.5,
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          IconButton(
            icon: Icon(isDark ? Icons.light_mode : Icons.dark_mode,
                color: Colors.white),
            tooltip: "Toggle Theme",
            onPressed: () {
              themeModeNotifier.value =
              isDark ? ThemeMode.light : ThemeMode.dark;
            },
          ),
          TextButton.icon(
            style: TextButton.styleFrom(foregroundColor: Colors.white),
            icon: const Icon(Icons.login, size: 18),
            label: const Text("Sign In",
                style: TextStyle(
                    fontWeight: FontWeight.bold, fontStyle: FontStyle.italic)),
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => const LoginScreen()),
                    (route) => false,
              );
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                      child: Container(
                          height: 6,
                          decoration: BoxDecoration(
                              color: const Color(0xFFFF2A6D),
                              borderRadius: BorderRadius.circular(3)))),
                  const SizedBox(width: 6),
                  Expanded(
                      child: Container(
                          height: 6,
                          decoration: BoxDecoration(
                              color: isDark ? Colors.white24 : Colors.black12,
                              borderRadius: BorderRadius.circular(3)))),
                  const SizedBox(width: 6),
                  Expanded(
                      child: Container(
                          height: 6,
                          decoration: BoxDecoration(
                              color: isDark ? Colors.white24 : Colors.black12,
                              borderRadius: BorderRadius.circular(3)))),
                  const SizedBox(width: 6),
                  Expanded(
                      child: Container(
                          height: 6,
                          decoration: BoxDecoration(
                              color: isDark ? Colors.white24 : Colors.black12,
                              borderRadius: BorderRadius.circular(3)))),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                "Step 1 of 4: Personal Matrimonial Bio-Data • Firestore Synced ✓",
                style: TextStyle(
                    color: isDark ? Colors.white70 : Colors.black54,
                    fontSize: 13,
                    fontStyle: FontStyle.italic,
                    fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 24),

              Text(
                "This Matrimony Profile is for:",
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    fontStyle: FontStyle.italic,
                    color: isDark ? Colors.white : Colors.black87),
              ),
              const SizedBox(height: 12),

              Wrap(
                spacing: 10,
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
                          fontStyle: FontStyle.italic),
                    ),
                    selected: isSelected,
                    selectedColor: const Color(0xFFFF2A6D),
                    backgroundColor:
                    isDark ? const Color(0xFF1E102A) : Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                      side: BorderSide(
                          color: isSelected
                              ? const Color(0xFFFF2A6D)
                              : Colors.black12),
                    ),
                    onSelected: (_) =>
                        setState(() => _profileCreatedFor = relation),
                  );
                }).toList(),
              ),
              const SizedBox(height: 24),

              TextFormField(
                controller: nameController,
                style: TextStyle(
                    color: isDark ? Colors.white : Colors.black87,
                    fontStyle: FontStyle.italic),
                validator: (val) => val == null || val.trim().isEmpty
                    ? "Please enter candidate name"
                    : null,
                decoration: InputDecoration(
                  labelText: "Candidate Full Name",
                  labelStyle: TextStyle(
                      color: isDark ? Colors.white70 : Colors.black54,
                      fontStyle: FontStyle.italic),
                  prefixIcon: const Icon(Icons.person_outline,
                      color: Color(0xFFFF2A6D)),
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12)),
                  filled: true,
                  fillColor:
                  isDark ? const Color(0xFF1E102A) : Colors.white,
                ),
              ),
              const SizedBox(height: 16),

              TextFormField(
                controller: phoneController,
                keyboardType: TextInputType.phone,
                style: TextStyle(
                    color: isDark ? Colors.white : Colors.black87,
                    fontStyle: FontStyle.italic),
                validator: (val) => val == null || val.trim().length < 10
                    ? "Please enter valid phone number"
                    : null,
                decoration: InputDecoration(
                  labelText: "Mobile Number (Pakistan +92)",
                  labelStyle: TextStyle(
                      color: isDark ? Colors.white70 : Colors.black54,
                      fontStyle: FontStyle.italic),
                  prefixIcon:
                  const Icon(Icons.phone_outlined, color: Color(0xFFFF2A6D)),
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12)),
                  filled: true,
                  fillColor:
                  isDark ? const Color(0xFF1E102A) : Colors.white,
                ),
              ),
              const SizedBox(height: 16),

              TextFormField(
                controller: dobController,
                style: TextStyle(
                    color: isDark ? Colors.white : Colors.black87,
                    fontStyle: FontStyle.italic),
                decoration: InputDecoration(
                  labelText: "Date of Birth",
                  labelStyle: TextStyle(
                      color: isDark ? Colors.white70 : Colors.black54,
                      fontStyle: FontStyle.italic),
                  prefixIcon:
                  const Icon(Icons.cake_outlined, color: Color(0xFFFF2A6D)),
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12)),
                  filled: true,
                  fillColor:
                  isDark ? const Color(0xFF1E102A) : Colors.white,
                ),
              ),
              const SizedBox(height: 20),

              Text(
                "Gender",
                style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    fontStyle: FontStyle.italic,
                    color: isDark ? Colors.white : Colors.black87),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () =>
                          setState(() => _selectedGender = 'Male'),
                      icon: Icon(Icons.male,
                          color: _selectedGender == 'Male'
                              ? const Color(0xFFFF2A6D)
                              : Colors.grey),
                      label: Text(
                        "Groom (Male)",
                        style: TextStyle(
                            color: _selectedGender == 'Male'
                                ? const Color(0xFFFF2A6D)
                                : (isDark
                                ? Colors.white70
                                : Colors.black87),
                            fontWeight: FontWeight.bold,
                            fontStyle: FontStyle.italic),
                      ),
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(
                            color: _selectedGender == 'Male'
                                ? const Color(0xFFFF2A6D)
                                : Colors.grey.shade400,
                            width: 1.5),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        backgroundColor:
                        isDark ? const Color(0xFF1E102A) : Colors.white,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () =>
                          setState(() => _selectedGender = 'Female'),
                      icon: Icon(Icons.female,
                          color: _selectedGender == 'Female'
                              ? const Color(0xFFFF2A6D)
                              : Colors.grey),
                      label: Text(
                        "Bride (Female)",
                        style: TextStyle(
                            color: _selectedGender == 'Female'
                                ? const Color(0xFFFF2A6D)
                                : (isDark
                                ? Colors.white70
                                : Colors.black87),
                            fontWeight: FontWeight.bold,
                            fontStyle: FontStyle.italic),
                      ),
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(
                            color: _selectedGender == 'Female'
                                ? const Color(0xFFFF2A6D)
                                : Colors.grey.shade400,
                            width: 1.5),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        backgroundColor:
                        isDark ? const Color(0xFF1E102A) : Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              DropdownButtonFormField<String>(
                value: _selectedMotherTongue,
                dropdownColor:
                isDark ? const Color(0xFF1E102A) : Colors.white,
                style: TextStyle(
                    color: isDark ? Colors.white : Colors.black87,
                    fontStyle: FontStyle.italic,
                    fontWeight: FontWeight.bold),
                decoration: InputDecoration(
                  labelText: "Mother Tongue",
                  labelStyle: TextStyle(
                      color: isDark ? Colors.white70 : Colors.black54,
                      fontStyle: FontStyle.italic),
                  prefixIcon:
                  const Icon(Icons.translate, color: Color(0xFFFF2A6D)),
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12)),
                  filled: true,
                  fillColor:
                  isDark ? const Color(0xFF1E102A) : Colors.white,
                ),
                items: _motherTongues
                    .map((m) => DropdownMenuItem(value: m, child: Text(m)))
                    .toList(),
                onChanged: (val) {
                  if (val != null) setState(() => _selectedMotherTongue = val);
                },
              ),
              const SizedBox(height: 16),

              DropdownButtonFormField<String>(
                value: _selectedReligion,
                dropdownColor:
                isDark ? const Color(0xFF1E102A) : Colors.white,
                style: TextStyle(
                    color: isDark ? Colors.white : Colors.black87,
                    fontStyle: FontStyle.italic,
                    fontWeight: FontWeight.bold),
                decoration: InputDecoration(
                  labelText: "Religion / Sect",
                  labelStyle: TextStyle(
                      color: isDark ? Colors.white70 : Colors.black54,
                      fontStyle: FontStyle.italic),
                  prefixIcon: const Icon(Icons.mosque_outlined,
                      color: Color(0xFFFF2A6D)),
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12)),
                  filled: true,
                  fillColor:
                  isDark ? const Color(0xFF1E102A) : Colors.white,
                ),
                items: _religions
                    .map((r) => DropdownMenuItem(value: r, child: Text(r)))
                    .toList(),
                onChanged: (val) {
                  if (val != null) setState(() => _selectedReligion = val);
                },
              ),
              const SizedBox(height: 16),

              TextFormField(
                controller: casteController,
                style: TextStyle(
                    color: isDark ? Colors.white : Colors.black87,
                    fontStyle: FontStyle.italic),
                decoration: InputDecoration(
                  labelText: "Caste / Tribe / Sub-Caste",
                  labelStyle: TextStyle(
                      color: isDark ? Colors.white70 : Colors.black54,
                      fontStyle: FontStyle.italic),
                  prefixIcon: const Icon(Icons.groups_outlined,
                      color: Color(0xFFFF2A6D)),
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12)),
                  filled: true,
                  fillColor:
                  isDark ? const Color(0xFF1E102A) : Colors.white,
                ),
              ),
              const SizedBox(height: 16),

              TextFormField(
                controller: cityController,
                style: TextStyle(
                    color: isDark ? Colors.white : Colors.black87,
                    fontStyle: FontStyle.italic),
                decoration: InputDecoration(
                  labelText: "City & Country",
                  labelStyle: TextStyle(
                      color: isDark ? Colors.white70 : Colors.black54,
                      fontStyle: FontStyle.italic),
                  prefixIcon: const Icon(Icons.location_city_outlined,
                      color: Color(0xFFFF2A6D)),
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12)),
                  filled: true,
                  fillColor:
                  isDark ? const Color(0xFF1E102A) : Colors.white,
                ),
              ),
              const SizedBox(height: 16),

              DropdownButtonFormField<String>(
                value: _selectedMaritalStatus,
                dropdownColor:
                isDark ? const Color(0xFF1E102A) : Colors.white,
                style: TextStyle(
                    color: isDark ? Colors.white : Colors.black87,
                    fontStyle: FontStyle.italic,
                    fontWeight: FontWeight.bold),
                decoration: InputDecoration(
                  labelText: "Marital Status",
                  labelStyle: TextStyle(
                      color: isDark ? Colors.white70 : Colors.black54,
                      fontStyle: FontStyle.italic),
                  prefixIcon: const Icon(Icons.favorite_border,
                      color: Color(0xFFFF2A6D)),
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12)),
                  filled: true,
                  fillColor:
                  isDark ? const Color(0xFF1E102A) : Colors.white,
                ),
                items: _maritalStatuses
                    .map((ms) => DropdownMenuItem(value: ms, child: Text(ms)))
                    .toList(),
                onChanged: (val) {
                  if (val != null) {
                    setState(() => _selectedMaritalStatus = val);
                  }
                },
              ),
              const SizedBox(height: 32),

              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: _isSaving ? null : _saveAndNext,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFFF2A6D),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30)),
                    elevation: 3,
                  ),
                  child: _isSaving
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text(
                    "Save to Firestore & Continue →",
                    style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        fontStyle: FontStyle.italic,
                        color: Colors.white),
                  ),
                ),
              ),
              const SizedBox(height: 16),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Already have a Registered Account? ",
                    style: TextStyle(
                        color: isDark ? Colors.white70 : Colors.black87,
                        fontSize: 13,
                        fontStyle: FontStyle.italic),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const LoginScreen()),
                            (route) => false,
                      );
                    },
                    child: const Text(
                      "Sign In Here",
                      style: TextStyle(
                          color: Color(0xFFFF2A6D),
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                          fontStyle: FontStyle.italic),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),

              Center(
                child: TextButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const HomeScreen()),
                    );
                  },
                  child: const Text(
                    "Skip to Verified Proposals Feed →",
                    style: TextStyle(
                        color: Color(0xFFFF2A6D),
                        fontWeight: FontWeight.bold,
                        fontStyle: FontStyle.italic),
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}