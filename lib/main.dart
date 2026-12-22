import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_learning/features/user/views/user_page.dart';

// 1. Declare a provider (outside any class)
final ageProvider = Provider<int>((ref) => 25);
final salaryProvider = Provider<int>((ref) => 50000);
final nameProvider = Provider<String>((ref) => 'John Doe');

// 2. NotifierProvider
// Notifier class: state আর logic এখানে থাকে
class CounterNotifier extends Notifier<int> {
  @override
  int build() => 0; // শুরুর মান

  void increment() => state++;
}

// Provider ঘোষণা
final counterProvider = NotifierProvider<CounterNotifier, int>(
  CounterNotifier.new,
);

void main() {
  // 2. Wrap the app in ProviderScope
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: UserPage());
  }
}

// 3. Use ConsumerWidget to read the provider
// class HomePage extends ConsumerWidget {
//   const HomePage({super.key});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final age = ref.watch(ageProvider);
//     final salary = ref.watch(salaryProvider);
//     final name = ref.watch(nameProvider);
//     final counter = ref.watch(counterProvider);
//     return Scaffold(
//       appBar: AppBar(title: const Text('Riverpod Step 1')),
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Text('My age is $age', style: const TextStyle(fontSize: 24)),
//             Text('My salary is $salary', style: const TextStyle(fontSize: 24)),
//             Text('My name is $name', style: const TextStyle(fontSize: 24)),
//             Text('Counter: $counter', style: const TextStyle(fontSize: 24)),
//           ],
//         ),
//       ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: () {
//           // Increment the counter
//           ref.read(counterProvider.notifier).increment();
//         },
//         child: const Icon(Icons.add),
//       ),
//     );
//   }
// }
