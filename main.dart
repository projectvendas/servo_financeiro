
import 'package:flutter/material.dart';

void main() {
  runApp(ServoFinanceiroApp());
}

class ServoFinanceiroApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Servo Financeiro',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: WelcomeScreen(),
      routes: {
        '/metas': (context) => MetasScreen(),
      },
    );
  }
}

class WelcomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue[50],
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.account_balance_wallet, size: 100, color: Colors.blueAccent),
              SizedBox(height: 20),
              Text(
                'Bem-vindo ao Servo Financeiro',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.blue[900]),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 20),
              Text(
                'Organize suas finanças com fé e propósito.',
                style: TextStyle(fontSize: 16, color: Colors.blueGrey),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 40),
              ElevatedButton(
                onPressed: () {
                  Navigator.pushNamed(context, '/metas');
                },
                child: Text('Começar'),
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(horizontal: 40, vertical: 16),
                  textStyle: TextStyle(fontSize: 18),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class MetasScreen extends StatelessWidget {
  final List<String> metas = [
    'Comprar uma casa',
    'Quitar dívidas',
    'Fazer uma viagem missionária',
    'Investir com propósito',
    'Ajudar no ministério',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Minhas Metas com Propósito'),
      ),
      body: ListView.builder(
        itemCount: metas.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: Icon(Icons.check_circle_outline, color: Colors.green),
            title: Text(metas[index]),
          );
        },
      ),
    );
  }
}
