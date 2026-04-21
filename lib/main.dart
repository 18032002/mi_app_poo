import 'package:flutter/material.dart';
import 'modelos/vehiculo.dart';
import 'modelos/coche.dart';
import 'modelos/moto.dart';

void main() {
  runApp(MyApp());
  ejecutarEjemplosPOO();
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'POO con Flutter',
      home: Scaffold(
        appBar: AppBar(title: Text('Herencia y Polimorfismo')),
        body: Center(
          child: ElevatedButton(
            onPressed: () {
              mostrarDialogo(context);
            },
            child: Text('Ver ejemplo de Polimorfismo'),
          ),
        ),
      ),
    );
  }
}

void mostrarDialogo(BuildContext context) {
  List<Vehiculo> flota = [];
  flota.add(Coche('Toyota', 'Corolla', 4, 'Gasolina'));
  flota.add(Moto('Yamaha', 'MT-07', true));
  flota.add(Coche('Tesla', 'Model 3', 4, 'Eléctrico'));

  String mensaje = '';
  for (var v in flota) {
    v.acelerar(30);
    v.mostrarInformacion();
    mensaje += '${v.marca} ${v.modelo}\n';
  }

  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: Text('Vehículos en movimiento'),
      content: Text('Se han procesado:\n$mensaje'),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text('OK'),
        )
      ],
    ),
  );
}

void ejecutarEjemplosPOO() {
  print('=== EJEMPLOS DE PROGRAMACIÓN ORIENTADA A OBJETOS ===');
  Coche miCoche = Coche('Ford', 'Fiesta', 5, 'Diésel');
  Moto miMoto = Moto('Honda', 'CBR500', true);

  miCoche.acelerar(50);
  miCoche.frenar(20);
  miMoto.acelerar(80);
  miMoto.frenar(30);

  miCoche.mostrarInformacion();
  miMoto.mostrarInformacion();

  List<Vehiculo> vehiculos = [miCoche, miMoto];
  print('\n--- POLIMORFISMO ---');
  for (var v in vehiculos) {
    v.mostrarInformacion();
  }

  print('\n--- BUCLE WHILE ---');
  int objetivo = 100;
  while (miCoche.velocidadActual < objetivo) {
    miCoche.acelerar(10);
  }
}
