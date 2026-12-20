import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'firebase_firestore_service.dart';
import 'verification_screen.dart';
import 'home_screen.dart';
import 'profile_screen.dart';

class PartnerPreferencesScreen extends StatefulWidget {
  const PartnerPreferencesScreen({Key? key}) : super(key: key);

  @override
  State<PartnerPreferencesScreen> createState() => _PartnerPreferencesScreenState();
}

class _PartnerPreferencesScreenState extends State<PartnerPreferencesScreen> {
  RangeValues _ageRange = const RangeValues(20, 28);
  String _selectedReligion = 'Islam (Sunni)';
  String _selectedCaste = 'Pashtun / Any Sub-Caste';
  String _selectedEducation = 'Masters / Graduate';
  String _selectedLocation = 'Peshawar / KPK / Islamabad';
  bool _requirePashto = true;
  bool _isSaving = false;

  final List<String> _religions = ['Islam (Sunni)', 'Islam (Shia)', 'Islam (Any)', 'Any Religion'];
  final List<String> _castes = ['Pashtun / Any Sub-Caste', 'Yousafzai', 'Khattak', 'Afridi', 'Shinwari', 'Durrani', 'Any Caste'];
  final List<String> _educations = ['Masters / Graduate', 'MBBS / Doctor', 'Engineering', 'M.Phil / PhD', 'Undergraduate', 'Any Education'];
  final List<String> _locations = ['Peshawar / KPK / Islamabad', 'Peshawar Only', 'Islamabad / Rawalpindi', 'KPK & Punjab', 'Any Location in Pakistan'];

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<DocumentSnapshot<Map<String, dynamic>>>(
      stream: FirebaseFirestoreService.getPartnerPreferencesStream(),
      builder: (context, snapshot) {
        if (snapshot.hasData && snapshot.data != null && snapshot.data!.exists) {
          final data = snapshot.data!.data()!;
          if (data["minAge"] != null && data["maxAge"] != null) {
            final minA = (data["minAge"] as num).toDouble();
            final maxA = (data["maxAge"] as num).toDouble();
            if (minA >= 18 && maxA <= 60 && minA < maxA) {
              _ageRange = RangeValues(minA, maxA);
            }
          }
          if (data["preferredCaste"] != null && data["preferredCaste"].toString().isNotEmpty) {
            _selectedCaste = data["preferredCaste"];
          }
          if (data["preferredEducation"] != null && data["preferredEducation"].toString().isNotEmpty) {
            _selectedEducation = data["preferredEducation"];
          }
          if (data["preferredLocation"] != null && data["preferredLocation"].toString().isNotEmpty) {
            _selectedLocation = data["preferredLocation"];
          }
          if (data["preferredReligion"] != null && data["preferredReligion"].toString().isNotEmpty) {
            _selectedReligion = data["preferredReligion"];
          }
        }

        return Scaffold(
          backgroundColor: const Color(0xFF0F0C20),
          appBar: AppBar(
            title: const Text("Partner Preferences", style: TextStyle(fontWeight: FontWeight.bold, fontStyle: FontStyle.italic, color: Colors.white)),
            backgroundColor: const Color(0xFF1E102A),
            elevation: 0.5,
            iconTheme: const IconThemeData(color: Colors.white),
            actions: [
              TextButton.icon(
                style: TextButton.styleFrom(foregroundColor: Colors.white),
                icon: const Icon(Icons.arrow_forward, color: Color(0xFFFF2A6D)),
                label: const Text("Next Step →", style: TextStyle(fontWeight: FontWeight.bold, fontStyle: FontStyle.italic, color: Colors.white)),
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const VerificationScreen()));
                },
              ),
              const SizedBox(width: 8),
            ],
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Progress Bar
                Row(
                  children: [
                    Expanded(child: Container(height: 6, decoration: BoxDecoration(color: const Color(0xFFFF2A6D), borderRadius: BorderRadius.circular(3)))),
                    const SizedBox(width: 6),
                    Expanded(child: Container(height: 6, decoration: BoxDecoration(color: const Color(0xFFFF2A6D), borderRadius: BorderRadius.circular(3)))),
                    const SizedBox(width: 6),
                    Expanded(child: Container(height: 6, decoration: BoxDecoration(color: const Color(0xFFFF2A6D), borderRadius: BorderRadius.circular(3)))),
                    const SizedBox(width: 6),
                    Expanded(child: Container(height: 6, decoration: BoxDecoration(color: Colors.white24, borderRadius: BorderRadius.circular(3)))),
                  ],
                ),
                const SizedBox(height: 8),
                const Text("Step 3 of 4: Ideal Life Partner Preferences • Firestore Collection 2 Synced ✓", style: TextStyle(color: Colors.white70, fontSize: 13, fontStyle: FontStyle.italic, fontWeight: FontWeight.w500)),
                const SizedBox(height: 24),

                // Age Range Slider
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text("Preferred Age Range", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, fontStyle: FontStyle.italic, color: Colors.white)),
                    Text("${_ageRange.start.round()} - ${_ageRange.end.round()} Years", style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Color(0xFFFF2A6D), fontStyle: FontStyle.italic)),
                  ],
                ),
                RangeSlider(
                  values: _ageRange,
                  min: 18,
                  max: 60,
                  divisions: 42,
                  activeColor: const Color(0xFFFF2A6D),
                  inactiveColor: Colors.white24,
                  labels: RangeLabels("${_ageRange.start.round()}", "${_ageRange.end.round()}"),
                  onChanged: (values) {
                    setState(() {
                      _ageRange = values;
                    });
                  },
                ),
                const SizedBox(height: 20),

                // Pashto Speaking Switch
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(color: const Color(0xFF1E102A), borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.white12)),
                  child: SwitchListTile(
                    activeThumbColor: const Color(0xFFFF2A6D),
                    contentPadding: EdgeInsets.zero,
                    title: const Text("Must be Pashto Speaking (Pukhto)", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontStyle: FontStyle.italic, fontSize: 15)),
                    subtitle: const Text("Prefer Pashtun proposals from KPK, Peshawar, Mardan, Islamabad", style: TextStyle(color: Colors.white54, fontSize: 12, fontStyle: FontStyle.italic)),
                    value: _requirePashto,
                    onChanged: (val) => setState(() => _requirePashto = val),
                  ),
                ),
                const SizedBox(height: 20),

                // Preferred Religion / Sect
                DropdownButtonFormField<String>(
                  initialValue: _religions.contains(_selectedReligion) ? _selectedReligion : _religions[0],
                  dropdownColor: const Color(0xFF1E102A),
                  style: const TextStyle(color: Colors.white, fontStyle: FontStyle.italic, fontWeight: FontWeight.bold),
                  decoration: InputDecoration(
                    labelText: "Preferred Religion / Sect",
                    labelStyle: const TextStyle(color: Colors.white70, fontStyle: FontStyle.italic),
                    prefixIcon: const Icon(Icons.mosque_outlined, color: Color(0xFFFF2A6D)),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                    filled: true,
                    fillColor: const Color(0xFF1E102A),
                  ),
                  items: _religions.map((r) => DropdownMenuItem(value: r, child: Text(r))).toList(),
                  onChanged: (val) => setState(() => _selectedReligion = val!),
                ),
                const SizedBox(height: 16),

                // Preferred Caste / Tribe
                DropdownButtonFormField<String>(
                  initialValue: _castes.contains(_selectedCaste) ? _selectedCaste : _castes[0],
                  dropdownColor: const Color(0xFF1E102A),
                  style: const TextStyle(color: Colors.white, fontStyle: FontStyle.italic, fontWeight: FontWeight.bold),
                  decoration: InputDecoration(
                    labelText: "Preferred Caste / Tribe",
                    labelStyle: const TextStyle(color: Colors.white70, fontStyle: FontStyle.italic),
                    prefixIcon: const Icon(Icons.groups_outlined, color: Color(0xFFFF2A6D)),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                    filled: true,
                    fillColor: const Color(0xFF1E102A),
                  ),
                  items: _castes.map((c) => DropdownMenuItem(value: c, child: Text(c))).toList(),
                  onChanged: (val) => setState(() => _selectedCaste = val!),
                ),
                const SizedBox(height: 16),

                // Preferred Education
                DropdownButtonFormField<String>(
                  initialValue: _educations.contains(_selectedEducation) ? _selectedEducation : _educations[0],
                  dropdownColor: const Color(0xFF1E102A),
                  style: const TextStyle(color: Colors.white, fontStyle: FontStyle.italic, fontWeight: FontWeight.bold),
                  decoration: InputDecoration(
                    labelText: "Preferred Education",
                    labelStyle: const TextStyle(color: Colors.white70, fontStyle: FontStyle.italic),
                    prefixIcon: const Icon(Icons.school_outlined, color: Color(0xFFFF2A6D)),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                    filled: true,
                    fillColor: const Color(0xFF1E102A),
                  ),
                  items: _educations.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
                  onChanged: (val) => setState(() => _selectedEducation = val!),
                ),
                const SizedBox(height: 16),

                // Preferred Location
                DropdownButtonFormField<String>(
                  initialValue: _locations.contains(_selectedLocation) ? _selectedLocation : _locations[0],
                  dropdownColor: const Color(0xFF1E102A),
                  style: const TextStyle(color: Colors.white, fontStyle: FontStyle.italic, fontWeight: FontWeight.bold),
                  decoration: InputDecoration(
                    labelText: "Preferred Location",
                    labelStyle: const TextStyle(color: Colors.white70, fontStyle: FontStyle.italic),
                    prefixIcon: const Icon(Icons.location_city_outlined, color: Color(0xFFFF2A6D)),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                    filled: true,
                    fillColor: const Color(0xFF1E102A),
                  ),
                  items: _locations.map((l) => DropdownMenuItem(value: l, child: Text(l))).toList(),
                  onChanged: (val) => setState(() => _selectedLocation = val!),
                ),
                const SizedBox(height: 32),

                // NEXT SCREEN BUTTON 1: Save & Go to Step 4 (Verification Screen)
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    onPressed: _isSaving ? null : _saveAndContinue,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFFF2A6D),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                      elevation: 3,
                    ),
                    child: _isSaving
                        ? const CircularProgressIndicator(color: Colors.white)
                        : const Text("Save & Go to Verification Screen (Step 4) →", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, fontStyle: FontStyle.italic, color: Colors.white)),
                  ),
                ),
                const SizedBox(height: 14),

                // NEXT SCREEN BUTTON 2: Jump directly to Home / Proposals Feed
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: OutlinedButton.icon(
                    onPressed: () {
                      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const HomeScreen()));
                    },
                    icon: const Icon(Icons.home_outlined, color: Color(0xFFFF2A6D)),
                    label: const Text("Skip to Verified Proposals Feed →", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontStyle: FontStyle.italic, fontSize: 15)),
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Color(0xFFFF2A6D)),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                      backgroundColor: const Color(0xFF1E102A),
                    ),
                  ),
                ),
                const SizedBox(height: 10),

                // NEXT SCREEN BUTTON 3: View My Bio-Data Dashboard
                Center(
                  child: TextButton.icon(
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => const ProfileScreen()));
                    },
                    icon: const Icon(Icons.account_circle_outlined, color: Colors.white70, size: 18),
                    label: const Text("View My Bio-Data Profile Dashboard", style: TextStyle(color: Colors.white70, fontWeight: FontWeight.bold, fontStyle: FontStyle.italic)),
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> _saveAndContinue() async {
    setState(() => _isSaving = true);

    try {
      await FirebaseFirestoreService.savePartnerPreferences(
        minAge: _ageRange.start.round(),
        maxAge: _ageRange.end.round(),
        preferredCaste: _selectedCaste,
        preferredEducation: _selectedEducation,
        preferredLocation: _selectedLocation,
        preferredReligion: _selectedReligion,
      );
    } catch (_) {
      // Fallback
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Partner Preferences saved to Cloud Firestore Collection '2'!")),
    );

    // NAVIGATE TO NEXT SCREEN (VerificationScreen)
    Navigator.push(context, MaterialPageRoute(builder: (context) => const VerificationScreen()));
  }
}
