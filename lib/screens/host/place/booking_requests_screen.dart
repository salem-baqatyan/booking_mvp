import 'package:flutter/material.dart';

import 'barcode_scanner_screen.dart';

class BookingRequestsScreen extends StatefulWidget {
  const BookingRequestsScreen({super.key});

  @override
  State<BookingRequestsScreen> createState() => _BookingRequestsScreenState();
}

class _BookingRequestsScreenState extends State<BookingRequestsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final List<Map<String, dynamic>> _requests = [
    {
      'id': 1,
      'customerName': 'أحمد محمد',
      'status': 'new',
      'amount': 60000,
      'amount': 60000,
      'amount': 60000,
      'amount': 60000,
      'section': 'مسبح عائلي',
      'receiptImage':
          'https://marketplace.canva.com/EAGHgIwee4E/1/0/566w/canva-%D9%81%D8%A7%D8%AA%D9%88%D8%B1%D8%A9-%D8%A7%D8%B3%D9%88%D8%AF-%D9%88-%D8%A8%D9%8A%D8%AC-%D8%A8%D8%AA%D8%B5%D9%85%D9%8A%D9%85-%D8%A8%D8%B3%D9%8A%D8%B7-%D9%88-%D9%83%D9%84%D8%A7%D8%B3%D9%8A%D9%83%D9%8A-%D9%84%D9%81%D8%A7%D8%AA%D9%88%D8%B1%D8%A9-%D8%B4%D8%B1%D8%A7%D8%A1-%D8%AE%D8%AF%D9%85%D8%A7%D8%AA-ZxDavW_CQ78.jpg',
    },
    {
      'id': 2,
      'customerName': 'سارة خالد',
      'status': 'approved',
      'amount': 40000,
      'section': 'مسبح خاص',
      'receiptImage':
          'https://marketplace.canva.com/EAGHgIwee4E/1/0/566w/canva-%D9%81%D8%A7%D8%AA%D9%88%D8%B1%D8%A9-%D8%A7%D8%B3%D9%88%D8%AF-%D9%88-%D8%A8%D9%8A%D8%AC-%D8%A8%D8%AA%D8%B5%D9%85%D9%8A%D9%85-%D8%A8%D8%B3%D9%8A%D8%B7-%D9%88-%D9%83%D9%84%D8%A7%D8%B3%D9%8A%D9%83%D9%8A-%D9%84%D9%81%D8%A7%D8%AA%D9%88%D8%B1%D8%A9-%D8%B4%D8%B1%D8%A7%D8%A1-%D8%AE%D8%AF%D9%85%D8%A7%D8%AA-ZxDavW_CQ78.jpg',
    },
    {
      'id': 3,
      'customerName': 'محمد علي',
      'status': 'old',
      'amount': 30000,
      'section': 'مسبح اطفال',
      'receiptImage':
          'https://marketplace.canva.com/EAGHgIwee4E/1/0/566w/canva-%D9%81%D8%A7%D8%AA%D9%88%D8%B1%D8%A9-%D8%A7%D8%B3%D9%88%D8%AF-%D9%88-%D8%A8%D9%8A%D8%AC-%D8%A8%D8%AA%D8%B5%D9%85%D9%8A%D9%85-%D8%A8%D8%B3%D9%8A%D8%B7-%D9%88-%D9%83%D9%84%D8%A7%D8%B3%D9%8A%D9%83%D9%8A-%D9%84%D9%81%D8%A7%D8%AA%D9%88%D8%B1%D8%A9-%D8%B4%D8%B1%D8%A7%D8%A1-%D8%AE%D8%AF%D9%85%D8%A7%D8%AA-ZxDavW_CQ78.jpg',
    },
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  void _showRequestDialog(Map<String, dynamic> request) {
    showDialog(
      context: context,
      builder:
          (_) => AlertDialog(
            title: const Text('مراجعة الطلب'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.network(request['receiptImage'], height: 100),
                const SizedBox(height: 10),
                Text('العميل: ${request['customerName']}'),
                Text('المبلغ: ${request['amount']} ريال'),
                Text('طريقة الدفع: ${request['paymentMethod']}'),
              ],
            ),
            actions: [
              request['status'] == 'new'
                  ? TextButton(
                    onPressed: () {
                      // TODO: رفض الطلب
                      Navigator.pop(context);
                    },
                    child: const Text('رفض'),
                  )
                  : SizedBox.shrink(),
              ElevatedButton(
                onPressed: () {
                  // TODO: قبول الطلب
                  Navigator.pop(context);
                },
                child: const Text('موافقة'),
              ),
            ],
          ),
    );
  }

  List<Map<String, dynamic>> _filterRequests(String status) {
    return _requests.where((r) => r['status'] == status).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('طلبات الحجز'),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'الجديدة'),
            Tab(text: 'الموافق عليها'),
            Tab(text: 'القديمة'),
          ],
        ),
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
                          Navigator.pop(context);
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
                                      const Text('المبلغ: 60000 ريال'),
                                      const Text('تاريخ الحجز: 2025/05/26'),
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
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildRequestList(_filterRequests('new')),
          _buildRequestList(_filterRequests('approved')),
          _buildRequestList(_filterRequests('old')),
        ],
      ),
    );
  }

  Widget _buildRequestList(List<Map<String, dynamic>> requests) {
    if (requests.isEmpty) {
      return const Center(child: Text('لا توجد طلبات'));
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: requests.length,
      itemBuilder: (context, index) {
        final r = requests[index];
        return Card(
          child: ListTile(
            title: Text(r['customerName']),
            subtitle: Text('القسم: ${r['section']}'),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () => _showRequestDialog(r),
          ),
        );
      },
    );
  }
}
