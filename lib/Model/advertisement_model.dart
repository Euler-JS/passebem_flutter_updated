class AdvertisementModel {
  final String id;
  final String nome;
  final String link;
  final bool active;
  final String validade;
  final String contacto;
  final String imagem;
  final String imagemUrl;
  final String createdAt;

  AdvertisementModel({
    required this.id,
    required this.nome,
    required this.link,
    required this.active,
    required this.validade,
    required this.contacto,
    required this.imagem,
    required this.imagemUrl,
    required this.createdAt,
  });

  factory AdvertisementModel.fromJson(Map<String, dynamic> json) {
    return AdvertisementModel(
      id: json['_id'] ?? json['id'] ?? '',
      nome: json['nome'] ?? '',
      link: json['link'] ?? '',
      active: json['active'] ?? false,
      validade: json['validade'] ?? '',
      contacto: json['contacto'] ?? '',
      imagem: json['imagem'] ?? '',
      imagemUrl: json['imagem_url'] ?? '',
      createdAt: json['createdAt'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nome': nome,
      'link': link,
      'active': active,
      'validade': validade,
      'contacto': contacto,
      'imagem': imagem,
      'imagem_url': imagemUrl,
      'createdAt': createdAt,
    };
  }

  // Converte para o formato usado pelo AdvertisementSlider
  Map<String, dynamic> toSliderFormat() {
    return {
      'id': id,
      'imagem': imagemUrl,
      'nome': nome,
      'link': link,
    };
  }
}
