# Revision de presentacion

Se ejecuto `flutter run -d windows`. La pantalla mostro el titulo, el puntaje inicial y las 16 celdas del tablero. En la primera ejecucion la cuadricula quedaba recortada en una ventana ancha; se ajusto con `LayoutBuilder` y un tablero cuadrado limitado por ancho y alto disponibles. Tras el cambio, las cuatro filas quedaron visibles.

La prueba `presentacion_test.dart` usa un tablero inicial controlado, comprueba las 16 celdas y valida que un deslizamiento desplaza la ficha. El primer intento de widget fallo porque la cuadrícula interceptaba la entrada; luego se hizo visual con `IgnorePointer` y la direccion se obtuvo del desplazamiento acumulado, no solo de la velocidad. La prueba termino en verde.

La simulacion de arrastre en la ventana de escritorio no movio las fichas, por lo que el gesto se valida mediante la prueba de widget y no se afirma que esa simulacion manual haya funcionado.