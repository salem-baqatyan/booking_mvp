import 'package:flutter/material.dart';
import 'barcode_scanner_screen.dart';
import 'booking_requests_screen.dart';
import 'edit_place_screen.dart';
import 'place_setup_screen.dart';

class HostMainScreen extends StatelessWidget {
  const HostMainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // بيانات وهمية مؤقتًا
    dynamic place = {
      'name': 'مسبح الرفاهية',
      'description': 'مسبح عائلي مميز مع خدمات متعددة',
      'owner': 'سالم باوزير',
      'email': 'owner@example.com',
      'sections': [
        'مسبح عائلية - السعر 120000',
        'مسبح خاص - السعر 80000',
        'مسبح أطفال- السعر 60000',
      ],
      'banks': ['بنك العمقي - 1234567890', 'بنك الكريمي - 9876543210'],
      'booking': [
        'يبدأ الحجز الفترة الصباحية الساعة 7 صباحا \n الحجز لمدة 10 ساعات',
        'يبدأ الحجز الفترة المسائية الساعة 7 مساءا \n الحجز لمدة 10 ساعات',
      ],
    };
    final List<String> _images = [
      'https://cdn.salla.sa/zKxdl/9bf6f7c3-e1aa-49b5-9c51-fc06ee397c7f-1000x998.82352941176-EYD4KC4u1Q1FRwLVYo9MfQkLyn2i7XGGkwPm5XX4.jpg',
      'https://i.pinimg.com/736x/5e/3a/a6/5e3aa60fc28f8a49fa01a37691037bd3.jpg',
      'https://www.alaraby.co.uk/sites/default/files/637b712c2fbe47bd82476a87be36a4db.jpeg',
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('لوحة تحكم المضيف'),

        actions: [
          IconButton(
            onPressed: () {
              // TODO: فتح ماسح الباركود
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder:
                      (_) => BarcodeScannerScreen(
                        onScanned: (scannedValue) {
                          // بعد قراءة الباركود، أظهر الـ Dialog
                          showDialog(
                            context: context,
                            builder:
                                (context) => AlertDialog(
                                  title: const Text('معلومات الدفع'),
                                  content: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text('تم مسح: $scannedValue'),
                                      const SizedBox(height: 12),
                                      const Text('صورة السند:'),
                                      Image.network(
                                        'https://via.placeholder.com/150',
                                        height: 100,
                                        fit: BoxFit.cover,
                                      ),
                                      const SizedBox(height: 8),
                                      const Text('اسم العميل: أحمد'),
                                      const Text('المبلغ: 200 ريال'),
                                      const Text('تاريخ التحويل: 2025/05/26'),
                                    ],
                                  ),
                                  actions: [
                                    TextButton(
                                      onPressed: () => Navigator.pop(context),
                                      child: const Text('رفض'),
                                    ),
                                    TextButton(
                                      onPressed: () {
                                        Navigator.pop(context);
                                        ScaffoldMessenger.of(
                                          context,
                                        ).showSnackBar(
                                          const SnackBar(
                                            content: Text('تمت الموافقة'),
                                          ),
                                        );
                                      },
                                      child: const Text('موافقة'),
                                    ),
                                  ],
                                ),
                          );
                        },
                      ),
                ),
              );
            },
            icon: const Icon(Icons.qr_code_scanner),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            const Text(
              'معلومات المكان',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text('الاسم: ${place['name']}'),
            Text('الوصف: ${place['description']}'),
            const SizedBox(height: 8),
            // صور
            const Text('صور:'),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                ..._images.map(
                  (img) => Image.network(
                    img,
                    height: 80,
                    width: 80,
                    fit: BoxFit.cover,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            const Text('الأقسام:'),
            ...List.generate(
              (place['sections'] as List).length,
              (i) => Text('- ${place['sections']![i]}'),
            ),
            const SizedBox(height: 8),
            const Text('الحسابات البنكية:'),
            ...List.generate(
              (place['banks'] as List).length,
              (i) => Text('- ${place['banks'][i]}'),
            ),
            const SizedBox(height: 8),
            const Text('الحجوزات المتاحة:'),
            ...List.generate(
              (place['booking'] as List).length,
              (i) => Text('- ${place['booking'][i]}'),
            ),
            const SizedBox(height: 8),
            const Text('هل يقبل الحجز العربون: نعم'),
            const SizedBox(height: 8),
            const Divider(),
            const Text(
              'معلومات المالك',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text('الاسم: ${place['owner']}'),
            Text('البريد: ${place['email']}'),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const EditPlaceScreen()),
                );
              },
              icon: const Icon(Icons.edit),
              label: const Text('تعديل معلومات المكان'),
            ),
            const SizedBox(height: 8),
            ElevatedButton.icon(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const BookingRequestsScreen(),
                  ),
                );
              },
              icon: const Icon(Icons.list_alt),
              label: const Text('طلبات الحجز'),
            ),
          ],
        ),
      ),
    );
  }
}
