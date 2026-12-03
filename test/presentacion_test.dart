import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nieves_2048/logica/grid.dart';
import 'package:nieves_2048/logica/motor_juego.dart';
import 'package:nieves_2048/presentation/juego_screen.dart';

void main() {
  testWidgets('tablero completo visible y movimiento por deslizamiento', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1200, 700);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final motor = MotorJuego.conGrid(
      Grid([
        [null, null, null, 2],
        [null, null, null, null],
        [null, null, null, null],
        [null, null, null, null],
      ]),
    );

    await tester.pumpWidget(
      MaterialApp(home: JuegoScreen(crearMotor: () => motor)),
    );
    await tester.pumpAndSettle();

    expect(find.byType(Ficha), findsNWidgets(16));
    expect(find.text('Nieves 2048 - Dolores Hidalgo'), findsOneWidget);
    final posicionInicial = tester.getCenter(find.text('2').first);

    final tablero = find.byWidgetPredicate(
      (widget) =>
          widget is GestureDetector && widget.onHorizontalDragEnd != null,
    );
    await tester.drag(tablero, const Offset(-450, 0));
    await tester.pumpAndSettle();

    final posicionFinal = tester.getCenter(find.text('2').first);
    expect(posicionFinal.dx, lessThan(posicionInicial.dx));
    expect(posicionFinal.dx, lessThan(600));
  });
}
