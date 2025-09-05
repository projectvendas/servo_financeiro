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
    );
  }
}

class WelcomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.account_balance_wallet, size: 80, color: Colors.blue),
              SizedBox(height: 20),
              Text(
                'Bem-vindo ao Servo Financeiro',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 10),
              Text(
                'Organize suas finanças com fé e propósito.',
                style: TextStyle(fontSize: 16),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 30),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => GoalsScreen()),
                  );
                },
                child: Text('Começar'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class GoalsScreen extends StatelessWidget {
  final List<String> goals = [
    'Comprar uma casa',
    'Quitar dívidas',
    'Viagem missionária',
    'Investir com propósito',
    'Ajudar no ministério',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Metas com Propósito')),
      body: ListView.builder(
        itemCount: goals.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: Icon(Icons.check_circle_outline),
            title: Text(goals[index]),
          );
        },
      ),
    );
  }
}
