import 'package:flutter/material.dart'; //Material de dar importado
void main() {
  runApp(const PasoApp());
}
//widget principal
class PasoApp extends StatelessWidget {
  const PasoApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.orange, //color principal naranja
      ),
      home: const ContadorPage(),
    );
  }
}

//Estado inicial
class ContadorPage extends StatefulWidget {
  const ContadorPage({super.key});
  @override
  State<ContadorPage> createState() => _ContadorPageState();
}

class _ContadorPageState extends State<ContadorPage> {
  int contador = 0; //valor inicial

  // AUmenta
  void sumar(int valor) {
    setState(() {
      contador += valor;
    });
  }
  // Decrementa
  void restar() {
    setState(() {
      if (contador > 0) {
        contador -= 1;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Contador"),
        centerTitle: true,
        backgroundColor: Colors.orange,
      ),
      body: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        color: Colors.orange.shade50,//fondo
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            const Text(
              "Valor actual",
              style: TextStyle(fontSize: 22, color: Colors.black54),//fuente y color del material
            ),

            const SizedBox(height: 10),
            Text(
              "$contador",
              style: const TextStyle(
                fontSize: 50,
                fontWeight: FontWeight.bold,
                color: Colors.orange,
              ),
            ),
            const SizedBox(height: 30),
            //BOtones
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // +
                ElevatedButton(
                  onPressed: () => sumar(1),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 15),
                  ),
                  child: const Text("+1"),
                ),

                const SizedBox(width: 10),

                // + 5
                ElevatedButton(
                  onPressed: () => sumar(5),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepOrange,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 15),
                  ),
                  child: const Text("+5"),
                ),
                const SizedBox(width: 10),

                //-
                ElevatedButton(
                  onPressed: restar,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orangeAccent,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 15),
                  ),
                  child: const Text("-"),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}