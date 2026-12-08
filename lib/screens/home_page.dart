import 'package:material_ui/material_ui.dart';

import '../widgets/product_card.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Layout II')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: ListView(
            children: const [
              ProductCard(name: 'Arabic coffee', price: '45 EGP', isNew: true),
              SizedBox(height: 16),
              ProductCard(name: 'Perfume', price: '320 EGP'),
            ],
          ),
        ),
      ),
    );
  }
}
