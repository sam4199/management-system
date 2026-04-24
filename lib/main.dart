import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'routes/app_routes.dart';
import 'services/local_storage_service.dart';
import 'services/firebase_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize Firebase here using your config
  await Firebase.initializeApp(
    options: const FirebaseOptions(
      apiKey: "AIzaSyDs40gol-qwkMn8yT2KXIETmE_yOVxMZlc",
      authDomain: "management-d8d57.firebaseapp.com",
      databaseURL: "https://management-d8d57-default-rtdb.firebaseio.com",
      projectId: "management-d8d57",
      storageBucket: "management-d8d57.firebasestorage.app",
      messagingSenderId: "178747950909",
      appId: "1:178747950909:web:c517eccdb09d0173a6a754",
      measurementId: "G-KZ28FHWENE"
    ),
  );

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => LocalStorageService()),
        ChangeNotifierProvider(create: (_) => FirebaseService()), 
      ],
      child: const LibraryApp(),
    ),
  );
}

class LibraryApp extends StatelessWidget {
  const LibraryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Library System',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.grey,
        scaffoldBackgroundColor: const Color(0xFFFAFAFA),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          elevation: 1,
          iconTheme: IconThemeData(color: Colors.black87),
          titleTextStyle: TextStyle(color: Colors.black87, fontSize: 20, fontWeight: FontWeight.w600),
        ),
      ),
      initialRoute: AppRoutes.login,
      routes: AppRoutes.getRoutes(),
    );
  }
}