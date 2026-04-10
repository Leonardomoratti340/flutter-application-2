import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class Prodotto {
  final String nome;
  final double prezzo;
  final String immagine;

  Prodotto({
    required this.nome,
    required this.prezzo,
    required this.immagine,
  });
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool isDarkMode = false;

  void toggleTheme() {
    setState(() {
      isDarkMode = !isDarkMode;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: isDarkMode ? ThemeData.dark() : ThemeData.light(),
      home: SchermataProdotti(
        isDarkMode: isDarkMode,
        onThemeToggle: toggleTheme,
      ),
    );
  }
}

class SchermataProdotti extends StatefulWidget {
  final bool isDarkMode;
  final VoidCallback onThemeToggle;

  const SchermataProdotti({
    super.key,
    required this.isDarkMode,
    required this.onThemeToggle,
  });

  @override
  State<SchermataProdotti> createState() => _SchermataProdottiState();
}

class _SchermataProdottiState extends State<SchermataProdotti> {
  bool isGrid = false;

  final List<Prodotto> prodotti = [
    Prodotto(nome: 'Laptop', prezzo: 999.99, immagine: 'https://picsum.photos/id/0/150/150'),
    Prodotto(nome: 'Smartphone', prezzo: 599.99, immagine: 'https://picsum.photos/id/1/150/150'),
    Prodotto(nome: 'Cuffie', prezzo: 199.99, immagine: 'https://picsum.photos/id/2/150/150'),
    Prodotto(nome: 'Monitor', prezzo: 299.99, immagine: 'https://picsum.photos/id/3/150/150'),
    Prodotto(nome: 'Tastiera', prezzo: 49.99, immagine: 'https://picsum.photos/id/4/150/150'),
    Prodotto(nome: 'Mouse', prezzo: 29.99, immagine: 'https://picsum.photos/id/5/150/150'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Catalogo'),
        actions: [
          IconButton(
            icon: Icon(isGrid ? Icons.list : Icons.grid_view),
            onPressed: () {
              setState(() {
                isGrid = !isGrid;
              });
            },
          ),
          IconButton(
            icon: Icon(widget.isDarkMode ? Icons.light_mode : Icons.dark_mode),
            onPressed: widget.onThemeToggle,
          ),
        ],
      ),
      body: isGrid ? _buildGrid() : _buildList(),
    );
  }

  Widget _buildList() {
    return ListView.builder(
      itemCount: prodotti.length,
      itemBuilder: (context, index) {
        final p = prodotti[index];
        return ListTile(
          leading: Image.network(
            p.immagine,
            width: 50,
            height: 50,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) => const Icon(Icons.image_not_supported, size: 50),
          ),
          title: Text(p.nome),
          subtitle: Text('€${p.prezzo.toStringAsFixed(2)}'),
        );
      },
    );
  }

  Widget _buildGrid() {
    return GridView.builder(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.8,
      ),
      itemCount: prodotti.length,
      itemBuilder: (context, index) {
        final p = prodotti[index];
        return Card(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: Image.network(
                  p.immagine,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => const Icon(Icons.image_not_supported, size: 100),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  children: [
                    Text(p.nome),
                    Text('€${p.prezzo.toStringAsFixed(2)}'),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

 