import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:teste_builders/controllers/change_state.dart';

void main() {
  group('Should test ObservableBuilder', () {
    testWidgets('Should test increment Widget', (widgetTests) async {
      await widgetTests.pumpWidget(const MaterialApp(home: _CounterWidget()));
      final findText = find.text('Valor do counter: 0');
      final findButton = find.byKey(const Key(incrementButtonKey));

      expect(findText, findsOneWidget);
      expect(findButton, findsOneWidget);

      await widgetTests.tap(findButton);
      await widgetTests.pump();

      final nextCounterText = find.text('Valor do counter: 1');

      expect(nextCounterText, findsOneWidget);
    });
  });
}

const incrementButtonKey = 'increment_key';

class _CounterWidget extends StatefulWidget {
  const _CounterWidget({super.key});

  @override
  State<_CounterWidget> createState() => __CounterWidgetState();
}

class __CounterWidgetState extends State<_CounterWidget> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text('Valor do counter: 0'),
        ElevatedButton(key: const Key(incrementButtonKey), onPressed: () {}, child: const Text('Incrementar')),
      ],
    );
  }
}

class _ObservableCounter extends ChangeState {
  int count = 0;

  void increment() {
    count++;
    notifyCallback();
  }
}
