import 'vehiculo.dart';

class Coche extends Vehiculo {
  int _numeroPuertas;
  String _tipoCombustible;

  Coche(String marca, String modelo, this._numeroPuertas, this._tipoCombustible)
      : super(marca, modelo);

  int get numeroPuertas => _numeroPuertas;

  @override
  void mostrarInformacion() {
    print('''
    ===== COCHE =====
    Marca: $marca
    Modelo: $modelo
    Puertas: $_numeroPuertas
    Combustible: $_tipoCombustible
    Velocidad actual: $velocidadActual km/h
    ''');
  }

  void abrirMaletero() {
    print('Maletero del $marca $modelo abierto.');
  }
}
