import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:go_router/go_router.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _placeController = TextEditingController();
  
  DateTime? _selectedDate;
  TimeOfDay? _selectedTime;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadCurrentData();
  }

  Future<void> _loadCurrentData() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      final doc = await FirebaseFirestore.instance.collection('users').doc(user.uid).get();
      if (doc.exists) {
        final data = doc.data() as Map<String, dynamic>;
        setState(() {
          _nameController.text = data['name'] ?? '';
          _placeController.text = data['birthPlace'] ?? '';
          if (data['birthDateTime'] != null) {
            DateTime fullDate = (data['birthDateTime'] as Timestamp).toDate();
            _selectedDate = fullDate;
            _selectedTime = TimeOfDay.fromDateTime(fullDate);
          }
          _isLoading = false;
        });
      }
    }
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );
    if (picked != null) setState(() => _selectedDate = picked);
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: _selectedTime ?? TimeOfDay.now(),
    );
    if (picked != null) setState(() => _selectedTime = picked);
  }

  Future<void> _updateProfile() async {
    if (!_formKey.currentState!.validate()) return;
    if (_selectedDate == null || _selectedTime == null) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Select Date and Time')));
      return;
    }

    setState(() => _isLoading = true);
    final finalDateTime = DateTime(_selectedDate!.year, _selectedDate!.month, _selectedDate!.day, _selectedTime!.hour, _selectedTime!.minute);

    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user != null) {
        await FirebaseFirestore.instance.collection('users').doc(user.uid).set({
          'name': _nameController.text.trim(),
          'birthPlace': _placeController.text.trim(),
          'birthDateTime': Timestamp.fromDate(finalDateTime),
        }, SetOptions(merge: true));
        if (mounted) context.pop();
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error: $e')));
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0, title: Text("EDIT PROFILE", style: GoogleFonts.playfairDisplay(fontWeight: FontWeight.bold))),
      body: Stack(
        children: [
          Container(decoration: const BoxDecoration(gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFF0F0C29), Color(0xFF302B63), Color(0xFF24243E)]))),
          _isLoading 
            ? const Center(child: CircularProgressIndicator(color: Colors.cyan))
            : SafeArea(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(24.0),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        _buildGlassInput("Full Name", _nameController, Icons.person_outline),
                        const SizedBox(height: 20),
                        _buildGlassInput("Birth Place", _placeController, Icons.location_on_outlined),
                        const SizedBox(height: 20),
                        _buildGlassPicker(label: _selectedDate == null ? "Select Date" : "Date: ${_selectedDate!.day}/${_selectedDate!.month}/${_selectedDate!.year}", icon: Icons.calendar_today, onTap: _pickDate),
                        const SizedBox(height: 20),
                        _buildGlassPicker(label: _selectedTime == null ? "Select Time" : "Time: ${_selectedTime!.format(context)}", icon: Icons.access_time, onTap: _pickTime),
                        const SizedBox(height: 40),
                        SizedBox(width: double.infinity, height: 60, child: ElevatedButton(onPressed: _updateProfile, style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFFFD700), foregroundColor: Colors.black, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18))), child: const Text("SAVE SOUL DATA"))),
                      ],
                    ),
                  ),
                ),
              ),
        ],
      ),
    );
  }

  Widget _buildGlassInput(String label, TextEditingController controller, IconData icon) {
    return ClipRRect(borderRadius: BorderRadius.circular(18), child: BackdropFilter(filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10), child: Container(color: Colors.white.withOpacity(0.05), child: TextFormField(controller: controller, style: const TextStyle(color: Colors.white), decoration: InputDecoration(labelText: label, prefixIcon: Icon(icon, color: Colors.amber), border: InputBorder.none, contentPadding: const EdgeInsets.all(20)), validator: (v) => v!.isEmpty ? 'Required' : null))));
  }

  Widget _buildGlassPicker({required String label, required IconData icon, required VoidCallback onTap}) {
    return InkWell(onTap: onTap, child: ClipRRect(borderRadius: BorderRadius.circular(18), child: BackdropFilter(filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10), child: Container(padding: const EdgeInsets.all(20), color: Colors.white.withOpacity(0.05), child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text(label, style: const TextStyle(color: Colors.white, fontSize: 16)), Icon(icon, color: Colors.amber)])))));
  }
}