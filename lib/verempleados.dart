import 'package:flutter/material.dart';
import 'claseempleado.dart';
import 'diccionarioempleado.dart';

class PantallaVerEmpleados extends StatefulWidget {
  const PantallaVerEmpleados({super.key});

  @override
  State<PantallaVerEmpleados> createState() => _PantallaVerEmpleadosState();
}

class _PantallaVerEmpleadosState extends State<PantallaVerEmpleados> {
  @override
  Widget build(BuildContext context) {
    List<Empleado> listaEmpleados = datosempleado.values.toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Lista de Empleados', style: TextStyle(color: Colors.white)),
        backgroundColor: const Color(0xFF006400), // Forest Green
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: listaEmpleados.isEmpty
          ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.person_off, size: 80, color: Colors.grey),
                  SizedBox(height: 20),
                  Text(
                    'No hay empleados registrados',
                    style: TextStyle(fontSize: 18, color: Colors.grey),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: listaEmpleados.length,
              itemBuilder: (context, index) {
                final empleado = listaEmpleados[index];
                return Card(
                  elevation: 5,
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                    side: const BorderSide(color: Color(0xFFE4002B), width: 1.5),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(12),
                    leading: CircleAvatar(
                      radius: 25,
                      backgroundColor: const Color(0xFFE4002B),
                      child: Text(
                        empleado.id.toString(),
                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18),
                      ),
                    ),
                    title: Text(
                      empleado.nombre,
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Color(0xFF006400)),
                    ),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 8.0),
                      child: Text(
                        'Puesto: ${empleado.puesto}\nSalario: \$${empleado.salario.toStringAsFixed(2)}',
                        style: const TextStyle(fontSize: 15, color: Colors.black87),
                      ),
                    ),
                    isThreeLine: true,
                  ),
                );
              },
            ),
    );
  }
}
