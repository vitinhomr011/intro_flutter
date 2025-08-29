import 'package:flutter/material.dart';

class CounterScreen extends StatefulWidget {
  const CounterScreen({super.key});

  @override
  State<CounterScreen> createState() => _CounterScreenState();
}

class _CounterScreenState extends State<CounterScreen> {
  final ValueNotifier<int> _counter = ValueNotifier<int>(0);
  final ValueNotifier<String> _message = ValueNotifier<String>('Toque nos botões para incrementar ou decrementar o contador');
  final ValueNotifier<Color> _counterColor = ValueNotifier<Color>(Colors.blue);

  void _incrementCounter() {
    _counter.value++;
    _updateMessage();
    _updateColor();
  }

  void _decrementCounter() {
    _counter.value--;
    _updateMessage();
    _updateColor();
  }

  void _resetCounter() {
    _counter.value = 0;
    _message.value = 'Contador resetado';
    _counterColor.value = Colors.blue;
  }

  void _updateMessage() {
    if (_counter.value == 0) {
      _message.value = 'Contador_zerado';
    } else if (_counter.value > 0) {
      _message.value = 'Contador_positivo ${_counter.value}';
    } else {
      _message.value = 'Contador_negativo ${_counter.value}';
    }
  }

  void _updateColor() {
    if (_counter.value > 0) {
      _counterColor.value = Colors.green;
    } else if (_counter.value < 0) {
      _counterColor.value = Colors.red;
    } else if (_counter.value == 0) {
      _counterColor.value = Colors.blue;
    }
  }
  @override
  void dispose() {
    _counter.dispose();
    _message.dispose();
    _counterColor.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Contador Interativo'),
        backgroundColor: const Color.fromARGB(255, 157, 117, 225),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ValueListenableBuilder<Color>(
                valueListenable: _counterColor,
                builder: (context, color, _) {
                  return Container(
                    padding: const EdgeInsets.all(20.0),
                    decoration: BoxDecoration(
                        color: color.withAlpha(1),
                        borderRadius: BorderRadius.circular(15),
                        border: Border.all(color: color, width: 2)),
                    child: Column(
                      children: [
                        const Text(
                          'Valor do contador:',
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                        ),
                        const SizedBox(height: 10),
                        ValueListenableBuilder<int>(
                          valueListenable: _counter,
                          builder: (context, value, _) {
                            return Text(
                              '$value',
                              style: TextStyle(
                                  fontSize: 48,
                                  fontWeight: FontWeight.bold,
                                  color: color),
                            );
                          },
                        ),
                      ],
                    ),
                  );
                },
              ),
              const SizedBox(height: 20),
              ValueListenableBuilder<String>(
                valueListenable: _message,
                builder: (context, value, _) {
                  return Text(
                    value,
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey.shade700,
                    ),
                    textAlign: TextAlign.center,
                  );
                },
              ),
              const SizedBox(height: 40),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton.icon(
                    onPressed: _decrementCounter,
                    label: Text('Decrementar', style: TextStyle(color: Colors.white)),
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                  ),
                  ElevatedButton.icon(
                    onPressed: _incrementCounter,
                    label: Text('Incrementar', style: TextStyle(color: Colors.white)),
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                  ),
                  ElevatedButton.icon(
                    onPressed: _resetCounter,
                    label: Text('Resetar', style: TextStyle(color: Colors.white)),
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
