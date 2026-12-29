import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Shoould test ObservableBuilder', () {
    test('Should test increment Widget', () {
      // Add your test implementation here
      // Mais comentários podem ser adicionados para explicar o que está sendo testado
    });
  });
}

class _CounterWidget extends StatefulWidget {
  const _CounterWidget({super.key});

  @override
  State<_CounterWidget> createState() => __CounterWidgetState();
}

class __CounterWidgetState extends State<_CounterWidget> {
  @override
  Widget build(BuildContext context) {
    return Container();
  }
}
