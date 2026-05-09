import 'package:flutter/material.dart';
 
class FormPage extends StatefulWidget {
  const FormPage({super.key});
 
  @override
  State<FormPage> createState() => _FormPageState();
}
 
class _FormPageState extends State<FormPage> {
  // GlobalKey untuk mengontrol state form
  final _formKey = GlobalKey<FormState>();
 
  // Controller untuk mengambil nilai dari setiap TextField
  final _namaController = TextEditingController();
  final _emailController = TextEditingController();
  final _nimController = TextEditingController();
  final _pesanController = TextEditingController();
 
  // State lokal
  bool _isSubmitted = false;
  String _selectedProdi = 'Teknik Informatika';
 
  final List<String> _prodiList = [
    'Teknik Informatika',
    'Sistem Informasi',
    'Teknik Komputer',
    'Ilmu Komputer',
  ];
 
  @override
  void dispose() {
    // Wajib dispose controller untuk mencegah memory leak
    _namaController.dispose();
    _emailController.dispose();
    _nimController.dispose();
    _pesanController.dispose();
    super.dispose();
  }
 
  // ── Fungsi Submit Form ──────────────────────────────────────
  void _submitForm() {
    // Validasi semua field dalam form
    if (_formKey.currentState!.validate()) {
      setState(() => _isSubmitted = true);
 
      // Tampilkan dialog sukses
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (ctx) => AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: const Row(
            children: [
              Icon(Icons.check_circle_rounded, color: Color(0xFF22C55E), size: 28),
              SizedBox(width: 10),
              Text('Berhasil!', style: TextStyle(fontWeight: FontWeight.bold)),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Data berhasil disimpan:', style: TextStyle(color: Color(0xFF64748B))),
              const SizedBox(height: 12),
              _infoRow('Nama', _namaController.text),
              _infoRow('NIM', _nimController.text),
              _infoRow('Email', _emailController.text),
              _infoRow('Prodi', _selectedProdi),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(ctx); // Tutup dialog
                _resetForm();
              },
              child: const Text('Isi Lagi'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(ctx);  // Tutup dialog
                Navigator.pop(context); // Kembali ke HomePage
              },
              child: const Text('Kembali'),
            ),
          ],
        ),
      );
    }
  }
 
  // ── Fungsi Reset Form ───────────────────────────────────────
  void _resetForm() {
    _formKey.currentState!.reset();
    _namaController.clear();
    _emailController.clear();
    _nimController.clear();
    _pesanController.clear();
    setState(() {
      _isSubmitted = false;
      _selectedProdi = 'Teknik Informatika';
    });
  }
 
  // ── Helper Widget: Info Row ─────────────────────────────────
  Widget _infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 55,
            child: Text(
              '$label:',
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 13,
                color: Color(0xFF374151),
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontSize: 13, color: Color(0xFF1E293B)),
            ),
          ),
        ],
      ),
    );
  }
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F5F9),
      appBar: AppBar(
        title: const Text(
          'Form Input',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_rounded),
          onPressed: () => Navigator.pop(context), // Navigator.pop
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              // ── Header ─────────────────────────────────────
              _buildFormHeader(),
              const SizedBox(height: 20),
 
              // ── Form ───────────────────────────────────────
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                padding: const EdgeInsets.all(20),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // ── Field: Nama Lengkap ───────────────
                      _sectionLabel('Nama Lengkap', required: true),
                      TextFormField(
                        controller: _namaController,
                        textCapitalization: TextCapitalization.words,
                        decoration: _inputDecoration(
                          hint: 'Masukkan nama lengkap',
                          icon: Icons.person_rounded,
                        ),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Nama tidak boleh kosong';
                          }
                          if (value.trim().length < 3) {
                            return 'Nama minimal 3 karakter';
                          }
                          return null; // valid
                        },
                      ),
                      const SizedBox(height: 18),
 
                      // ── Field: NIM ───────────────────────
                      _sectionLabel('NIM', required: true),
                      TextFormField(
                        controller: _nimController,
                        keyboardType: TextInputType.number,
                        decoration: _inputDecoration(
                          hint: 'Contoh: 123456789',
                          icon: Icons.badge_rounded,
                        ),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'NIM tidak boleh kosong';
                          }
                          if (value.trim().length < 8) {
                            return 'NIM minimal 8 digit';
                          }
                          if (!RegExp(r'^\d+$').hasMatch(value.trim())) {
                            return 'NIM hanya boleh berisi angka';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 18),
 
                      // ── Field: Email ─────────────────────
                      _sectionLabel('Alamat Email', required: true),
                      TextFormField(
                        controller: _emailController,
                        keyboardType: TextInputType.emailAddress,
                        decoration: _inputDecoration(
                          hint: 'contoh@email.com',
                          icon: Icons.email_rounded,
                        ),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Email tidak boleh kosong';
                          }
                          final emailRegex = RegExp(
                            r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                          );
                          if (!emailRegex.hasMatch(value.trim())) {
                            return 'Format email tidak valid';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 18),
 
                      // ── Dropdown: Prodi ──────────────────
                      _sectionLabel('Program Studi', required: true),
                      DropdownButtonFormField<String>(
                        value: _selectedProdi,
                        decoration: _inputDecoration(
                          hint: 'Pilih program studi',
                          icon: Icons.school_rounded,
                        ),
                        items: _prodiList.map((prodi) {
                          return DropdownMenuItem(
                            value: prodi,
                            child: Text(prodi),
                          );
                        }).toList(),
                        onChanged: (value) {
                          setState(() => _selectedProdi = value!);
                        },
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Program studi harus dipilih';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 18),
 
                      // ── Field: Pesan (opsional) ───────────
                      _sectionLabel('Pesan / Keterangan'),
                      TextFormField(
                        controller: _pesanController,
                        maxLines: 3,
                        decoration: _inputDecoration(
                          hint: 'Tulis pesan (opsional)',
                          icon: Icons.message_rounded,
                        ),
                      ),
                      const SizedBox(height: 28),
 
                      // ── Tombol Submit (ElevatedButton) ────
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: _submitForm,
                          icon: const Icon(Icons.send_rounded),
                          label: const Text(
                            'Submit Data',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
 
                      // ── Tombol Reset (OutlinedButton) ─────
                      SizedBox(
                        width: double.infinity,
                        child: OutlinedButton.icon(
                          onPressed: _resetForm,
                          icon: const Icon(Icons.refresh_rounded),
                          label: const Text(
                            'Reset Form',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
 
              const SizedBox(height: 16),
 
              // ── Tombol Kembali (OutlinedButton) ────────────
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.arrow_back_rounded),
                  label: const Text('Kembali ke Beranda'),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
 
  // ── Helper: Header Section ──────────────────────────────────
  Widget _buildFormHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: BoxDecoration(
        color: const Color(0xFF7C3AED).withOpacity(0.08),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: const Color(0xFF7C3AED).withOpacity(0.2),
        ),
      ),
      child: const Row(
        children: [
          Icon(Icons.edit_note_rounded, color: Color(0xFF7C3AED), size: 32),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Data Mahasiswa',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF4C1D95),
                  ),
                ),
                SizedBox(height: 3),
                Text(
                  'Lengkapi semua field bertanda * dengan benar',
                  style: TextStyle(fontSize: 13, color: Color(0xFF6D28D9)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
 
  // ── Helper: Section Label ────────────────────────────────────
  Widget _sectionLabel(String label, {bool required = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: RichText(
        text: TextSpan(
          text: label,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Color(0xFF374151),
          ),
          children: required
              ? const [
                  TextSpan(
                    text: ' *',
                    style: TextStyle(color: Color(0xFFEF4444)),
                  )
                ]
              : [],
        ),
      ),
    );
  }
 
  // ── Helper: Input Decoration ─────────────────────────────────
  InputDecoration _inputDecoration({
    required String hint,
    required IconData icon,
  }) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(color: Color(0xFFCBD5E1), fontSize: 14),
      prefixIcon: Icon(icon, color: const Color(0xFF94A3B8), size: 20),
      filled: true,
      fillColor: const Color(0xFFF8FAFC),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Color(0xFF2563EB), width: 1.8),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Color(0xFFEF4444)),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Color(0xFFEF4444), width: 1.8),
      ),
    );
  }
}
 