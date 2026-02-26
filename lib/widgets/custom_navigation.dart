import 'package:flutter/material.dart';

// --- APP BAR COMPARTIDO ---
PreferredSizeWidget sharedAppBar(BuildContext context) {
  return AppBar(
    backgroundColor: const Color.fromARGB(255, 131, 255, 239),
    elevation: 1,
    automaticallyImplyLeading: false,
    title: Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1000),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Image.network(
                  'https://raw.githubusercontent.com/MartinezVictor08/ima/refs/heads/main/di-removebg-preview.png',
                  width: 35, height: 35,
                ),
                const SizedBox(width: 10),
                const Text('Smile- Victor Martinez 6J', 
                  style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)
                ),
              ],
            ),
            IconButton(
              icon: const Icon(Icons.person_outline, color: Colors.black),
              onPressed: () => Navigator.pushNamed(context, '/login'),
            ),
          ],
        ),
      ),
    ),
  );
}

// --- NAVEGACIÓN SECUNDARIA ---
Widget sharedSecondaryNav() {
  return Container(
    color: const Color.fromARGB(255, 97, 192, 192),
    width: double.infinity,
    padding: const EdgeInsets.symmetric(vertical: 10),
    child: Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1000),
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              TabItem(label: 'inicio'),
              TabItem(label: 'Contacto'),
              TabItem(label: 'Agendar cita'),
              TabItem(label: 'historial'),
              TabItem(label: 'Doctores'),
            ],
          ),
        ),
      ),
    ),
  );
}

class TabItem extends StatelessWidget {
  final String label;
  const TabItem({super.key, required this.label});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Text(label, 
        style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.black87)
      ),
    );
  }
}