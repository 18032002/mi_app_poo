import 'vehiculo.dart';

class Moto extends Vehiculo {
  bool _tieneCasco;

  Moto(String marca, String modelo, this._tieneCasco) : super(marca, modelo);

  @override
  void mostrarInformacion() {
    print('''
    ===== MOTO =====
    Marca: $marca
    Modelo: $modelo
    Casco: ${_tieneCasco ? 'Sí' : 'No'}
    Velocidad actual: $velocidadActual km/h
    ''');
  }

  void hacerCaballito() {
    print('¡La moto $marca $modelo hace un caballito!');
  }
}
