import 'package:flutter/material.dart';
import 'dart:math';
import 'package:passebem/Model/tema_model.dart';
import 'package:passebem/Model/advertisement_model.dart';
import 'package:passebem/pages/quiz_review_page.dart';
import 'package:passebem/pages/quiz_screen.dart';
import 'package:passebem/services/api_service.dart';
import 'package:url_launcher/url_launcher.dart';

class QuizResultsPage extends StatefulWidget {
  final TemaModel tema;
  final String tipo;
  final int pontuacao;
  final int totalPerguntas;
  final List<Map<String, dynamic>> respostas;

  const QuizResultsPage({
    super.key,
    required this.tema,
    required this.tipo,
    required this.pontuacao,
    required this.totalPerguntas,
    required this.respostas,
  });

  @override
  State<QuizResultsPage> createState() => _QuizResultsPageState();
}

class _QuizResultsPageState extends State<QuizResultsPage> {
  AdvertisementModel? randomAd;
  bool isLoadingAd = false;

  @override
  void initState() {
    super.initState();
    _loadRandomAdvertisement();
  }

  Future<void> _loadRandomAdvertisement() async {
    setState(() {
      isLoadingAd = true;
    });

    try {
      final ads = await ApiService.getAdvertisements();
      if (ads.isNotEmpty) {
        // Seleciona um anúncio aleatório
        final random = Random();
        final randomIndex = random.nextInt(ads.length);
        setState(() {
          randomAd = ads[randomIndex];
          isLoadingAd = false;
        });

        // Mostra o modal do anúncio após um pequeno delay
        Future.delayed(const Duration(milliseconds: 500), () {
          if (mounted && randomAd != null) {
            _showAdvertisementModal();
          }
        });
      } else {
        setState(() {
          isLoadingAd = false;
        });
      }
    } catch (e) {
      setState(() {
        isLoadingAd = false;
      });
      print('Erro ao carregar anúncio: $e');
    }
  }

  void _showAdvertisementModal() {
    if (randomAd == null) return;

    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        child: Container(
          constraints: const BoxConstraints(maxWidth: 400),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Imagem do anúncio
              GestureDetector(
                onTap: () {
                  _openAdvertisementLink(randomAd!.link);
                },
                child: ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                  ),
                  child: Stack(
                    children: [
                      Image.network(
                        randomAd!.imagemUrl,
                        height: 250,
                        width: double.infinity,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            height: 250,
                            color: const Color(0xFF4A90E2),
                            child: const Center(
                              child: Icon(
                                Icons.image,
                                size: 64,
                                color: Colors.white54,
                              ),
                            ),
                          );
                        },
                      ),
                      // Badge "Anúncio"
                      Positioned(
                        top: 12,
                        right: 12,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.black.withOpacity(0.7),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Text(
                            'Anúncio',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              
              // Conteúdo do anúncio
              Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      randomAd!.nome,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF212121),
                      ),
                    ),
                    if (randomAd!.contacto.isNotEmpty) ...[
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          const Icon(
                            Icons.phone,
                            size: 16,
                            color: Color(0xFF757575),
                          ),
                          const SizedBox(width: 4),
                          Text(
                            randomAd!.contacto,
                            style: const TextStyle(
                              fontSize: 14,
                              color: Color(0xFF757575),
                            ),
                          ),
                        ],
                      ),
                    ],
                    const SizedBox(height: 16),
                    
                    // Botões
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            style: OutlinedButton.styleFrom(
                              foregroundColor: const Color(0xFF607d8b),
                              side: const BorderSide(
                                color: Color(0xFF607d8b),
                              ),
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            child: const Text('Fechar'),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () {
                              _openAdvertisementLink(randomAd!.link);
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFFffc107),
                              foregroundColor: Colors.black,
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            child: const Text(
                              'Saber Mais',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),
                      ],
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

  Future<void> _openAdvertisementLink(String link) async {
    // Adiciona protocolo se não tiver
    String url = link;
    if (!url.startsWith('http://') && !url.startsWith('https://')) {
      url = 'https://$url';
    }

    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Não foi possível abrir o link'),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFf0f4fd),
      appBar: AppBar(
        backgroundColor: const Color(0xFFffc107),
        title: const Text(
          'Resultados do Teste',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.close, color: Colors.black),
          onPressed: () => Navigator.popUntil(context, (route) => route.isFirst),
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'Parabéns!',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF212121),
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Na vida, tudo é passageiro, menos o cobrador e o motorista.',
                style: TextStyle(
                  fontSize: 14,
                  color: Color(0xFF757575),
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 40),
              
              // Pontuação
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    const Text(
                      'SUA PONTUAÇÃO',
                      style: TextStyle(
                        fontSize: 12,
                        color: Color(0xFF757575),
                        letterSpacing: 1.5,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      '${widget.pontuacao}/${widget.totalPerguntas}',
                      style: const TextStyle(
                        fontSize: 40,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF212121),
                      ),
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      'MOEDAS GANHAS',
                      style: TextStyle(
                        fontSize: 12,
                        color: Color(0xFF757575),
                        letterSpacing: 1.5,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.monetization_on,
                          color: Colors.amber[700],
                          size: 28,
                        ),
                        const SizedBox(width: 10),
                        const Text(
                          '+2',
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF212121),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 40),
              
              // Botões
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton.icon(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => QuizReviewPage(
                            tema: widget.tema,
                            tipo: widget.tipo,
                            respostas: widget.respostas,
                          ),
                        ),
                      );
                    },
                    icon: const Icon(Icons.check, color: Colors.black),
                    label: const Text(
                      'Revisar Avaliação',
                      style: TextStyle(color: Colors.black),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF00E640),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      // Navegar para novo teste
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => QuizScreen(
                            tema: widget.tema,
                            tipo: widget.tipo,
                          ),
                        ),
                      );
                    },
                    child: const Text(
                      'Fazer novo Teste',
                      style: TextStyle(color: Colors.black),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF00E640),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: 20),
              
              // Botão Home
              IconButton(
                onPressed: () {
                  Navigator.popUntil(context, (route) => route.isFirst);
                },
                icon: const Icon(
                  Icons.home,
                  color: Color(0xFFffc107),
                  size: 32,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
