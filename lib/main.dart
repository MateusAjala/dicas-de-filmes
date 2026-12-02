import 'package:flutter/material.dart';
import 'shared/models/filme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Dicas de Filmes',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: TelaFilmes(),
    );
  }
}

class TelaFilmes extends StatelessWidget {
  TelaFilmes({super.key});

  final List<Filme> filmes = [
    Filme(
      titulo: 'Um Sonho de Liberdade',
      sinopse:
          'Um banqueiro condenado à prisão perpétua encontra amizade e esperança enquanto cumpre sua pena.',
      avaliacao: 4.8,
      imagemUrl: 'https://image.tmdb.org/t/p/w500/9cqNxx0GxF0bflZmeSMuL5tnGzr.jpg',
      comentario: 'História emocionante e muito bem construída.',
    ),
    Filme(
      titulo: 'O Poderoso Chefão',
      sinopse:
          'A saga da família Corleone mostra o poder, os conflitos e as escolhas no mundo da máfia.',
      avaliacao: 4.7,
      imagemUrl: 'https://image.tmdb.org/t/p/w500/3bhkrj58Vtu7enYsRolD1fZdja1.jpg',
      comentario: 'Clássico obrigatório para quem gosta de drama.',
    ),
    Filme(
      titulo: 'Batman: O Cavaleiro das Trevas',
      sinopse:
          'Batman enfrenta o Coringa, um criminoso que coloca Gotham em caos e testa os limites do herói.',
      avaliacao: 4.9,
      imagemUrl: 'https://image.tmdb.org/t/p/w500/qJ2tW6WMUDux911r6m7haRef0WH.jpg',
      comentario: 'Ação intensa e vilão inesquecível.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dicas de Filmes'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: filmes.length,
        itemBuilder: (context, index) {
          final filme = filmes[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            clipBehavior: Clip.antiAlias,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.network(
                  filme.imagemUrl,
                  height: 220,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      height: 220,
                      color: Colors.grey[300],
                      alignment: Alignment.center,
                      child: const Icon(Icons.movie, size: 64, color: Colors.grey),
                    );
                  },
                ),
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        filme.titulo,
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          const Icon(Icons.star, color: Colors.amber, size: 20),
                          const SizedBox(width: 4),
                          Text('${filme.avaliacao}/5'),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(filme.sinopse),
                      const SizedBox(height: 8),
                      Text(
                        'Comentário: ${filme.comentario}',
                        style: const TextStyle(fontStyle: FontStyle.italic),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
