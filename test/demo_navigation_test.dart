import 'package:conecta/app.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Future<void> openDemo(WidgetTester tester) async {
  tester.view.physicalSize = const Size(450, 925);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  await tester.pumpWidget(const ConectaApp());
  expect(find.text('Bienvenido(a)'), findsOneWidget);
  final enter = find.text('Ingresar');
  await tester.ensureVisible(enter);
  await tester.tap(enter);
  await tester.pumpAndSettle();
  expect(find.byType(NavigationBar), findsOneWidget);
}

void main() {
  testWidgets('opens the mock patient history', (tester) async {
    await openDemo(tester);
    await tester.tap(find.text('Historial'));
    await tester.pumpAndSettle();
    expect(find.text('Mi historial clínico'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('opens the synthetic access request and patient profile', (
    tester,
  ) async {
    await openDemo(tester);
    await tester.tap(find.text('Accesos'));
    await tester.pumpAndSettle();
    expect(find.text('Solicitud de acceso'), findsOneWidget);
    await tester.tap(find.text('Perfil'));
    await tester.pumpAndSettle();
    expect(find.text('Mi perfil'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
