import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  double _bill = 0;
  double _tipPercent = 10;
  int _people = 1;

  final TextEditingController _billController = TextEditingController();

  void _reset() {
    _billController.clear();
    setState(() {
      _bill = 0;
      _tipPercent = 10;
      _people = 1;
    });
  }

  @override
  void dispose() {
    _billController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final double tip = _bill * _tipPercent / 100;
    final double each = (_bill + tip) / _people;
    return Scaffold(
      appBar: AppBar(title: const Text('Tip Calculator')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                label: Text("Bill"),
                prefixIcon: Icon(Icons.search),
              ),
              keyboardType: TextInputType.numberWithOptions(decimal: true),
              onChanged: (value) {
                setState(() {
                  _bill = double.tryParse(value) ?? 0;
                });
              },
              controller: _billController,
            ),
            const SizedBox(height: 12),
            Text("Bill: ${_bill.toStringAsFixed(2)}"),
            const SizedBox(height: 12),
            Text("Tip: ${_tipPercent.toInt()}%"),
            Slider(
              value: _tipPercent,
              min: 0,
              max: 30,
              divisions: 6,
              onChanged: (value) {
                setState(() {
                  _tipPercent = value;
                });
              },
            ),
            Text("Tip amount: ${tip.toStringAsFixed(2)}"),
            Row(
              children: [
                Text("People: $_people"),
                const SizedBox(width: 12),
                IconButton(
                  onPressed: _people > 1
                      ? () {
                          setState(() {
                            _people--;
                          });
                        }
                      : null,
                  icon: Icon(Icons.remove),
                ),
                IconButton(
                  onPressed: () {
                    setState(() {
                      _people++;
                    });
                  },
                  icon: Icon(Icons.add),
                ),
              ],
            ),
            Text(
              "Each person pays \$${each.toStringAsFixed(2)}",
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            TextButton(onPressed: _reset, child: const Text("Reset")),
          ],
        ),
      ),
    );
  }
}
