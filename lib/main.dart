import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod/legacy.dart';

final counterProvider = StateProvider<int>((ref) => 0);
final themeProvider = StateProvider<ThemeMode>((ref) => ThemeMode.light);

void main() {
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeProvider);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Riverpod Lab 7',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.blue,
        brightness: Brightness.light,
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.blue,
        brightness: Brightness.dark,
      ),
      themeMode: themeMode,
      home: const Firstpage(),
    );
  }
}

class Firstpage extends ConsumerWidget {
  const Firstpage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final count = ref.watch(counterProvider);
    final themeMode = ref.watch(themeProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Counter App"),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              ref.read(themeProvider.notifier).state =
                  themeMode == ThemeMode.light
                      ? ThemeMode.dark
                      : ThemeMode.light;
            },
            icon: Icon(
              themeMode == ThemeMode.dark ? Icons.light_mode : Icons.dark_mode,
            ),
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("จำนวนปัจจุบันคือ:", style: TextStyle(fontSize: 20)),
            const SizedBox(height: 10),
            Text(
              "$count",
              style: TextStyle(
                fontSize: 70,
                fontWeight: FontWeight.bold,
                color: Theme.of(context).colorScheme.primary, 
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          // ปุ่มลบสีแดง
          FloatingActionButton(
            heroTag: 'minus_btn',
            backgroundColor: Colors.redAccent, // สีแดง
            foregroundColor: Colors.white,      // ไอคอนสีขาว
            onPressed: () {
              if (ref.read(counterProvider) > 0) {
                ref.read(counterProvider.notifier).state--;
              }
            },
            tooltip: 'ลดจำนวน',
            child: const Icon(Icons.remove, size: 30),
          ),
          const SizedBox(width: 20),
          // ปุ่มเพิ่มสีเขียว
          FloatingActionButton(
            heroTag: 'plus_btn',
            backgroundColor: Colors.green,      // สีเขียว
            foregroundColor: Colors.white,      // ไอคอนสีขาว
            onPressed: () {
              ref.read(counterProvider.notifier).state++;
            },
            tooltip: 'เพิ่มจำนวน',
            child: const Icon(Icons.add, size: 30),
          ),
        ],
      ),
    );
  }
}
