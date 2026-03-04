import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../place/place_setup_screen.dart';

class HostRequestScreen extends StatefulWidget {
  const HostRequestScreen({super.key});

  @override
  State<HostRequestScreen> createState() => _HostRequestScreenState();
}

class _HostRequestScreenState extends State<HostRequestScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _placeNameController = TextEditingController();
  String _selectedCategory = 'مسابح'; // الفئة الوحيدة حالياً

  File? _idImage;
  File? _commercialImage;

  Future<void> _pickImage(bool isIdImage) async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      setState(() {
        if (isIdImage) {
          _idImage = File(picked.path);
        } else {
          _commercialImage = File(picked.path);
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('طلب إنشاء حساب مضيف')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _placeNameController,
                decoration: const InputDecoration(labelText: 'اسم المكان'),
                validator: (value) => value!.isEmpty ? 'هذا الحقل مطلوب' : null,
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                value: _selectedCategory,
                items: const [
                  DropdownMenuItem(value: 'مسابح', child: Text('مسابح')),
                  // يمكن إضافة فئات لاحقًا
                ],
                onChanged: (value) {
                  setState(() {
                    _selectedCategory = value!;
                  });
                },
                decoration: const InputDecoration(labelText: 'الفئة'),
              ),
              const SizedBox(height: 16),
              GestureDetector(
                onTap: () => _pickImage(true),
                child: Container(
                  height: 150,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    border: Border.all(),
                    borderRadius: BorderRadius.circular(8),
                    color: Colors.grey[200],
                  ),
                  alignment: Alignment.center,
                  child:
                      _idImage == null
                          ? const Text('تحميل صورة بطاقة الهوية')
                          : Image.file(_idImage!, fit: BoxFit.cover),
                ),
              ),
              const SizedBox(height: 16),
              GestureDetector(
                onTap: () => _pickImage(false),
                child: Container(
                  height: 150,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    border: Border.all(),
                    borderRadius: BorderRadius.circular(8),
                    color: Colors.grey[200],
                  ),
                  alignment: Alignment.center,
                  child:
                      _commercialImage == null
                          ? const Text('تحميل صورة السجل التجاري')
                          : Image.file(_commercialImage!, fit: BoxFit.cover),
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const PlaceSetupScreen(),
                      ),
                    );
                    if (_formKey.currentState!.validate() &&
                        _idImage != null &&
                        _commercialImage != null) {
                      // TODO: حفظ طلب الحساب في قاعدة البيانات
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('يرجى تعبئة جميع الحقول وتحميل الصور'),
                        ),
                      );
                    }
                  },
                  child: const Text('إرسال الطلب'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
