import 'package:flutter/material.dart';

class FilterScreen extends StatefulWidget {
  const FilterScreen({Key? key}) : super(key: key);

  @override
  State<FilterScreen> createState() => _FilterScreenState();
}

class _FilterScreenState extends State<FilterScreen> {
  RangeValues _ageRange = const RangeValues(20, 28);
  String _selectedLanguage = 'Pashto';
  String _selectedReligion = 'Islam (Sunni)';
  String _selectedEducation = 'Any';

  final List<String> _languages = ['Pashto', 'Urdu', 'Punjabi', 'Sindhi', 'Balochi', 'English', 'Any Language'];
  final List<String> _religions = ['Islam (Sunni)', 'Islam (Shia)', 'Any Sect'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0C20),
      appBar: AppBar(
        title: const Text("Filter Marriage Proposals", style: TextStyle(fontWeight: FontWeight.bold, fontStyle: FontStyle.italic, color: Colors.white)),
        backgroundColor: const Color(0xFF1E102A),
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          TextButton(
            onPressed: () {
              setState(() {
                _ageRange = const RangeValues(20, 28);
                _selectedLanguage = 'Pashto';
                _selectedReligion = 'Islam (Sunni)';
                _selectedEducation = 'Any';
              });
            },
            child: const Text("Reset", style: TextStyle(color: Color(0xFFFF2A6D), fontWeight: FontWeight.bold, fontStyle: FontStyle.italic)),
          ),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF0F0C20), Color(0xFF1E102A), Color(0xFF2A0826)],
          ),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Age Slider
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("Age Range", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, fontStyle: FontStyle.italic, color: Colors.white)),
                  Text("${_ageRange.start.round()} - ${_ageRange.end.round()} Yrs", style: const TextStyle(fontWeight: FontWeight.bold, fontStyle: FontStyle.italic, color: Color(0xFFFF2A6D))),
                ],
              ),
              RangeSlider(
                values: _ageRange,
                min: 18,
                max: 60,
                divisions: 42,
                activeColor: const Color(0xFFFF2A6D),
                inactiveColor: Colors.white24,
                onChanged: (val) => setState(() => _ageRange = val),
              ),
              const SizedBox(height: 20),

              // Mother Tongue / Language
              const Text("Mother Tongue / Language", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, fontStyle: FontStyle.italic, color: Colors.white)),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                children: _languages.map((lang) {
                  final isSelected = _selectedLanguage == lang;
                  return ChoiceChip(
                    label: Text(lang, style: TextStyle(color: isSelected ? Colors.white : Colors.white70, fontWeight: FontWeight.bold, fontStyle: FontStyle.italic)),
                    selected: isSelected,
                    selectedColor: const Color(0xFFFF2A6D),
                    backgroundColor: const Color(0xFF1E102A),
                    onSelected: (_) => setState(() => _selectedLanguage = lang),
                  );
                }).toList(),
              ),
              const SizedBox(height: 20),

              // Religion / Sect
              const Text("Religion / Sect", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, fontStyle: FontStyle.italic, color: Colors.white)),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                children: _religions.map((rel) {
                  final isSelected = _selectedReligion == rel;
                  return ChoiceChip(
                    label: Text(rel, style: TextStyle(color: isSelected ? Colors.white : Colors.white70, fontWeight: FontWeight.bold, fontStyle: FontStyle.italic)),
                    selected: isSelected,
                    selectedColor: const Color(0xFFFF2A6D),
                    backgroundColor: const Color(0xFF1E102A),
                    onSelected: (_) => setState(() => _selectedReligion = rel),
                  );
                }).toList(),
              ),
              const SizedBox(height: 20),

              // Education
              const Text("Education Level", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, fontStyle: FontStyle.italic, color: Colors.white)),
              const SizedBox(height: 10),
              DropdownButtonFormField<String>(
                initialValue: _selectedEducation,
                dropdownColor: const Color(0xFF1E102A),
                style: const TextStyle(color: Colors.white, fontStyle: FontStyle.italic, fontWeight: FontWeight.bold),
                decoration: InputDecoration(
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  filled: true,
                  fillColor: const Color(0xFF1E102A),
                ),
                items: ["Any", "Bachelors", "Masters", "MBBS / Doctor", "Engineering", "Ph.D"]
                    .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                    .toList(),
                onChanged: (val) => setState(() => _selectedEducation = val!),
              ),
              const SizedBox(height: 20),

              // CNIC Verified Only Checkbox
              CheckboxListTile(
                value: true,
                activeColor: const Color(0xFFFF2A6D),
                title: const Text("Show Only CNIC Verified Family Profiles", style: TextStyle(fontWeight: FontWeight.w600, fontStyle: FontStyle.italic, fontSize: 14, color: Colors.white)),
                subtitle: const Text("Genuine proposals with verified mobile numbers", style: TextStyle(fontSize: 12, fontStyle: FontStyle.italic, color: Colors.white54)),
                onChanged: (_) {},
              ),
              const SizedBox(height: 40),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFFF2A6D),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                  ),
                  child: const Text("Apply Filters", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, fontStyle: FontStyle.italic, color: Colors.white)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
