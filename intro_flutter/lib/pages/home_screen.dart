import 'package:flutter/material.dart';
import 'package:intro_flutter/components/custom_card.dart';
import 'package:intro_flutter/exemples/simple_change_notifier.dart';
import 'package:intro_flutter/exemples/value_notfier_counter_screen.dart';


class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text('Home Screen'),
          backgroundColor: Colors.deepPurple,
          centerTitle: true,
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Expanded(
                child: ListView(
                  children: [
          CustomCard(
            title: 'Contador',
            description: 'Exemplo contador',
            icon: Icons.add_circle_outline,
            destination: ValueNotifierCounterScreen(),
          ),
          SizedBox(height: 16),
          CustomCard(
            title: 'Perfil',
            description: 'Exemplo com ChangedNotifier',
            icon: Icons.change_circle_outlined,
            destination: SimpleChangeNotifierExample(),
          ),
                  ],
                ),
              )
            ],
          ),
        ));
  }
}