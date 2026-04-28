import 'package:flutter/material.dart';
import '../controller/numero_controller.dart';

//ÁTOMOS

class LabelText extends StatelessWidget {
  final String texto;
  LabelText(this.texto, {super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      texto,
      style: const TextStyle(
        fontWeight: FontWeight.w600,
        fontSize: 18,
        color: Colors.black87,
      ),
    );
  }
}

class NumberField extends StatelessWidget {
  final TextEditingController controller;

  NumberField({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      keyboardType: TextInputType.number,
      style: const TextStyle(fontSize: 16),
      decoration: InputDecoration(
        hintText: 'Ej: 12',
        filled: true,
        fillColor: Colors.grey[100],
        contentPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide.none,
        ),
        prefixIcon: const Icon(Icons.numbers),
      ),
    );
  }
}

class Button extends StatelessWidget {
  final VoidCallback onPressed;
  final String text;

  Button({super.key, required this.onPressed, required this.text});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.blueAccent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          elevation: 5,
        ),
        child: Text(
          text,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}

class ResultadoEtiqueta extends StatelessWidget {
  final String texto;

  ResultadoEtiqueta(this.texto, {super.key});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      width: double.infinity,
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.blue[50],
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.blue),
      ),
      child: Text(
        texto,
        style: const TextStyle(fontSize: 16),
      ),
    );
  }
}

//MOLÉCULA

class NumeroInput extends StatelessWidget {
  final TextEditingController controller;

  NumeroInput({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        LabelText("Número"),
        const SizedBox(height: 8),
        NumberField(controller: controller),
      ],
    );
  }
}

//ORGANISMO

class NumeroCard extends StatefulWidget {
  @override
  State<NumeroCard> createState() => NumeroCardState();
}

class NumeroCardState extends State<NumeroCard> {
  final TextEditingController controllerNumero = TextEditingController();

  String resultado = '';

  void verificar() {
    setState(() {
      resultado = NumeroController.verificar(controllerNumero.text);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 10,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.calculate, size: 50, color: Colors.blue),
            const SizedBox(height: 10),

            NumeroInput(controller: controllerNumero),

            const SizedBox(height: 20),

            Button(onPressed: verificar, text: "Verificar"),

            const SizedBox(height: 20),

            if (resultado.isNotEmpty)
              ResultadoEtiqueta(resultado),
          ],
        ),
      ),
    );
  }
}

//PÁGINA

class NumeroPagina extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: const Text("Número Abundante"),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
        elevation: 0,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: NumeroCard(),
        ),
      ),
    );
  }
}