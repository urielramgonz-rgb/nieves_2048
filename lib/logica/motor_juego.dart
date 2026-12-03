import 'direccion.dart';
import 'estado_juego.dart';
import 'grid.dart';

class MotorJuego {
  Grid grid = Grid.vacio();
  int puntaje = 0;
  EstadoJuego estado = EstadoJuego.jugando;
  static const int objetivoVictoria = 2048;

  MotorJuego() {
    grid.agregarFichaAleatoria();
    grid.agregarFichaAleatoria();
  }

  MotorJuego.conGrid(this.grid);

  void mover(Direccion direccion) {
    if (estado != EstadoJuego.jugando) return;

    final antes = grid.celdas.map((fila) => List<int?>.from(fila)).toList();
    final puntosGanados = switch (direccion) {
      Direccion.izquierda => grid.moverIzquierda(),
      Direccion.derecha => grid.moverDerecha(),
      Direccion.arriba => grid.moverArriba(),
      Direccion.abajo => grid.moverAbajo(),
    };
    puntaje += puntosGanados;

    if (grid.haGanado(objetivoVictoria)) {
      estado = EstadoJuego.ganado;
      return;
    }

    if (!_gridsIguales(antes, grid.celdas)) {
      grid.agregarFichaAleatoria();
    }

    if (!grid.hayMovimientosPosibles()) {
      estado = EstadoJuego.perdido;
    }
  }

  bool _gridsIguales(List<List<int?>> a, List<List<int?>> b) {
    for (var fila = 0; fila < a.length; fila++) {
      for (var columna = 0; columna < a[fila].length; columna++) {
        if (a[fila][columna] != b[fila][columna]) return false;
      }
    }
    return true;
  }
}
