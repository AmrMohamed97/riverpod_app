import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_app/features/home/presentation/page/home_page.dart';
// import 'package:flutter_riverpod/legacy.dart';

// A Counter example implemented with riverpod

void main() {
  print('main ==================');
  runApp(
    // Adding ProviderScope enables Riverpod for the entire project
    ProviderScope(
      // overrides: [stateProvider.overrideWith('bmw')],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: Home());
  }
}

