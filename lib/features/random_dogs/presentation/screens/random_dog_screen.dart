import 'package:di_lesso/features/random_dogs/presentation/provider/dog_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class RandomDogScreen extends StatelessWidget {
  const RandomDogScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dogProvider = Provider.of<DogProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Random Fox Viewer'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (dogProvider.isLoading)
                const CircularProgressIndicator()
              else if (dogProvider.errorMessage != null)
                Text(
                  dogProvider.errorMessage!,
                  style: const TextStyle(color: Colors.red),
                )
              else if (dogProvider.dog?.url != null)
                ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.network(
                    dogProvider.dog!.url!,
                    height: 300,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) =>
                        const Text("Failed to load fox image"),
                  ),
                )
              else
                const Text("No fox loaded yet."),
              const SizedBox(height: 24),
              ElevatedButton.icon(
                onPressed: () async {
                  await dogProvider.getRandomDog();
                },
                icon: const Icon(Icons.refresh),
                label: const Text('Fetch New Fox'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 12,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
