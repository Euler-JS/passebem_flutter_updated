// lib/Model/material_didatico_model.dart
class MaterialDidaticoModel {
  final String id;
  final String name;
  final int pages;
  final String imagem;
  final List<String> categoria;
  final List<String> modulos;

  MaterialDidaticoModel({
    required this.id,
    required this.name,
    required this.pages,
    required this.imagem,
    required this.categoria,
    required this.modulos,
  });

  factory MaterialDidaticoModel.fromJson(Map<String, dynamic> json) {
    return MaterialDidaticoModel(
      id: json['_id'],
      name: json['name'],
      pages: json['pages'],
      imagem: json['imagem'],
      categoria: List<String>.from(json['categoria']),
      modulos: List<String>.from(json['modulos']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'name': name,
      'pages': pages,
      'imagem': imagem,
      'categoria': categoria,
      'modulos': modulos,
    };
  }
}