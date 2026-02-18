import 'package:flutter/material.dart';

void main() {
  runApp(const EstadoApp());
}

class EstadoApp extends StatefulWidget {
  const EstadoApp({super.key});

  @override
  State<EstadoApp> createState() => _EstadoAppState();
}

class _EstadoAppState extends State<EstadoApp> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Estado App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Estado local con StatefulWidget'),
        ),
        body: IndexedStack(
          index: _index,
          children: const [
            CounterPage(),
            FormPage(),
            FavoritesPage(),
          ],
        ),
        bottomNavigationBar: NavigationBar(
          selectedIndex: _index,
          onDestinationSelected: (i) => setState(() => _index = i),
          destinations: const [
            NavigationDestination(icon: Icon(Icons.plus_one), label: 'Contador'),
            NavigationDestination(icon: Icon(Icons.edit), label: 'Formulario'),
            NavigationDestination(icon: Icon(Icons.favorite), label: 'Favoritos'),
          ],
        ),
      ),
    );
  }
}

class CounterPage extends StatefulWidget {
  const CounterPage({super.key});

  @override
  State<CounterPage> createState() => _CounterPageState();
}

class _CounterPageState extends State<CounterPage> {
  int value = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text(
          '$value',
          style: Theme.of(context).textTheme.displayLarge,
          key: const Key('counter_text'),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => setState(() => value++),
        icon: const Icon(Icons.add),
        label: const Text('Sumar'),
        key: const Key('increment_fab'),
      ),
    );
  }
}

class FormPage extends StatefulWidget {
  const FormPage({super.key});

  @override
  State<FormPage> createState() => _FormPageState();
}

class _FormPageState extends State<FormPage> {
  final formKey = GlobalKey<FormState>();
  final controller = TextEditingController();
  String submitted = '';

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Form(
            key: formKey,
            child: TextFormField(
              key: const Key('name_field'),
              controller: controller,
              decoration: const InputDecoration(labelText: 'Nombre'),
              validator: (v) => (v == null || v.trim().isEmpty) ? 'Requerido' : null,
            ),
          ),
          const SizedBox(height: 12),
          FilledButton(
            key: const Key('submit_button'),
            onPressed: () {
              if (formKey.currentState!.validate()) {
                setState(() => submitted = controller.text.trim());
              }
            },
            child: const Text('Enviar'),
          ),
          const SizedBox(height: 24),
          Text(
            submitted.isEmpty ? 'Sin envío' : 'Enviado: $submitted',
            key: const Key('submitted_text'),
            style: Theme.of(context).textTheme.titleLarge,
          ),
        ],
      ),
    );
  }
}

class FavoritesPage extends StatefulWidget {
  const FavoritesPage({super.key});

  @override
  State<FavoritesPage> createState() => _FavoritesPageState();
}

class _FavoritesPageState extends State<FavoritesPage> {
  final items = List.generate(20, (i) => 'Item ${i + 1}');
  final favorites = <int>{};

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: items.length,
      itemBuilder: (context, index) {
        final fav = favorites.contains(index);
        return ListTile(
          key: Key('favorite_tile_$index'),
          title: Text(items[index]),
          trailing: IconButton(
            key: Key('favorite_button_$index'),
            icon: Icon(fav ? Icons.favorite : Icons.favorite_border, color: fav ? Colors.red : null),
            onPressed: () {
              setState(() {
                if (fav) {
                  favorites.remove(index);
                } else {
                  favorites.add(index);
                }
              });
            },
          ),
        );
      },
    );
  }
}

