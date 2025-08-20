import 'package:flutter/material.dart';

bool autenficado = false;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Janela Privada?',
      initialRoute: '/login',
      onGenerateRoute: (RouteSettings settings) {
        switch (settings.name) {
          case '/home': // Minha tela inicial
            if (autenficado) {
              return MaterialPageRoute(builder: (context) => const HomeScreen());
            } else {
              return MaterialPageRoute(builder: (context) => const LoginScreen());
            }

          case '/user-profile': // Segunda tela, apenas com botão de visualizar perfil
            if (autenficado) {
              final args = settings.arguments as Map<String, String>;
              return MaterialPageRoute(builder: (context) => UserProfileScreen(userData: args));
            } else {
              return MaterialPageRoute(builder: (context) => const LoginScreen());
            }

          case '/login':
          default:
            return MaterialPageRoute(builder: (context) => const LoginScreen());
        }
      },
    );
  }
}

// TELA 1: Login (Pública)
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // Controladores para pegar o texto dos campos de Email e Senha.
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  // Função para tentar fazer o login.
  void _login() {
    // Verifica se o email e a senha estão corretos.
    if (_emailController.text == 'admin@gmail.com' &&
        _passwordController.text == 'senha123') {
      
      // 1. Simula que o login foi um sucesso
      setState(() {
        autenficado = true;
      });

      // 2. Navega para a primeira tela privada
      Navigator.pushReplacementNamed(context, '/home');
    } else {
      // Se as credenciais estiverem erradas, exibe uma mensagem de erro.
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Email ou senha inválidos!'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }
  
  // Liberamos a memória dos controladores quando a tela é destruída.
  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tela de Login (Pública)')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Email
            TextField(
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                labelText: 'Email',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),
            // Senha
            TextField(
              controller: _passwordController,
              obscureText: true, // Esconde o texto da senha
              decoration: const InputDecoration(
                labelText: 'Senha',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 25),
            // Botão de Entrar
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50)
              ),
              onPressed: _login, // Chama a função de login ao ser pressionado
              child: const Text('Entrar'),
            ),
          ],
        ),
      ),
    );
  }
}


// TELA 2: Home (Prvada)
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tela Principal (Privada)'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              autenficado = false;
              Navigator.pushReplacementNamed(context, '/login');
            },
          )
        ],
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            final Map<String, String> dadosDoUsuario = {
              'nomeCompleto': 'Maria Gil',
              'dataNascimento': '22/05/1985',
              'telefone': '(99) 99999-9999',
            };
            Navigator.pushNamed(context, '/user-profile', arguments: dadosDoUsuario);
          },
          child: const Text('Ver Perfil do Usuário'),
        ),
      ),
    );
  }
}

// TELA 3: Perfil do Usuário (Privada e com Parâmetro) - Rota: /user-profile
class UserProfileScreen extends StatelessWidget {
  final Map<String, String> userData;
  const UserProfileScreen({super.key, required this.userData});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Perfil (Privada)')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Dados recebidos via parâmetro:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 15),
            Text('Nome: ${userData['nomeCompleto']}'),
            Text('Nascimento: ${userData['dataNascimento']}'),
            Text('Telefone: ${userData['telefone']}'),
          ],
        ),
      ),
    );
  }
}