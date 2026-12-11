import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const ContactsListApp());
}

class ContactsListApp extends StatelessWidget {
  const ContactsListApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Day 10: Row, Column & ListView',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      ),
      home: const ContactsScreen(),
    );
  }
}

class Contact {
  const Contact({
    required this.name,
    required this.role,
    required this.phone,
  });

  final String name;
  final String role;
  final String phone;
}

const List<Contact> _sampleContacts = [
  Contact(name: 'Amina Karim', role: 'Flutter Lead', phone: '+880 1711-000101'),
  Contact(name: 'Rafiq Hasan', role: 'UI Designer', phone: '+880 1812-000202'),
  Contact(name: 'Sadia Chowdhury', role: 'QA Engineer', phone: '+880 1913-000303'),
  Contact(name: 'Mahmudul Islam', role: 'Backend Dev', phone: '+880 1614-000404'),
];

class ContactsScreen extends StatelessWidget {
  const ContactsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Team Contacts')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    const Icon(Icons.group),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        '${_sampleContacts.length} Team Members',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                    ),
                    const Text('Quick Directory'),
                  ],
                ),
              ),
              const Divider(height: 1),
              Expanded(
                child: ListView(
                  children: [
                    for (final contact in _sampleContacts)
                      ListTile(
                        leading: CircleAvatar(
                          child: Text(contact.name.characters.first),
                        ),
                        title: Text(contact.name),
                        subtitle: Text('${contact.role} • ${contact.phone}'),
                        trailing: const Icon(Icons.chevron_right),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
