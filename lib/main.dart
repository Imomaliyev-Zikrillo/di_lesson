import 'package:di_lesso/core/app/di/injection_container.dart';
import 'package:di_lesso/features/random_dogs/presentation/provider/dog_provider.dart';
import 'package:di_lesso/features/random_dogs/presentation/screens/random_dog_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initDI();
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => locator<DogProvider>(),
      child: const MaterialApp(home: RandomDogScreen()),
    );
  }
}
