import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:flutter_typeahead/flutter_typeahead.dart';

class BirthInputScreen extends StatefulWidget {
  const BirthInputScreen({super.key});

  @override
  State<BirthInputScreen> createState() => _BirthInputScreenState();
}

class _BirthInputScreenState extends State<BirthInputScreen> {
  DateTime? selectedDate;
  TimeOfDay? selectedTime;
  bool isExact = true;
  final TextEditingController _cityController = TextEditingController();
  String? _selectedPlace;

  // Professional Matte Black Palette
  static const Color electricBlue = Color(0xFF00E5FF);
  static const Color cardGrey = Color(0xFF1E1E1E);

  Future<void> _pickDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
      builder: (context, child) => Theme(
        data: ThemeData.dark().copyWith(
          colorScheme: const ColorScheme.dark(primary: electricBlue),
        ),
        child: child!,
      ),
    );
    if (picked != null) {
      setState(() {
        selectedDate = picked;
      });
    }
  }

  Future<void> _pickTime() async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
      builder: (context, child) => Theme(
        data: ThemeData.dark().copyWith(
          colorScheme: const ColorScheme.dark(primary: electricBlue),
        ),
        child: child!,
      ),
    );
    if (picked != null) {
      setState(() {
        selectedTime = picked;
      });
    }
  }

  Future<List<String>> _getCitySuggestions(String query) async {
    if (query.length < 3) return [];
    // Simulation of Google Places/Swiss Ephemeris Lookup
    List<String> cities = [
      "Durgapur, India", 
      "Delhi, India", 
      "Mumbai, India", 
      "Bengaluru, India", 
      "New York, USA", 
      "London, UK"
    ];
    return cities.where((city) => city.toLowerCase().contains(query.toLowerCase())).toList();
  }

  @override
  Widget build(BuildContext context) {
    // Condition to enable/disable button
    final bool isFormValid = selectedDate != null && 
                             selectedTime != null && 
                             _selectedPlace != null && 
                             _selectedPlace!.isNotEmpty;

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text("BIRTH DETAILS", style: TextStyle(letterSpacing: 1.5)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => context.pop(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            // Date Picker Tile
            _buildInputTile(
              "Date of Birth",
              Icons.calendar_today,
              selectedDate == null ? "Select Date" : DateFormat('dd MMM yyyy').format(selectedDate!),
              _pickDate,
            ),
            const SizedBox(height: 15),
            
            // Time Picker Tile
            _buildInputTile(
              "Time of Birth",
              Icons.access_time,
              selectedTime == null ? "HH:MM" : selectedTime!.format(context),
              _pickTime,
            ),
            
            // Exact/Approximate Toggle
            Row(
              children: [
                const Text("Exact Time", style: TextStyle(color: Colors.white70)),
                Switch(
                  value: isExact,
                  onChanged: (v) => setState(() => isExact = v),
                  activeColor: electricBlue,
                ),
                const Text("Approximate", style: TextStyle(color: Colors.white70)),
              ],
            ),
            const SizedBox(height: 15),

            // Place of Birth (Step 1: Auto-suggest)
            _buildSearchTile("Place of Birth", Icons.location_on, "Search City..."),
            const SizedBox(height: 15),

            // Timezone (Static/Auto-detected)
            _buildStaticTile("Timezone", Icons.public, "Auto-detected (GMT+5:30)"),
            
            const SizedBox(height: 40),

            // STEP 3 Trigger: Generate Chart
            ElevatedButton(
              onPressed: isFormValid
                  ? () => context.push('/chart-processing')
                  : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: electricBlue,
                disabledBackgroundColor: Colors.white10,
                minimumSize: const Size(double.infinity, 60),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: Text(
                "GENERATE CHART",
                style: TextStyle(
                  color: isFormValid ? Colors.black : Colors.white24, 
                  fontWeight: FontWeight.bold, 
                  fontSize: 16
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInputTile(String label, IconData icon, String value, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: cardGrey,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.white10),
        ),
        child: Row(
          children: [
            Icon(icon, color: electricBlue),
            const SizedBox(width: 15),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: const TextStyle(color: Colors.white54, fontSize: 12)),
                Text(value, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w500)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchTile(String label, IconData icon, String hint) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(
        color: cardGrey,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white10),
      ),
      child: TypeAheadField<String>(
        controller: _cityController,
        builder: (context, controller, focusNode) => TextField(
          controller: controller,
          focusNode: focusNode,
          style: const TextStyle(color: Colors.white),
          decoration: InputDecoration(
            icon: Icon(icon, color: electricBlue),
            labelText: label,
            labelStyle: const TextStyle(color: Colors.white54, fontSize: 12),
            hintText: hint,
            hintStyle: const TextStyle(color: Colors.white24),
            border: InputBorder.none,
          ),
        ),
        suggestionsCallback: (search) => _getCitySuggestions(search),
        itemBuilder: (context, city) => ListTile(
          tileColor: const Color(0xFF262626),
          title: Text(city, style: const TextStyle(color: Colors.white)),
        ),
        onSelected: (city) {
          setState(() {
            _cityController.text = city;
            _selectedPlace = city;
          });
        },
      ),
    );
  }

  Widget _buildStaticTile(String label, IconData icon, String value) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: cardGrey,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white10),
      ),
      child: Row(
        children: [
          Icon(icon, color: electricBlue),
          const SizedBox(width: 15),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: const TextStyle(color: Colors.white54, fontSize: 12)),
              Text(value, style: const TextStyle(color: Colors.white70, fontSize: 16)),
            ],
          ),
        ],
      ),
    );
  }
}