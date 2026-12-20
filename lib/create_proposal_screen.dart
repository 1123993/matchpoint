import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'main.dart';
import 'home_screen.dart';

class CreateProposalScreen extends StatefulWidget {
  const CreateProposalScreen({Key? key}) : super(key: key);

  @override
  State<CreateProposalScreen> createState() => _CreateProposalScreenState();
}

class _CreateProposalScreenState extends State<CreateProposalScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController nameController = TextEditingController();
  final TextEditingController ageController = TextEditingController(text: "24");
  final TextEditingController phoneController =
  TextEditingController(text: "+92 3");
  final TextEditingController casteController = TextEditingController();
  final TextEditingController educationController = TextEditingController();
  final TextEditingController professionController = TextEditingController();
  final TextEditingController incomeController =
  TextEditingController(text: "PKR 150,000 / month");
  final TextEditingController cityController =
  TextEditingController(text: "Peshawar, KPK");
  final TextEditingController requirementsController = TextEditingController();

  String _profileCreatedFor = 'Self';
  String _gender = 'Bride (Female)';
  String _religion = 'Islam (Sunni)';
  String _motherTongue = 'Pashto';
  String _maritalStatus = 'Never Married';
  bool _isSubmitting = false;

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
    'English'
  ];
  final List<String> _maritalStatuses = [
    'Never Married',
    'Divorced',
    'Widowed'
  ];

  Future<void> _submitProposal() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSubmitting = true);

    try {
      final name = nameController.text.trim();
      final phone = phoneController.text.trim();
      final age = int.tryParse(ageController.text.trim()) ?? 24;
      final caste = casteController.text.trim().isEmpty
          ? "Pashtun"
          : casteController.text.trim();
      final education = educationController.text.trim().isEmpty
          ? "Graduate"
          : educationController.text.trim();
      final profession = professionController.text.trim().isEmpty
          ? "Professional"
          : professionController.text.trim();
      final city = cityController.text.trim().isEmpty
          ? "Peshawar, KPK"
          : cityController.text.trim();
      final creatorUid = FirebaseAuth.instance.currentUser?.uid ?? "guest";

      final proposalData = {
        "fullName": name,
        "phoneNumber": phone,
        "age": age,
        "gender": _gender,
        "profileCreatedFor": _profileCreatedFor,
        "caste": caste,
        "religion": _religion,
        "language": _motherTongue,
        "maritalStatus": _maritalStatus,
        "education": education,
        "profession": profession,
        "income": incomeController.text.trim(),
        "location": city,
        "requirements": requirementsController.text.trim(),
        "createdByUid": creatorUid,
        "matchScore": 92,
        "profilePicUrl": _gender.contains("Female")
            ? "https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=500&q=80"
            : "https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=500&q=80",
        "personalInfo":
        "Proposal for $_profileCreatedFor • Age: $age • Mother Tongue: $_motherTongue • Income: ${incomeController.text.trim()} • City: $city • Requirements: ${requirementsController.text.trim()}",
        "createdAt": FieldValue.serverTimestamp(),
      };

      await FirebaseFirestore.instance.collection('1').add(proposalData);

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
              "Rishta Proposal Created & Saved to Cloud Firestore Collection '1'!"),
          backgroundColor: Color(0xFF2E7D32),
          duration: Duration(seconds: 3),
        ),
      );

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const HomeScreen()),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
            content: Text("Error creating proposal: $e"),
            backgroundColor: Colors.red),
      );
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }

  @override
  void dispose() {
    nameController.dispose();
    ageController.dispose();
    phoneController.dispose();
    casteController.dispose();
    educationController.dispose();
    professionController.dispose();
    incomeController.dispose();
    cityController.dispose();
    requirementsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final activeThemeColor = Theme.of(context).primaryColor;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Post / Create Rishta Proposal",
          style: TextStyle(
              fontWeight: FontWeight.bold,
              fontStyle: FontStyle.italic,
              color: Colors.white),
        ),
        backgroundColor:
        isDark ? const Color(0xFF1E102A) : activeThemeColor,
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
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: isDark
                ? const [
              Color(0xFF0F0C20),
              Color(0xFF1E102A),
              Color(0xFF2A0826)
            ]
                : const [
              Color(0xFFFFF0F5),
              Color(0xFFFCE4EC),
              Color(0xFFF8BBD0)
            ],
          ),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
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
                      border: Border.all(color: activeThemeColor, width: 2),
                    ),
                    child: Icon(Icons.add_home_work,
                        size: 48, color: activeThemeColor),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  "Enter Rishta Proposal Details",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      fontStyle: FontStyle.italic,
                      color: isDark ? Colors.white : Colors.black87),
                ),
                const SizedBox(height: 4),
                Text(
                  "Enter full bio-data to post your proposal in verified matches",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      fontSize: 13,
                      color: isDark ? Colors.white70 : Colors.black54,
                      fontStyle: FontStyle.italic),
                ),
                const SizedBox(height: 24),
                Text(
                  "This Rishta Proposal is For:",
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontStyle: FontStyle.italic,
                      fontSize: 15,
                      color: isDark ? Colors.white : Colors.black87),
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
                            fontStyle: FontStyle.italic),
                      ),
                      selected: isSelected,
                      selectedColor: activeThemeColor,
                      backgroundColor:
                      isDark ? const Color(0xFF1E102A) : Colors.white,
                      onSelected: (_) =>
                          setState(() => _profileCreatedFor = relation),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 20),
                TextFormField(
                  controller: nameController,
                  style: TextStyle(
                      color: isDark ? Colors.white : Colors.black87,
                      fontStyle: FontStyle.italic),
                  validator: (val) => val == null || val.trim().isEmpty
                      ? "Candidate name is required"
                      : null,
                  decoration: InputDecoration(
                    labelText: "Candidate Full Name *",
                    labelStyle: TextStyle(
                        color: isDark ? Colors.white70 : Colors.black54,
                        fontStyle: FontStyle.italic),
                    prefixIcon: Icon(Icons.person, color: activeThemeColor),
                    filled: true,
                    fillColor:
                    isDark ? const Color(0xFF1E102A) : Colors.white,
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16)),
                  ),
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: ageController,
                        keyboardType: TextInputType.number,
                        style: TextStyle(
                            color: isDark ? Colors.white : Colors.black87,
                            fontStyle: FontStyle.italic),
                        validator: (val) => val == null || val.trim().isEmpty
                            ? "Required"
                            : null,
                        decoration: InputDecoration(
                          labelText: "Age (Years) *",
                          labelStyle: TextStyle(
                              color: isDark ? Colors.white70 : Colors.black54,
                              fontStyle: FontStyle.italic),
                          prefixIcon: Icon(Icons.cake, color: activeThemeColor),
                          filled: true,
                          fillColor:
                          isDark ? const Color(0xFF1E102A) : Colors.white,
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(16)),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      flex: 2,
                      child: TextFormField(
                        controller: phoneController,
                        keyboardType: TextInputType.phone,
                        style: TextStyle(
                            color: isDark ? Colors.white : Colors.black87,
                            fontStyle: FontStyle.italic),
                        validator: (val) => val == null || val.length < 10
                            ? "Valid phone (+92)"
                            : null,
                        decoration: InputDecoration(
                          labelText: "Phone (+92) *",
                          labelStyle: TextStyle(
                              color: isDark ? Colors.white70 : Colors.black54,
                              fontStyle: FontStyle.italic),
                          prefixIcon: Icon(Icons.phone, color: activeThemeColor),
                          filled: true,
                          fillColor:
                          isDark ? const Color(0xFF1E102A) : Colors.white,
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(16)),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        initialValue: _gender,
                        dropdownColor:
                        isDark ? const Color(0xFF1E102A) : Colors.white,
                        style: TextStyle(
                            color: isDark ? Colors.white : Colors.black87,
                            fontStyle: FontStyle.italic,
                            fontWeight: FontWeight.bold),
                        decoration: InputDecoration(
                          labelText: "Gender",
                          labelStyle: TextStyle(
                              color: isDark ? Colors.white70 : Colors.black54,
                              fontStyle: FontStyle.italic),
                          filled: true,
                          fillColor:
                          isDark ? const Color(0xFF1E102A) : Colors.white,
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(16)),
                        ),
                        items: ['Bride (Female)', 'Groom (Male)']
                            .map((g) =>
                            DropdownMenuItem(value: g, child: Text(g)))
                            .toList(),
                        onChanged: (val) => setState(() => _gender = val!),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        initialValue: _religion,
                        dropdownColor:
                        isDark ? const Color(0xFF1E102A) : Colors.white,
                        style: TextStyle(
                            color: isDark ? Colors.white : Colors.black87,
                            fontStyle: FontStyle.italic,
                            fontWeight: FontWeight.bold),
                        decoration: InputDecoration(
                          labelText: "Religion",
                          labelStyle: TextStyle(
                              color: isDark ? Colors.white70 : Colors.black54,
                              fontStyle: FontStyle.italic),
                          filled: true,
                          fillColor:
                          isDark ? const Color(0xFF1E102A) : Colors.white,
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(16)),
                        ),
                        items: _religions
                            .map((r) =>
                            DropdownMenuItem(value: r, child: Text(r)))
                            .toList(),
                        onChanged: (val) => setState(() => _religion = val!),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: casteController,
                        style: TextStyle(
                            color: isDark ? Colors.white : Colors.black87,
                            fontStyle: FontStyle.italic),
                        decoration: InputDecoration(
                          labelText: "Caste / Tribe",
                          hintText: "Pashtun, Yousafzai...",
                          labelStyle: TextStyle(
                              color: isDark ? Colors.white70 : Colors.black54,
                              fontStyle: FontStyle.italic),
                          filled: true,
                          fillColor:
                          isDark ? const Color(0xFF1E102A) : Colors.white,
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(16)),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        initialValue: _motherTongue,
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
                          filled: true,
                          fillColor:
                          isDark ? const Color(0xFF1E102A) : Colors.white,
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(16)),
                        ),
                        items: _motherTongues
                            .map((m) =>
                            DropdownMenuItem(value: m, child: Text(m)))
                            .toList(),
                        onChanged: (val) =>
                            setState(() => _motherTongue = val!),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: educationController,
                        style: TextStyle(
                            color: isDark ? Colors.white : Colors.black87,
                            fontStyle: FontStyle.italic),
                        decoration: InputDecoration(
                          labelText: "Degree / Education",
                          hintText: "MBBS, M.Phil, BS...",
                          labelStyle: TextStyle(
                              color: isDark ? Colors.white70 : Colors.black54,
                              fontStyle: FontStyle.italic),
                          filled: true,
                          fillColor:
                          isDark ? const Color(0xFF1E102A) : Colors.white,
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(16)),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: TextFormField(
                        controller: professionController,
                        style: TextStyle(
                            color: isDark ? Colors.white : Colors.black87,
                            fontStyle: FontStyle.italic),
                        decoration: InputDecoration(
                          labelText: "Profession",
                          hintText: "Engineer, Doctor...",
                          labelStyle: TextStyle(
                              color: isDark ? Colors.white70 : Colors.black54,
                              fontStyle: FontStyle.italic),
                          filled: true,
                          fillColor:
                          isDark ? const Color(0xFF1E102A) : Colors.white,
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(16)),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: cityController,
                        style: TextStyle(
                            color: isDark ? Colors.white : Colors.black87,
                            fontStyle: FontStyle.italic),
                        decoration: InputDecoration(
                          labelText: "City & Location",
                          labelStyle: TextStyle(
                              color: isDark ? Colors.white70 : Colors.black54,
                              fontStyle: FontStyle.italic),
                          prefixIcon:
                          Icon(Icons.location_city, color: activeThemeColor),
                          filled: true,
                          fillColor:
                          isDark ? const Color(0xFF1E102A) : Colors.white,
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(16)),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        initialValue: _maritalStatus,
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
                          filled: true,
                          fillColor:
                          isDark ? const Color(0xFF1E102A) : Colors.white,
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(16)),
                        ),
                        items: _maritalStatuses
                            .map((ms) =>
                            DropdownMenuItem(value: ms, child: Text(ms)))
                            .toList(),
                        onChanged: (val) =>
                            setState(() => _maritalStatus = val!),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: requirementsController,
                  maxLines: 3,
                  style: TextStyle(
                      color: isDark ? Colors.white : Colors.black87,
                      fontStyle: FontStyle.italic),
                  decoration: InputDecoration(
                    labelText: "Family Requirements & Preferences",
                    hintText:
                    "Looking for cultured Pashtun family from Peshawar or Islamabad...",
                    labelStyle: TextStyle(
                        color: isDark ? Colors.white70 : Colors.black54,
                        fontStyle: FontStyle.italic),
                    prefixIcon: Icon(Icons.notes, color: activeThemeColor),
                    filled: true,
                    fillColor:
                    isDark ? const Color(0xFF1E102A) : Colors.white,
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16)),
                  ),
                ),
                const SizedBox(height: 24),
                SizedBox(
                  height: 52,
                  child: ElevatedButton(
                    onPressed: _isSubmitting ? null : _submitProposal,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: activeThemeColor,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30)),
                      elevation: 3,
                    ),
                    child: _isSubmitting
                        ? const CircularProgressIndicator(color: Colors.white)
                        : const Text(
                      "Post Proposal to Cloud Firestore Collection 1 →",
                      style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          fontStyle: FontStyle.italic,
                          color: Colors.white),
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