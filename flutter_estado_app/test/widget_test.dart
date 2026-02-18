import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_estado_app/main.dart';

void main() {
  testWidgets('Incrementa contador', (tester) async {
    await tester.pumpWidget(const EstadoApp());
    expect(find.byKey(const Key('counter_text')), findsOneWidget);
    expect(find.text('0'), findsOneWidget);
    await tester.tap(find.byKey(const Key('increment_fab')));
    await tester.pump();
    expect(find.text('1'), findsOneWidget);
  });

  testWidgets('Valida formulario y muestra envío', (tester) async {
    await tester.pumpWidget(const EstadoApp());
    await tester.tap(find.text('Formulario'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('submit_button')));
    await tester.pump();
    expect(find.text('Requerido'), findsOneWidget);
    await tester.enterText(find.byKey(const Key('name_field')), 'Ana');
    await tester.tap(find.byKey(const Key('submit_button')));
    await tester.pump();
    expect(find.text('Enviado: Ana'), findsOneWidget);
  });

  testWidgets('Alterna favoritos', (tester) async {
    await tester.pumpWidget(const EstadoApp());
    await tester.tap(find.text('Favoritos'));
    await tester.pumpAndSettle();
    final button0 = find.byKey(const Key('favorite_button_0'));
    expect(button0, findsOneWidget);
    await tester.tap(button0);
    await tester.pump();
    expect(find.byIcon(Icons.favorite), findsWidgets);
    await tester.tap(button0);
    await tester.pump();
    expect(find.byIcon(Icons.favorite), findsNothing);
  });
}

