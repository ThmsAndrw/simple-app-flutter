import './signup.dart';
import './home.dart';
import 'package:flutter/material.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<StatefulWidget> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final TextEditingController emailControler = TextEditingController();
  final TextEditingController senhaControler = TextEditingController();

  String mensagemErro = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        
        title: const Center(child: Text('Login')),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.lock, size: 60, color: Colors.green),
              const SizedBox(height: 20),
              const Text(
                'Login',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              const Text(
                'Insira o email e a senha para realizar login.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16),
              ),

              const SizedBox(height: 30),

              TextField(
                controller: emailControler,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  labelText: 'Digite seu email',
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
                  labelText: 'Digite sua senha',
                  hintText: 'qweQWE123!@#',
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
                onPressed: () {
                  String email = emailControler.text;
                  String senha = senhaControler.text;

                  if (!email.contains('@')) {
                    setState(() {
                      mensagemErro = 'Email inválido';
                    });
                  } else if (senha.isEmpty) {
                    setState(() {
                      mensagemErro = 'Senha inválida';
                    });
                  } else {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const Home()),
                    );
                  }
                },
                icon: const Icon(Icons.login),
                label: const Text('Entrar'),
              ),

              const SizedBox(height: 20),

              ElevatedButton.icon(
                label: const Text('Criar conta'),
                onPressed: () {
                  setState(() {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const Signup(),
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
