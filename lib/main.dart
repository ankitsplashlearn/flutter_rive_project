import 'package:flutter/material.dart';
import 'package:flutter_rive_project/utilities/splash_companion/rive_animation_provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Rive Animation Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const RiveAnimationPage(),
    );
  }
}

class RiveAnimationPage extends StatefulWidget {
  const RiveAnimationPage({super.key});

  @override
  State<RiveAnimationPage> createState() => _RiveAnimationPageState();
}

class _RiveAnimationPageState extends State<RiveAnimationPage> {
  final RiveAnimationProvider _riveProvider = RiveAnimationProvider();

  @override
  void dispose() {
    _riveProvider.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Rive Animation Demo'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: Text(
                'Background Companion Animation',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(20),
                child: _riveProvider.getRiveAnimation(
                  assetPath: 'assets/background_companion_v14.riv',
                ),
              ),
            ),
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: Text(
                'Rive animation loaded from assets',
                style: TextStyle(fontSize: 14, color: Colors.grey),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
