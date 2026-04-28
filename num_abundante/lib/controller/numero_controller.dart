import '../model/numero_model.dart';

class NumeroController {

  static String verificar(String ingreso){

    // Campo vacío
    if(ingreso.trim().isEmpty){
      return "El campo no puede estar vacío. Ingrese un número";
    }

    final num = int.tryParse(ingreso);

    // Solo números
    if(num == null){
      return "El campo solo acepta números enteros";
    }

    // Validación positivo
    if(num <= 0){
      return "Ingrese un número entero positivo";
    }

    final suma = NumeroModel.calcularSumaDivisores(num);

    if(suma > num){
      return "El número $num es ABUNDANTE\nSuma de divisores: $suma";
    } else {
      return "El número $num NO es abundante\nSuma de divisores: $suma";
    }

  }

}