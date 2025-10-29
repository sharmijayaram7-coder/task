import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'src/app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: const FirebaseOptions(
      apiKey: "AIzaSyCpfdkN4W64wf7nd9EGz4C5W2vxCjKwnXc",
      appId: "1:1063398950597:android:3fcaa1cdde9873260d52ac",
      messagingSenderId: "1063398950597",
      projectId: "fluttertask-a08f9",
    ),
  );

  runApp(const MyApp());
}
