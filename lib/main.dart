import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:google_fonts/google_fonts.dart';
import 'helpers/database_helper.dart';
import 'screens/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await DatabaseHelper().database; // تأكد من إنشاء قاعدة البيانات
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'تطبيق الحجز',

      debugShowCheckedModeBanner: false,
      home: const HomeScreen(),
      // for using with the device preview //
      // locale: DevicePreview.locale(context),
      ///////////////////////////////////////
      theme: ThemeData(
        primarySwatch: Colors.teal,

        textTheme: GoogleFonts.cairoTextTheme(Theme.of(context).textTheme),
        useMaterial3: false,
        scaffoldBackgroundColor: const Color(
          0xfffffbfb,
        ), // Set default background color
      ),
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('ar', 'AR'), // Arabic, no country code
      ],
      locale: const Locale('ar', 'AR'),
    );
  }
}
