import 'package:flutter/material.dart';
import 'splash.dart';

class Home extends StatefulWidget {
  final String nome;
  final String idade;

  const Home({super.key, required this.nome, required this.idade});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  void voltar() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const SplashScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.nome),
        backgroundColor: Colors.blueGrey,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Bem vindo ${widget.nome}',
              style: const TextStyle(fontSize: 22),
            ),
            const SizedBox(height: 10),
            Text(
              'Você tem ${widget.idade} anos',
              style: const TextStyle(fontSize: 20),
            ),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: voltar, child: const Text('Voltar')),
          ],
        ),
      ),
    );
  }
}
