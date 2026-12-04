# Nieves 2048

Juego Flutter inspirado en 2048 y en los sabores de nieve de Dolores Hidalgo. La implementación sigue las 10 rondas TDD del manual. La suite final reúne 21 pruebas: los 20 casos descritos durante las rondas y una prueba de presentación.

## Evidencias por ronda

Las salidas de consola de rojo y verde se conservaron como archivos `.txt` en `docs/evidencias`. Las imágenes incluidas son capturas de ejecuciones reales en verde; se agrupan por ciclo de pruebas para que se vea el comando y el resultado de cada grupo.

1. **Ronda 1 · Compactar una fila**
   - Rojo: [salida de la prueba](docs/evidencias/ronda-01/rojo.txt)
   - Verde: [salida de la prueba](docs/evidencias/ronda-01/verde.txt)

2. **Ronda 2 · Fusionar fichas iguales**
   - Rojo: [salida de la prueba](docs/evidencias/ronda-02/rojo.txt)
   - Verde: [salida de la prueba](docs/evidencias/ronda-02/verde.txt)

3. **Ronda 3 · Mover una fila a la izquierda**
   - Rojo: [salida de la prueba](docs/evidencias/ronda-03/rojo.txt)
   - Verde: [salida de la prueba](docs/evidencias/ronda-03/verde.txt)
   - Captura de las pruebas acumuladas del motor de filas (6 pruebas):

   ![Motor de filas en verde: seis pruebas aprobadas](docs/evidencias/ronda-03/motor-fila-verde.png)

4. **Ronda 4 · Mover la cuadrícula a la izquierda**
   - Rojo: [salida de la prueba](docs/evidencias/ronda-04/rojo.txt)
   - Verde: [salida de la prueba](docs/evidencias/ronda-04/verde.txt)

5. **Ronda 5 · Mover a la derecha**
   - Rojo: [salida de la prueba](docs/evidencias/ronda-05/rojo.txt)
   - Verde: [salida de la prueba](docs/evidencias/ronda-05/verde.txt)

6. **Ronda 6 · Mover arriba y abajo mediante transposición**
   - Rojo: [salida de la prueba](docs/evidencias/ronda-06/rojo.txt)
   - Verde: [salida de la prueba](docs/evidencias/ronda-06/verde.txt)

7. **Ronda 7 · Agregar una ficha aleatoria de forma comprobable**
   - Rojo: [salida de la prueba](docs/evidencias/ronda-07/rojo.txt)
   - Verde: [salida de la prueba](docs/evidencias/ronda-07/verde.txt)

8. **Ronda 8 · Detectar movimientos posibles y fin del juego**
   - Rojo: [salida de la prueba](docs/evidencias/ronda-08/rojo.txt)
   - Verde: [salida de la prueba](docs/evidencias/ronda-08/verde.txt)

9. **Ronda 9 · Detectar la victoria**
   - Rojo: [salida de la prueba](docs/evidencias/ronda-09/rojo.txt)
   - Verde: [salida de la prueba](docs/evidencias/ronda-09/verde.txt)
   - Captura de las pruebas acumuladas de cuadrícula (11 pruebas):

   ![Pruebas de cuadrícula en verde: once pruebas aprobadas](docs/evidencias/ronda-09/grid-verde.png)

10. **Ronda 10 · Motor de juego, integración y presentación**
    - Rojo del motor: [salida de la prueba](docs/evidencias/ronda-10/rojo.txt)
    - Verde del motor: [salida de la prueba](docs/evidencias/ronda-10/verde.txt)
    - Integración: [salida de la prueba](docs/evidencias/ronda-10/integracion.txt)
    - Presentación, intento inicial: [salida de la prueba](docs/evidencias/ronda-10/presentacion-rojo.txt)
    - Presentación, gesto: [salida del intento](docs/evidencias/ronda-10/presentacion-gesto-rojo.txt)
    - Presentación, resultado final: [salida de la prueba](docs/evidencias/ronda-10/presentacion-verde.txt)
    - Análisis estático: [salida de Flutter Analyze](docs/evidencias/ronda-10/analisis.txt)
    - Ejecución manual de escritorio: [registro](docs/evidencias/ronda-10/aplicacion.txt)
    - Motor de juego: tres pruebas aprobadas.

      ![Motor de juego en verde: tres pruebas aprobadas](docs/evidencias/ronda-10/motor-juego-verde.png)

## Capturas de verificación final

La siguiente captura muestra la ejecución acumulada de `flutter test`: las 21 pruebas, incluida la prueba de presentación, aprobaron.

![Suite completa en verde: 21 pruebas aprobadas](docs/evidencias/ronda-10/suite-final.png)

Los resultados históricos de las fases rojas y verdes se consultan en sus archivos `.txt`. Las capturas PNG disponibles son de las comprobaciones actuales en verde; no se generaron fallos artificiales para rehacer capturas rojas después de implementar el juego.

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
