class Filme {
  final int? id;
  final String titulo;
  final String sinopse;
  final double avaliacao;
  final String imagemUrl;
  final String comentario;

  Filme({
    this.id,
    required this.titulo,
    required this.sinopse,
    required this.avaliacao,
    required this.imagemUrl,
    required this.comentario,
  });

  factory Filme.fromMap(Map<String, dynamic> map) {
    return Filme(
      id: map['id'] as int?,
      titulo: map['titulo'] as String? ?? '',
      sinopse: map['sinopse'] as String? ?? '',
      avaliacao: (map['avaliacao'] as num?)?.toDouble() ?? 0.0,
      imagemUrl: map['imagem_url'] as String? ?? '',
      comentario: map['comentario'] as String? ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'titulo': titulo,
      'sinopse': sinopse,
      'avaliacao': avaliacao,
      'imagem_url': imagemUrl,
      'comentario': comentario,
    };
  }
}
