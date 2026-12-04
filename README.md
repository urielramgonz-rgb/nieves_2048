# Nieves 2048

Juego Flutter inspirado en 2048 y en los sabores de nieve de Dolores Hidalgo. La implementación sigue las 10 rondas TDD del manual. La suite final reúne 21 pruebas: los 20 casos descritos durante las rondas y una prueba de presentación.

## Evidencias por ronda

Las salidas de consola en texto se conservan en `docs/evidencias` como respaldo de cada ciclo. Las capturas PNG de ejecuciones reales se muestran directamente debajo de la ronda correspondiente.

1. **Ronda 1 · Compactar una fila**
   - Rojo: captura de la prueba ejecutada en la terminal.

   ![Captura de la prueba roja de la ronda 1](docs/evidencias/ronda-01/rojo.png)

   - Verde: captura de las dos pruebas aprobadas.

   ![Captura de la prueba verde de la ronda 1: dos pruebas aprobadas](docs/evidencias/ronda-01/verde.png)

2. **Ronda 2 · Fusionar fichas iguales**
   - Rojo: captura de los dos casos que requieren `fusionarFila`.

   ![Captura roja de la ronda 2: falta implementar fusionarFila](docs/evidencias/ronda-02/rojo.png)

   - Verde: captura de las cuatro pruebas acumuladas aprobadas.

   ![Captura de la prueba verde de la ronda 2: cuatro pruebas aprobadas](docs/evidencias/ronda-02/verde.png)

3. **Ronda 3 · Mover una fila a la izquierda**
   - Rojo: captura de los dos casos que requieren mover la fila a la izquierda.

   ![Captura roja de la ronda 3: falta implementar moverFilaIzquierda](docs/evidencias/ronda-03/rojo.png)

   - Verde: captura de las seis pruebas acumuladas aprobadas.

   ![Motor de filas en verde: seis pruebas aprobadas](docs/evidencias/ronda-03/motor-fila-verde.png)

4. **Ronda 4 · Mover la cuadrícula a la izquierda**
   - Rojo: captura del movimiento de las cuatro filas antes de implementar `Grid`.

   ![Captura roja de la ronda 4: Grid aún no existe](docs/evidencias/ronda-04/rojo.png)

   - Verde: captura de las siete pruebas acumuladas aprobadas.

   ![Captura verde de la ronda 4: siete pruebas aprobadas](docs/evidencias/ronda-04/verde.png)

5. **Ronda 5 · Mover a la derecha**
   - Rojo: captura del test que requiere `moverDerecha`.

   ![Captura roja de la ronda 5: falta implementar moverDerecha](docs/evidencias/ronda-05/rojo.png)

   - Verde: captura de los ocho tests acumulados aprobados.

   ![Captura verde de la ronda 5: ocho tests aprobados](docs/evidencias/ronda-05/verde.png)

6. **Ronda 6 · Mover arriba y abajo mediante transposición**
   - Rojo: captura de los tests verticales antes de agregar la transposición.

   ![Captura roja de la ronda 6: faltan moverArriba y moverAbajo](docs/evidencias/ronda-06/rojo.png)

   - Verde: captura de los diez tests acumulados aprobados.

   ![Captura verde de la ronda 6: diez tests aprobados](docs/evidencias/ronda-06/verde.png)

7. **Ronda 7 · Agregar una ficha aleatoria de forma comprobable**
   - Rojo: captura de los tests antes de implementar la ficha aleatoria.

   ![Captura roja de la ronda 7: faltan Grid.vacio y agregarFichaAleatoria](docs/evidencias/ronda-07/rojo.png)

   - Verde: captura de los doce tests acumulados aprobados.

   ![Captura verde de la ronda 7: doce tests aprobados](docs/evidencias/ronda-07/verde.png)

8. **Ronda 8 · Detectar movimientos posibles y fin del juego**
   - Rojo: captura de los casos de cuadrícula sin lógica de fin de juego.

   ![Captura roja de la ronda 8: falta hayMovimientosPosibles](docs/evidencias/ronda-08/rojo.png)

   - Verde: captura de los quince tests acumulados aprobados.

   ![Captura verde de la ronda 8: quince tests aprobados](docs/evidencias/ronda-08/verde.png)

9. **Ronda 9 · Detectar la victoria**
   - Rojo: captura de los tests antes de agregar `haGanado`.

   ![Captura roja de la ronda 9: falta implementar haGanado](docs/evidencias/ronda-09/rojo.png)

   - Verde: captura de las once pruebas de cuadrícula aprobadas.

   ![Pruebas de cuadrícula en verde: once pruebas aprobadas](docs/evidencias/ronda-09/grid-verde.png)

10. **Ronda 10 · Motor de juego, integración y presentación**
    - Rojo del motor: captura de los tres tests antes de implementar `MotorJuego`.

      ![Captura roja del motor de juego: falta MotorJuego](docs/evidencias/ronda-10/rojo.png)

    - Verde del motor: captura de los tres tests aprobados.

      ![Motor de juego en verde: tres pruebas aprobadas](docs/evidencias/ronda-10/motor-juego-verde.png)

    - Integración: captura de los veinte tests acumulados aprobados.

      ![Captura de integración: veinte tests aprobados](docs/evidencias/ronda-10/integracion.png)

    - Presentación, intento inicial: captura del test antes de habilitar la inyección del motor.

      ![Captura roja del test de presentación: falta la inyección del motor](docs/evidencias/ronda-10/presentacion-rojo.png)
    - Gesto horizontal: incluido en el test de presentación.
    - Presentación, resultado final: captura del test verde.

      ![Captura verde de presentación: el tablero y el gesto aprobaron](docs/evidencias/ronda-10/presentacion-verde.png)
    - Análisis estático: [salida de Flutter Analyze](docs/evidencias/ronda-10/analisis.txt)
    - Ejecución manual de escritorio: [registro](docs/evidencias/ronda-10/aplicacion.txt)

## Capturas de verificación final

La siguiente captura muestra la ejecución acumulada de `flutter test`: las 21 pruebas, incluida la prueba de presentación, aprobaron.

![Suite completa en verde: 21 pruebas aprobadas](docs/evidencias/ronda-10/suite-final.png)

Las capturas auténticas de las pruebas se muestran directamente en cada ronda. Los archivos `.txt` se conservan como registros históricos complementarios.

## Verificación final

- `flutter test`: 21 pruebas aprobadas.
- `flutter analyze`: sin problemas.
- `flutter run -d windows`: la aplicación se ejecutó y mostró el tablero 4×4.
- `flutter test test/presentacion_test.dart`: la prueba del tablero y el gesto pasó (1 prueba).

La prueba de presentación comprueba que se vean las 16 celdas y que un gesto desplace las fichas. La prueba de integración se agregó al final, con el motor ya implementado, y pasó sin crear una falla artificial.

## Referencias

- Manual TDD de Nieves 2048 proporcionado para la actividad.
- [Repositorio de ejemplo](https://github.com/Oswaldo2518/nieves_2048).
- [README del repositorio de ejemplo](https://github.com/Oswaldo2518/nieves_2048/blob/main/README.md).
