class MaterialModel {
  final String id;
  final String name;
  final String pages;
  final String imagem;
  final String link;
  final List<String> categoria;
  final List<String> modulos;

  MaterialModel({
    required this.id,
    required this.name,
    required this.pages,
    required this.imagem,
    required this.link,
    required this.categoria,
    required this.modulos,
  });

  factory MaterialModel.fromJson(Map<String, dynamic> json) {
    return MaterialModel(
      id: json['_id'] ?? json['id'] ?? '',
      name: json['name'] ?? '',
      pages: json['pages']?.toString() ?? '0',
      imagem: json['imagem'] ?? '',
      link: json['link'] ?? '',
      categoria: List<String>.from(json['categoria'] ?? []),
      modulos: List<String>.from(json['modulos'] ?? []),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'pages': pages,
      'imagem': imagem,
      'link': link,
      'categoria': categoria,
      'modulos': modulos,
    };
  }

  // Retorna as categorias formatadas como string
  String getCategoriesString() {
    return categoria.join(', ');
  }
}

class MaterialResponse {
  final String message;
  final List<MaterialModel> materials;

  MaterialResponse({
    required this.message,
    required this.materials,
  });

  factory MaterialResponse.fromJson(Map<String, dynamic> json) {
    return MaterialResponse(
      message: json['message'] ?? '',
      materials: (json['value'] as List<dynamic>)
          .map((item) => MaterialModel.fromJson(item))
          .toList(),
    );
  }
}
