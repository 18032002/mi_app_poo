abstract class Vehiculo {
  String _marca;
  String _modelo;
  int _velocidadActual;

  Vehiculo(this._marca, this._modelo) : _velocidadActual = 0;

  String get marca => _marca;
  String get modelo => _modelo;
  int get velocidadActual => _velocidadActual;

  void acelerar(int incremento) {
    if (incremento > 0) {
      _velocidadActual += incremento;
      print('$marca $modelo acelera a $_velocidadActual km/h');
    } else {
      print('El incremento debe ser positivo');
    }
  }

  void frenar(int decremento) {
    if (decremento > 0) {
      _velocidadActual -= decremento;
      if (_velocidadActual < 0) _velocidadActual = 0;
      print('$marca $modelo frena a $_velocidadActual km/h');
    }
  }

  void mostrarInformacion();
}
