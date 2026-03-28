import 'dart:io';

// Clase (POO)
class Calculadora {
  double numero1;
  double numero2;

  Calculadora(this.numero1, this.numero2);

  double sumar() => numero1 + numero2;
  double restar() => numero1 - numero2;
  double multiplicar() => numero1 * numero2;

  dynamic dividir() {
    if (numero2 == 0) return "Error: división por cero";
    return numero1 / numero2;
  }
}

void main() {
  try {
    // Ejecutar en modo consola
    stdin.readLineSync();

    ejecutarModoConsola();

  } catch (e) {
    // Si falla ejecuta en sandbox
    ejecutarModoSandbox();
  }
}

// MODO CONSOLA
void ejecutarModoConsola() {
  while (true) {
    print("Ingrese un número:");
    double numero1 = double.parse(stdin.readLineSync()!);

    print("Ingrese otro número:");
    double numero2 = double.parse(stdin.readLineSync()!);

    print("Seleccione una operación:");
    print("1 (sumar) / 2 (restar) / 3 (multiplicar) / 4 (dividir)");

    String operar = stdin.readLineSync()!;

    Calculadora calc = Calculadora(numero1, numero2);

    var resultado;

    switch (operar) {
      case "1":
        resultado = calc.sumar();
        break;
      case "2":
        resultado = calc.restar();
        break;
      case "3":
        resultado = calc.multiplicar();
        break;
      case "4":
        resultado = calc.dividir();
        break;
      default:
        resultado = "Operación no válida";
    }

    print("Resultado: $resultado");

    print("¿Querés seguir? (s/n)");
    String continuar = stdin.readLineSync()!;
    if (continuar.toLowerCase() != 's') break;
  }
}

// MODO SANDBOX (DartPad)
void ejecutarModoSandbox() {
  print("Modo sandbox detectado\n");

  Map<String, Function> operacionesMap = {
    "sumar": (c) => c.sumar(),
    "restar": (c) => c.restar(),
    "multiplicar": (c) => c.multiplicar(),
    "dividir": (c) => c.dividir(),
  };

  List operaciones = [
    [10.0, 5.0, "sumar"],
    [20.0, 4.0, "restar"],
    [3.0, 6.0, "multiplicar"],
    [10.0, 2.0, "dividir"]
  ];

  for (var op in operaciones) {
    double numero1 = op[0];
    double numero2 = op[1];
    String operar = op[2];

    Calculadora calc = Calculadora(numero1, numero2);

    var resultado = operacionesMap[operar]?.call(calc);

    print("$numero1 $operar $numero2 = $resultado");
  }

}