import 'package:flutter/material.dart';

void main() => runApp(const CasaGamerApp());

// Mochila global de juegos
List<Map<String, String>> listaCarrito = [];

class CasaGamerApp extends StatelessWidget {
  const CasaGamerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Casa Gamer',
      theme: ThemeData(useMaterial3: true),
      home: const PantallaInicio(),
    );
  }
}

// --- PANTALLA PRINCIPAL ---
class PantallaInicio extends StatefulWidget {
  const PantallaInicio({super.key});

  @override
  State<PantallaInicio> createState() => _PantallaInicioState();
}

class _PantallaInicioState extends State<PantallaInicio> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            height: 200, 
            decoration: const BoxDecoration(
              color: Color.fromARGB(255, 120, 0, 0),
              borderRadius: BorderRadius.only(bottomLeft: Radius.circular(50), bottomRight: Radius.circular(50)),
            ),
          ),
          Column(
            children: [
              const SizedBox(height: 50),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Icon(Icons.person_pin, color: Colors.white, size: 35),
                    const Text('CASA GAMER', style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Colors.white, letterSpacing: 2)),
                    // Carrito en Home
                    _botonCarritoGlobal(context, () => setState(() {})),
                  ],
                ),
              ),
              const SizedBox(height: 35),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 10),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: [const BoxShadow(color: Colors.black12, blurRadius: 10)],
                ),
                child: const Text('ELIJE TU PLATAFORMA', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              ),
              const SizedBox(height: 80),
              Expanded(
                child: GridView.count(
                  crossAxisCount: 2,
                  padding: const EdgeInsets.all(20),
                  mainAxisSpacing: 15, crossAxisSpacing: 15,
                  childAspectRatio: 0.9, 
                  children: [
                    _botonPlataforma(context, 'Nintendo', const Color.fromARGB(255, 241, 2, 2)),
                    _botonPlataforma(context, 'PlayStation', Colors.blue),
                    _botonPlataforma(context, 'Xbox', Colors.green),
                    _botonPlataforma(context, 'PC Gamer', const Color.fromARGB(255, 145, 136, 11)),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _botonPlataforma(BuildContext context, String nombre, Color color) {
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) => PantallaCatalogo(plataforma: nombre, colorTema: color)))
        .then((_) => setState(() {}));
      },
      child: Card(
        color: color,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Center(child: Text(nombre, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18))),
      ),
    );
  }
}

// --- PANTALLA DE CATÁLOGOS (Nintendo, Xbox, etc.) ---
class PantallaCatalogo extends StatefulWidget {
  final String plataforma;
  final Color colorTema;
  const PantallaCatalogo({super.key, required this.plataforma, required this.colorTema});

  @override
  State<PantallaCatalogo> createState() => _PantallaCatalogoState();
}

class _PantallaCatalogoState extends State<PantallaCatalogo> {
  @override
  Widget build(BuildContext context) {
    // Definimos los productos según la plataforma
    List<Map<String, String>> productos = [];
    if (widget.plataforma == 'Nintendo') {
      productos = [
        {'n': 'Mario Odyssey', 'p': '55.000', 'i': 'https://exitocol.vtexassets.com/arquivos/ids/25833818/Super-Mario-Odyssey-1177544_a.jpg'},
        {'n': 'Zelda: TotK', 'p': '65.000', 'i': 'https://juegosdigitalescolombia.com/files/images/productos/1644881648-1637878298-the-legend-of-zelda-breath-of-the-wild.jpg'},
        {'n': 'mario kart', 'p': '65.000', 'i': 'https://juegosdigitalescolombia.com/files/images/productos/1644881648-1637878298-the-legend-of-zelda-breath-of-the-wild.jpg'},
        {'n': 'Zelda: TotK', 'p': '65.000', 'i': 'https://juegosdigitalescolombia.com/files/images/productos/1644881648-1637878298-the-legend-of-zelda-breath-of-the-wild.jpg'},
      ];
    } else if (widget.plataforma == 'PlayStation') {
      productos = [
        {'n': 'Spider-Man 2', 'p': '69.00', 'i': 'https://m.media-amazon.com/images/I/81Y7p-L7S6L._AC_SL1500_.jpg'},
        {'n': 'God of War', 'p': '50.00', 'i': 'https://m.media-amazon.com/images/I/81669D9-bcL._AC_SL1500_.jpg'},
      ];
    } else if (widget.plataforma == 'Xbox') {
      productos = [
        {'n': 'Halo Infinite', 'p': '55.00', 'i': 'https://m.media-amazon.com/images/I/81mD0X4U5UL._AC_SL1500_.jpg'},
        {'n': 'Forza Horizon 5', 'p': '59.00', 'i': 'https://m.media-amazon.com/images/I/819pX-u6pGL._AC_SL1500_.jpg'},
      ];
    } else {
      productos = [
        {'n': 'Tarjeta RTX 4090', 'p': '1.600', 'i': 'https://m.media-amazon.com/images/I/61K8PjKjYmL._AC_SL1500_.jpg'},
        {'n': 'Tarjeta RTX 4090', 'p': '1.600', 'i': 'https://m.media-amazon.com/images/I/61K8PjKjYmL._AC_SL1500_.jpg'},
      ];
    }

    return Scaffold(
      backgroundColor: widget.colorTema,
      // ESTA ES LA PARTE CLAVE: Agregamos el AppBar con el icono
      appBar: AppBar(
        backgroundColor: Colors.transparent, // Lo hacemos invisible para que se vea el fondo de color
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        title: Text(widget.plataforma, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 15),
            child: _botonCarritoGlobal(context, () => setState(() {})),
          )
        ],
      ),
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 10),
            child: Text('EXCLUSIVOS DISPONIBLES', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
          ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(15),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, mainAxisSpacing: 10, crossAxisSpacing: 10, childAspectRatio: 0.75),
              itemCount: productos.length,
              itemBuilder: (context, index) {
                final p = productos[index];
                return Card(
                  child: Column(
                    children: [
                      Expanded(child: Image.network(p['i']!, fit: BoxFit.cover)),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(p['n']!, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                                Text('\$ ${p['p']}', style: const TextStyle(color: Colors.green, fontSize: 10)),
                              ],
                            ),
                            IconButton(
                              icon: const Icon(Icons.add_shopping_cart, size: 20, color: Colors.green),
                              onPressed: () {
                                setState(() { listaCarrito.add(p); });
                              },
                            )
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// COMPONENTE DEL CARRITO (Unificado para todas las pantallas)
Widget _botonCarritoGlobal(BuildContext context, VoidCallback alRegresar) {
  return GestureDetector(
    onTap: () {
      if (listaCarrito.isNotEmpty) {
        Navigator.push(context, MaterialPageRoute(builder: (context) => const PantallaPago()))
        .then((_) => alRegresar());
      }
    },
    child: Stack(
      alignment: Alignment.topRight,
      children: [
        const Icon(Icons.shopping_cart, color: Colors.white, size: 32),
        if (listaCarrito.isNotEmpty)
          CircleAvatar(
            radius: 9,
            backgroundColor: Colors.green,
            child: Text('${listaCarrito.length}', style: const TextStyle(fontSize: 11, color: Colors.white, fontWeight: FontWeight.bold)),
          ),
      ],
    ),
  );
}

// PANTALLA DE PAGO
class PantallaPago extends StatelessWidget {
  const PantallaPago({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121B28),
      appBar: AppBar(title: const Text('FINALIZAR COMPRA', style: TextStyle(color: Colors.white)), backgroundColor: Colors.transparent, iconTheme: const IconThemeData(color: Colors.white)),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            const Icon(Icons.payment, color: Colors.white, size: 60),
            const SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: listaCarrito.length,
                itemBuilder: (context, index) => ListTile(
                  title: Text(listaCarrito[index]['n']!, style: const TextStyle(color: Colors.white)),
                  trailing: Text('\$ ${listaCarrito[index]['p']}', style: const TextStyle(color: Colors.greenAccent)),
                ),
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.green, minimumSize: const Size(double.infinity, 50)),
              onPressed: () {
                listaCarrito.clear();
                Navigator.of(context).popUntil((route) => route.isFirst);
              },
              child: const Text('CONFIRMAR PAGO', style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }
}