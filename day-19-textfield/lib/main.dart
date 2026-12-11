import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const TextFieldUiApp());
}

class TextFieldUiApp extends StatelessWidget {
  const TextFieldUiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Day 19: TextField & InputDecoration',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      ),
      home: const SimpleInputUiScreen(),
    );
  }
}

class SimpleInputUiScreen extends StatelessWidget {
  const SimpleInputUiScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('TextField Styling')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 460),
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: const [
              TextField(
                decoration: InputDecoration(
                  labelText: 'Full Name',
                  hintText: 'e.g., Farhana Akter',
                  prefixIcon: Icon(Icons.person_outline),
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 16),
              TextField(
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  labelText: 'Email Address',
                  hintText: 'name@example.com',
                  helperText: 'We never share your email',
                  prefixIcon: Icon(Icons.email_outlined),
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 16),
              TextField(
                obscureText: true,
                decoration: InputDecoration(
                  labelText: 'Password',
                  prefixIcon: Icon(Icons.lock_outline),
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: null,
                child: Text('Submit (Wired on Day 20+)'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
