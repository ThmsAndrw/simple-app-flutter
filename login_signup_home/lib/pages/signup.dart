import './login.dart';
import 'package:flutter/material.dart';

class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  final TextEditingController nomeControler = TextEditingController();
  final TextEditingController emailControler = TextEditingController();
  final TextEditingController senhaControler = TextEditingController();
  final TextEditingController senhaConfirmControler = TextEditingController();

  String mensagemErro = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Center(child: Text('Signup', textAlign: TextAlign.center)),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.lock, size: 60, color: Colors.purple),
              const SizedBox(height: 20),
              const Text(
                'Signup',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              const Text(
                'Insira os dados para realizar o cadastro.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16),
              ),

              const SizedBox(height: 30),

              TextField(
                controller: nomeControler,
                decoration: const InputDecoration(
                  labelText: 'Nome',
                  hintText: 'Digite seu nome',
                  border: OutlineInputBorder(),

                  prefixIcon: Icon(Icons.lock),
                ),
              ),

              const SizedBox(height: 15),

              TextField(
                controller: emailControler,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  labelText: 'Email',
                  hintText: 'fulanodasilva@email.com',
                  border: OutlineInputBorder(),

                  prefixIcon: Icon(Icons.lock),
                ),
              ),

              const SizedBox(height: 15),

              TextField(
                controller: senhaControler,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'Senha',
                  hintText: 'qweQWE123!@#',
                  border: OutlineInputBorder(),

                  prefixIcon: Icon(Icons.lock),
                ),
              ),

              const SizedBox(height: 15),

              TextField(
                controller: senhaConfirmControler,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'Confirmar senha',
                  hintText: 'Digite a senha novamente',
                  border: OutlineInputBorder(),

                  prefixIcon: Icon(Icons.lock),
                ),
              ),

              const SizedBox(height: 15),

              Text(
                mensagemErro,
                style: const TextStyle(
                  color: Colors.red,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 20),

              ElevatedButton.icon(
                label: const Text('Cadastro'),
                onPressed: () {
                  String email = emailControler.text;
                  String senha = senhaControler.text;
                  String csenha = senhaConfirmControler.text;

                  if (!email.contains('@')) {
                    setState(() {
                      mensagemErro = 'Digite um email válido';
                    });
                  } else if (senha.length > 6) {
                    setState(() {
                      mensagemErro = 'Digite uma senha menor';
                    });
                  } else if (senha != csenha) {
                    setState(() {
                      mensagemErro = 'As senhas não são iguais ';
                    });
                  } else {
                    setState(() {
                      mensagemErro = '';
                    });
                    print('Cadastro realizado');
                  }
                },
              ),

              const SizedBox(height: 20),

              ElevatedButton.icon(
                label: const Text('Voltar ao login'),
                onPressed: () {
                  setState(() {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const Login(),
                      ),
                    );
                  });
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
