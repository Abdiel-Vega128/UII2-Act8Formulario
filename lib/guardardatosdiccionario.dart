import 'claseempleado.dart';
import 'diccionarioempleado.dart';

class AgenteGuardarDatos {
  static int _siguienteId = 1;

  static void agregarEmpleado(String nombre, String puesto, double salario) {
    int idActual = _siguienteId++;
    
    Empleado nuevoEmpleado = Empleado(
      id: idActual,
      nombre: nombre,
      puesto: puesto,
      salario: salario,
    );
    
    datosempleado[idActual] = nuevoEmpleado;
  }
}
