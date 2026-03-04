// الكود طويل قليلاً، لذا سيتم تقسيمه إلى قسمين حسب الحاجة

import 'dart:io';
import 'package:booking_mvp/screens/host/place/host_main_screen.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class PlaceSetupScreen extends StatefulWidget {
  const PlaceSetupScreen({super.key});

  @override
  State<PlaceSetupScreen> createState() => _PlaceSetupScreenState();
}

class _PlaceSetupScreenState extends State<PlaceSetupScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _descriptionController = TextEditingController();
  final List<File> _images = [];

  final List<Map<String, dynamic>> _sections = [];
  final List<Map<String, dynamic>> _bankAccounts = [];
  final List<Map<String, dynamic>> _bookingPeriods = [];

  final TextEditingController _sectionNameController = TextEditingController();
  final TextEditingController _sectionPriceController = TextEditingController();

  final TextEditingController _bankNameController = TextEditingController();
  final TextEditingController _accountNumberController =
      TextEditingController();
  final TextEditingController _accountHolderController =
      TextEditingController();

  final TextEditingController _periodNameController = TextEditingController();
  final TextEditingController _periodHoursController = TextEditingController();
  TimeOfDay? _periodStartTime;
  bool _periodEnabled = true;

  bool _allowDeposit = false;

  Future<void> _pickImage() async {
    final picked = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (picked != null) {
      setState(() => _images.add(File(picked.path)));
    }
  }

  void _addOrUpdateSection({int? index}) {
    final name = _sectionNameController.text.trim();
    final price = int.tryParse(_sectionPriceController.text.trim()) ?? 0;

    if (name.isEmpty || price <= 0) return;

    final section = {'name': name, 'price': price};

    setState(() {
      if (index != null) {
        _sections[index] = section;
      } else {
        _sections.add(section);
      }
      _sectionNameController.clear();
      _sectionPriceController.clear();
    });
  }

  void _editSection(int index) {
    final section = _sections[index];
    _sectionNameController.text = section['name'];
    _sectionPriceController.text = section['price'].toString();
    _addOrUpdateSection(index: index);
  }

  void _addOrUpdateBankAccount({int? index}) {
    final bank = _bankNameController.text.trim();
    final number = _accountNumberController.text.trim();
    final holder = _accountHolderController.text.trim();

    if (bank.isEmpty || number.isEmpty || holder.isEmpty) return;

    final account = {'name': bank, 'number': number, 'holder': holder};

    setState(() {
      if (index != null) {
        _bankAccounts[index] = account;
      } else {
        _bankAccounts.add(account);
      }
      _bankNameController.clear();
      _accountNumberController.clear();
      _accountHolderController.clear();
    });
  }

  void _editBankAccount(int index) {
    final acc = _bankAccounts[index];
    _bankNameController.text = acc['name'];
    _accountNumberController.text = acc['number'];
    _accountHolderController.text = acc['holder'];
    _addOrUpdateBankAccount(index: index);
  }

  Future<void> _pickPeriodStartTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: const TimeOfDay(hour: 7, minute: 0),
    );
    if (picked != null) {
      setState(() => _periodStartTime = picked);
    }
  }

  void _addOrUpdatePeriod({int? index}) {
    final name = _periodNameController.text.trim();
    final hours = int.tryParse(_periodHoursController.text.trim()) ?? 0;

    if (name.isEmpty || _periodStartTime == null || hours <= 0) return;

    final period = {
      'name': name,
      'start': _periodStartTime!,
      'hours': hours,
      'enabled': _periodEnabled,
    };

    setState(() {
      if (index != null) {
        _bookingPeriods[index] = period;
      } else {
        _bookingPeriods.add(period);
      }
      _periodNameController.clear();
      _periodHoursController.clear();
      _periodStartTime = null;
      _periodEnabled = true;
    });
  }

  void _editPeriod(int index) {
    final p = _bookingPeriods[index];
    _periodNameController.text = p['name'];
    _periodHoursController.text = p['hours'].toString();
    _periodStartTime = p['start'];
    _periodEnabled = p['enabled'];
    _addOrUpdatePeriod(index: index);
  }

  void _submit() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const HostMainScreen()),
    );
    if (_formKey.currentState!.validate() &&
        _images.isNotEmpty &&
        _sections.isNotEmpty &&
        _bookingPeriods.isNotEmpty) {
      // TODO: حفظ البيانات في قاعدة البيانات
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('يرجى تعبئة جميع الحقول')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('إعداد المكان')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              // وصف
              TextFormField(
                controller: _descriptionController,
                decoration: const InputDecoration(labelText: 'وصف المكان'),
                validator: (val) => val!.isEmpty ? 'مطلوب' : null,
                maxLines: null,
              ),
              const SizedBox(height: 16),

              // صور
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  ..._images.map(
                    (img) => Image.file(
                      img,
                      height: 80,
                      width: 80,
                      fit: BoxFit.cover,
                    ),
                  ),
                  InkWell(
                    onTap: _pickImage,
                    child: Container(
                      width: 80,
                      height: 80,
                      color: Colors.grey[300],
                      child: const Icon(Icons.add),
                    ),
                  ),
                ],
              ),

              const Divider(),

              // الأقسام
              const Text(
                'الأقسام',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              TextFormField(
                controller: _sectionNameController,
                decoration: const InputDecoration(labelText: 'اسم القسم'),
              ),
              TextFormField(
                controller: _sectionPriceController,
                decoration: const InputDecoration(labelText: 'سعر القسم'),
                keyboardType: TextInputType.number,
              ),
              ElevatedButton(
                onPressed: _addOrUpdateSection,
                child: const Text('حفظ القسم'),
              ),
              ..._sections.asMap().entries.map((entry) {
                final i = entry.key;
                final s = entry.value;
                return ListTile(
                  title: Text(s['name']),
                  subtitle: Text('السعر: ${s['price']}'),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        onPressed: () => _editSection(i),
                        icon: const Icon(Icons.edit),
                      ),
                      IconButton(
                        onPressed: () => setState(() => _sections.removeAt(i)),
                        icon: const Icon(Icons.delete),
                      ),
                    ],
                  ),
                );
              }),

              const Divider(),

              SwitchListTile(
                title: const Text('هل تقبل الدفع عربون؟'),
                value: _allowDeposit,
                onChanged: (val) => setState(() => _allowDeposit = val),
              ),

              const Divider(),
              // فترات الحجز
              const Text(
                'فترات الحجز',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              TextFormField(
                controller: _periodNameController,
                decoration: const InputDecoration(labelText: 'اسم الفترة'),
              ),
              TextFormField(
                controller: _periodHoursController,
                decoration: const InputDecoration(labelText: 'عدد الساعات'),
                keyboardType: TextInputType.number,
              ),
              Row(
                children: [
                  Text(
                    _periodStartTime != null
                        ? 'تبدأ من: ${_periodStartTime!.format(context)}'
                        : 'اختر وقت البداية',
                  ),
                  const SizedBox(width: 10),
                  ElevatedButton(
                    onPressed: _pickPeriodStartTime,
                    child: const Text('اختيار'),
                  ),
                ],
              ),
              SwitchListTile(
                title: const Text('الحجز مفعل'),
                value: _periodEnabled,
                onChanged: (val) => setState(() => _periodEnabled = val),
              ),
              ElevatedButton(
                onPressed: _addOrUpdatePeriod,
                child: const Text('حفظ الفترة'),
              ),
              ..._bookingPeriods.asMap().entries.map((entry) {
                final i = entry.key;
                final p = entry.value;
                return ListTile(
                  title: Text(p['name']),
                  subtitle: Text(
                    'من ${p['start'].format(context)} لعدد ${p['hours']} ساعة',
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        onPressed: () => _editPeriod(i),
                        icon: const Icon(Icons.edit),
                      ),
                      IconButton(
                        onPressed:
                            () => setState(() => _bookingPeriods.removeAt(i)),
                        icon: const Icon(Icons.delete),
                      ),
                    ],
                  ),
                );
              }),

              const Divider(),

              // الحسابات البنكية
              const Text('الحسابات البنكية'),
              TextFormField(
                controller: _bankNameController,
                decoration: const InputDecoration(labelText: 'اسم البنك'),
              ),
              TextFormField(
                controller: _accountNumberController,
                decoration: const InputDecoration(labelText: 'رقم الحساب'),
                keyboardType: TextInputType.number,
              ),
              TextFormField(
                controller: _accountHolderController,
                decoration: const InputDecoration(labelText: 'اسم صاحب الحساب'),
              ),
              ElevatedButton(
                onPressed: _addOrUpdateBankAccount,
                child: const Text('حفظ الحساب'),
              ),
              ..._bankAccounts.asMap().entries.map((entry) {
                final i = entry.key;
                final acc = entry.value;
                return ListTile(
                  title: Text(acc['holder']),
                  subtitle: Text(acc['number']),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(acc['name']),
                      IconButton(
                        onPressed: () => _editBankAccount(i),
                        icon: const Icon(Icons.edit),
                      ),
                      IconButton(
                        onPressed:
                            () => setState(() => _bankAccounts.removeAt(i)),
                        icon: const Icon(Icons.delete),
                      ),
                    ],
                  ),
                );
              }),

              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: _submit,
                  child: const Text('حفظ'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
