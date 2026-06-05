import 'package:flutter/material.dart';

void main() {
  runApp(
    const MaterialApp(home: calculadoradeIMC(), debugShowCheckedModeBanner: false),
  );
}

class calculadoradeIMC extends StatefulWidget {
  const calculadoradeIMC({super.key});

  @override
  State<calculadoradeIMC> createState() => _calculadoradeIMCestado();
}

class _calculadoradeIMCestado extends State<calculadoradeIMC> {
  // Controladores dos campos de texto
  final TextEditingController _pesoController = TextEditingController(
    text: "80",
  );
  final TextEditingController _alturaController = TextEditingController(
    text: "175",
  );

  // Estados da tela
  String _genero = "Homem"; // 'Male' ou 'Female'
  bool _calculado = false;
  double _resuldadoIMC = 0.0;
  String _classificacaoIMC = "";

  // Função para abrir o painel de categorias
  void _mostrarCategorias() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (BuildContext context) {
        return Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(24.0),
              topRight: Radius.circular(24.0),
            ),
          ),
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.black26,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              const Center(
                child: Text(
                  "IMC categorias",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: Colors.black54,
                  ),
                ),
              ),
              const SizedBox(height: 30),
              _construirLinhaCategoria("Menor que 18.5", "Abaixo do peso."),
              _construirLinhaCategoria("18.5 - 24.9", "Peso normal."),
              _construirLinhaCategoria("25 - 29.9", "Sobrepeso."),
              _construirLinhaCategoria("30 ou mais", "Obesidade."),
              const SizedBox(height: 20),
            ],
          ),
        );
      },
    );
  }

  Widget _construirLinhaCategoria(String range, String description) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: 12.0,
      ), //  Linha 80 corrigida aqui
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            range,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          Text(
            description,
            style: const TextStyle(
              fontSize: 20,
              color: Colors.grey,
              fontWeight: FontWeight.w300,
            ),
          ),
        ],
      ),
    );
  }

  // Lógica de cálculo e validação preventiva de erros
  void _calcularIMC() {
    final String weightText = _pesoController.text.replaceAll(',', '.');
    final String heightText = _alturaController.text.replaceAll(',', '.');

    final double? peso = double.tryParse(weightText);
    final double? alturaCm = double.tryParse(heightText);

    // Validação de segurança contra nulos, zeros ou valores negativos
    if (peso == null ||
        alturaCm == null ||
        peso <= 0 ||
        alturaCm <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            "Por favor somente numeros positivos.",
          ),
          backgroundColor: Colors.redAccent,
        ),
      );
      return;
    }

    // Convertendo altura de cm para metros
    double alturaMetro = alturaCm / 100;

    setState(() {
      _resuldadoIMC = peso / (alturaMetro * alturaMetro);

      if (_resuldadoIMC < 18.5) {
        _classificacaoIMC = "Abaixo do peso";
      } else if (_resuldadoIMC >= 18.5 && _resuldadoIMC <= 24.9) {
        _classificacaoIMC = "Normal";
      } else if (_resuldadoIMC >= 25 && _resuldadoIMC <= 29.9) {
        _classificacaoIMC = "Sobrepeso";
      } else {
        _classificacaoIMC = "Obesidade";
      }
      _calculado = true;
    });
  }

  void _reset() {
    setState(() {
      _calculado = false;
      _pesoController.text = "80";
      _alturaController.text = "175";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Cabeçalho com o ícone de informação
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Calculadora de imc",
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(
                      Icons.info_outline,
                      color: Colors.black87,
                      size: 26,
                    ),
                    onPressed: _mostrarCategorias,
                  ),
                ],
              ),
              const SizedBox(height: 30),

              // Seletores de Gênero (Homem / Mulher)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  GestureDetector(
                    onTap: () => setState(() => _genero = "Homem"),
                    child: Opacity(
                      opacity: _genero == "Homem" ? 1.0 : 0.3,
                      child: Column(
                        children: [
                          Container(
                            width: 90,
                            height: 90,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: Color(0xFFD2EBF7),
                              image: DecorationImage(
                                image: NetworkImage(
                                  'https://cdn-icons-png.flaticon.com/512/6997/6997674.png',
                                ), // Avatar genérico masculino
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            "Homem",
                            style: TextStyle(fontWeight: FontWeight.w500),
                          ),
                        ],
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () => setState(() => _genero = "Mulher"),
                    child: Opacity(
                      opacity: _genero == "Mulher" ? 1.0 : 0.3,
                      child: Column(
                        children: [
                          Container(
                            width: 90,
                            height: 90,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: Color(0xFFFEE1E8),
                              image: DecorationImage(
                                image: NetworkImage(
                                  'https://cdn-icons-png.flaticon.com/512/6997/6997662.png  ',
                                ), // Avatar genérico feminino
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            "Mulher",
                            style: TextStyle(
                              fontWeight: FontWeight.w500,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 40),

              // Inputs de Peso e Altura lado a lado
              Row(
                children: [
                  Expanded(
                    child: Column(
                      children: [
                        const Text(
                          "Seu peso (kg)",
                          style: TextStyle(
                            color: Colors.black54,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        TextField(
                          controller: _pesoController,
                          keyboardType: TextInputType.number,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 40,
                            color: Colors.black87,
                          ),
                          decoration: const InputDecoration(
                            border: InputBorder.none,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Column(
                      children: [
                        const Text(
                          "Sua altura (cm)",
                          style: TextStyle(
                            color: Colors.black54,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        TextField(
                          controller: _alturaController,
                          keyboardType: TextInputType.number,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 40,
                            color: Colors.black87,
                          ),
                          decoration: const InputDecoration(
                            border: InputBorder.none,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 40),

              // Condicional de exibição: Botão de calcular OU Resultado do IMC
              if (!_calculado) ...[
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    onPressed: _calcularIMC,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF4CB0E1),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      elevation: 0,
                    ),
                    child: const Text(
                      "Calcular seu IMC",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ] else ...[
                // Área de exibição do resultado (Tela 2)
                Center(
                  child: Column(
                    children: [
                      const Text(
                        "Seu IMC:",
                        style: TextStyle(color: Colors.grey, fontSize: 16),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _resuldadoIMC.toStringAsFixed(1),
                        style: const TextStyle(
                          fontSize: 48,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                      Text(
                        _classificacaoIMC,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 30),
                      TextButton(
                        onPressed: _reset,
                        child: const Text(
                          "Calcular IMC novamente",
                          style: TextStyle(
                            color: Color(0xFF4CB0E1),
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
