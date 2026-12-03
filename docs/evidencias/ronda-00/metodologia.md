# Reconstrucción TDD: Nieves 2048

La secuencia sigue las 10 rondas del manual: compactar, fusionar, mover una fila, mover la cuadrícula a la izquierda, reutilizar el movimiento para derecha, transponer para arriba/abajo, agregar una ficha aleatoria determinista, detectar movimientos posibles, detectar victoria y crear el motor del juego.

En cada ronda se agregan primero las pruebas correspondientes y se ejecuta `flutter test`; después se implementa la lógica y se vuelve a ejecutar la suite acumulada. La integración se añade al final de la ronda 10. Las salidas guardadas corresponden a ejecuciones reales en este proyecto.

La lista de casos del cuerpo del manual suma 20 pruebas: 17 de dominio/grid, 2 del motor de juego y 1 de integración. El checklist final del documento menciona 15; se conservaron los casos desarrollados en cada ronda y se documenta la diferencia sin omitirlos. Se añadió una prueba de widget para verificar la cuadrícula y los gestos; la suite final contiene 21.
