import 'package:flutter/material.dart';
import 'package:pdf_library/viewmodels/pdf_viewmodel.dart';
import 'package:pdf_library/views/main_page.dart';
import 'package:provider/provider.dart';
import 'viewmodels/category_viewmodel.dart';
import 'core/services/hive_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await HiveService.init();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CategoryViewModel()),
        ChangeNotifierProvider(create: (_) => PdfViewModel()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: const MainPage(),
      ),
    );
  }
}
