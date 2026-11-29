import 'package:flutter/material.dart';

void main() {
  runApp(const CalculadoraMediaApp());
}

class CalculadoraMediaApp extends StatelessWidget {
  const CalculadoraMediaApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Calculadora de Média',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const MediaPage(),
    );
  }
}

class MediaPage extends StatefulWidget {
  const MediaPage({Key? key}) : super(key: key);

  @override
  State<MediaPage> createState() => _MediaPageState();
}

class _MediaPageState extends State<MediaPage> {
  final TextEditingController _nota1Controller = TextEditingController();
  final TextEditingController _nota2Controller = TextEditingController();
  final TextEditingController _nota3Controller = TextEditingController();
  final TextEditingController _nota4Controller = TextEditingController();

  String _resultadoMedia = '';
  String _mensagemResultado = '';
  Color _corMensagem = Colors.black;

  void _calcularMedia() {
    // Validação se os campos foram preenchidos corretamente
    if (_nota1Controller.text.isEmpty ||
        _nota2Controller.text.isEmpty ||
        _nota3Controller.text.isEmpty ||
        _nota4Controller.text.isEmpty) {
      _mostrarErro('Por favor, preencha todos os campos de notas.');
      return;
    }

    double? n1 = double.tryParse(_nota1Controller.text.replaceAll(',', '.'));
    double? n2 = double.tryParse(_nota2Controller.text.replaceAll(',', '.'));
    double? n3 = double.tryParse(_nota3Controller.text.replaceAll(',', '.'));
    double? n4 = double.tryParse(_nota4Controller.text.replaceAll(',', '.'));

    if (n1 == null || n2 == null || n3 == null || n4 == null) {
      _mostrarErro('Insira apenas números válidos.');
      return;
    }

    if (n1 < 0 || n1 > 10 || n2 < 0 || n2 > 10 || n3 < 0 || n3 > 10 || n4 < 0 || n4 > 10) {
      _mostrarErro('As notas devem estar entre 0 e 10.');
      return;
    }

    // Cálculo da média das quatro notas
    double media = (n1 + n2 + n3 + n4) / 4;

    // Estruturas condicionais (if, else if e else) exigidas
    setState(() {
      _resultadoMedia = 'Média: ${media.toStringAsFixed(2)}';

      if (media == 5) {
        _mensagemResultado = 'Você ficou com R. Precisa estudar muito!';
        _corMensagem = Colors.orange;
      } else if (media >= 6 && media <= 8) {
        _mensagemResultado = 'Você ficou com B. Precisa estudar um pouco mais!';
        _corMensagem = Colors.blue;
      } else if (media >= 9 && media <= 10) {
        _mensagemResultado = 'Você ficou com MB. Foi aprovado com excelência!';
        _corMensagem = Colors.green;
      } else {
        _mensagemResultado = 'Média abaixo de 5 ou fora dos critérios definidos.';
        _corMensagem = Colors.red;
      }
    });
  }

  void _mostrarErro(String mensagem) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(mensagem),
        backgroundColor: Colors.red,
      ),
    );
  }

  @override
  void dispose() {
    _nota1Controller.dispose();
    _nota2Controller.dispose();
    _nota3Controller.dispose();
    _nota4Controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Calculador de Média Escolar'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Digite as quatro notas do aluno:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _nota1Controller,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                labelText: 'Primeira Nota',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _nota2Controller,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                labelText: 'Segunda Nota',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _nota3Controller,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                labelText: 'Terceira Nota',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _nota4Controller,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                labelText: 'Quarta Nota',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _calcularMedia,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              child: const Text(
                'Calcular Média',
                style: TextStyle(fontSize: 16),
              ),
            ),
            const SizedBox(height: 30),
            if (_resultadoMedia.isNotEmpty) ...[
              Text(
                _resultadoMedia,
                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              Text(
                _mensagemResultado,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: _corMensagem,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ],
        ),
      ),
    );
  }
}