# Nieves 2048

Juego Flutter de fusión de fichas inspirado en los sabores de nieve de Dolores Hidalgo. El dominio es Dart puro y las 10 rondas TDD están documentadas en `docs/evidencias/`.

Las salidas `.txt` de rojo y verde registran las ejecuciones reales de `flutter test`. La suite final contiene 21 pruebas: los 20 casos de las rondas del manual y una prueba de presentación. `flutter analyze` no reporta problemas y `flutter run -d windows` abrió la aplicación.

La pantalla muestra el tablero 4×4 ajustado al espacio disponible, el puntaje y las fichas animadas. La prueba de presentación comprueba que se ven las 16 celdas y que un deslizamiento mueve las fichas.

No se incluyen PNG de la terminal: las instrucciones activas de control de Windows prohíben automatizar PowerShell/Terminal de VS Code. Los registros de salida son texto capturado de ejecuciones reales; no se reutilizan imágenes del repositorio de referencia.
