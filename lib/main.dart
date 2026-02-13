import 'package:flutter/material.dart';

void main() => runApp(const CasaGamerApp());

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
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(50),
                bottomRight: Radius.circular(50),
              ),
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
                    const Text(
                      'CASA GAMER',
                      style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Colors.white, letterSpacing: 2),
                    ),
                    // BOTÓN DEL CARRITO: Ahora navega a la pasarela de pago
                    GestureDetector(
                      onTap: () {
                        if (listaCarrito.isNotEmpty) {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => const PantallaPago()),
                          ).then((_) => setState(() {}));
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('El carrito está vacío'), duration: Duration(seconds: 1)),
                          );
                        }
                      },
                      child: Stack(
                        alignment: Alignment.topRight,
                        children: [
                          const Icon(Icons.shopping_cart, color: Colors.white, size: 30),
                          if (listaCarrito.isNotEmpty)
                            CircleAvatar(
                              radius: 8,
                              backgroundColor: Colors.green,
                              child: Text(
                                '${listaCarrito.length}',
                                style: const TextStyle(fontSize: 10, color: Colors.white, fontWeight: FontWeight.bold),
                              ),
                            ),
                        ],
                      ),
                    ),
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
                child: const Text(
                  'ELIJE TU PLATAFORMA',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
              ),
              const SizedBox(height: 80),
              Expanded(
                child: GridView.count(
                  crossAxisCount: 2,
                  padding: const EdgeInsets.all(20),
                  mainAxisSpacing: 15,
                  crossAxisSpacing: 15,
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
      bottomNavigationBar: BottomAppBar(
        height: 70,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Image.network('https://cdn-icons-png.flaticon.com/512/733/733547.png', width: 40),
            Image.network('https://cdn-icons-png.flaticon.com/512/174/174855.png', width: 40),
            Image.network('https://cdn-icons-png.flaticon.com/512/3536/3536445.png', width: 40),
          ],
        ),
      ),
    );
  }

  Widget _botonPlataforma(BuildContext context, String nombre, Color color) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => PantallaCatalogo(plataforma: nombre, colorTema: color),
          ),
        ).then((_) => setState(() {}));
      },
      child: Card(
        color: color,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Center(
          child: Text(nombre, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
        ),
      ),
    );
  }
}

// MANTENEMOS TU CATÁLOGO IGUAL
class PantallaCatalogo extends StatelessWidget {
  final String plataforma;
  final Color colorTema;

  const PantallaCatalogo({super.key, required this.plataforma, required this.colorTema});

  @override
  Widget build(BuildContext context) {
    List<Map<String, String>> productos = [];

    if (plataforma == 'Nintendo') {
      productos = [
        {'n': 'Mario Odyssey', 'p': '55.000', 'i': 'https://exitocol.vtexassets.com/arquivos/ids/25833818/Super-Mario-Odyssey-1177544_a.jpg?v=638699621263270000'},
        {'n': 'Zelda: TotK', 'p': '65.000', 'i': 'https://juegosdigitalescolombia.com/files/images/productos/1644881648-1637878298-the-legend-of-zelda-breath-of-the-wild.jpg'},
        {'n': 'Super Mario Bros Wonder', 'p': '65.000', 'i': 'https://juegosdigitalescolombia.com/files/images/productos/1697566710-super-mario-bros-wonder-nintendo-switch-pre-orden-0.jpg'},
        {'n': ' Donkey Kong Country Tropical Freeze Switch', 'p': '65.000', 'i': 'https://www.ktronix.com/medias/045496592660-001-750Wx750H?context=bWFzdGVyfGltYWdlc3w2NDYzNnxpbWFnZS93ZWJwfGFEZGtMMmcwT1M4eE5EYzNNRFE0TXpNMk16ZzNNQzh3TkRVME9UWTFPVEkyTmpCZk1EQXhYemMxTUZkNE56VXdTQXxmMTFlZmEwNzg4MDIyYWZkNjc1MTczODFlZmZjYjMyNzg2MGRiY2Y0ZDE3OTcxNDdmYzhiYmUyOTRjOTY5YTJi'},
      ];
    } else if (plataforma == 'PlayStation') {
      productos = [
        {'n': 'Spider-Man 2', 'p': '69.00', 'i': 'https://http2.mlstatic.com/D_Q_NP_2X_600285-MCO97404068578_112025-T.webp'},
        {'n': 'Control PLAYSTATION PS5 DualSense Rojo Cósmico', 'p': '69.00', 'i': 'https://www.alkomprar.com/medias/711719574316-001-750Wx750H?context=bWFzdGVyfGltYWdlc3wxMzkzNnxpbWFnZS93ZWJwfGFEWmpMMmhqTlM4eE5ETTVPRFE1TlRnMU1EVXlOaTgzTVRFM01UazFOelF6TVRaZk1EQXhYemMxTUZkNE56VXdTQXxlZTMzYTUwYzQzNjc0ZDQ4OTQzZWQ0NGExNWVkOGZiNmRkOTg0MWM3ZjA0ZjlhMjA2MGJkNGQ5MWQ2MGRkMDhj'},
        {'n': 'God of War', 'p': '50.00', 'i': 'https://juegosdigitalescolombia.com/files/images/productos/1764614798-god-of-war-ps5-0.webp'},
        {'n': 'God Of War Ragnarok', 'p': '50.00', 'i': 'https://panamericana.vtexassets.com/arquivos/ids/453034/juego-god-of-war-ragnarok-ps5-711719547013.jpg?v=637966074097030000'}
        
      ];
    } else if (plataforma == 'Xbox') {
      productos = [
        {'n': 'Halo Infinite', 'p': '55.00', 'i': 'https://juegosdigitalescolombia.com/files/images/productos/1644613688-halo-infinite-xbox-series-xs.jpg'},
        {'n': 'Gears of War: Ultimate Edition', 'p': '55.00', 'i': 'https://www.juegosdigitalescolombia.com/files/images/productos/1756928059-gears-of-war-ultimate-edition-xbox-series-xs-0.webp'},
        {'n': 'Forza Horizon 5 ', 'p': '55.00', 'i': 'https://juegosdigitalescolombia.com/files/images/productos/1658270695-forza-horizon-5-xbox-series-xs-0.jpg'},

         {'n': 'Controles Xbox One Series ', 'p': '55.00', 'i': 'https://tecnotiendas.com.co/wp-content/uploads/2022/10/caja-control-xbox-one-series-negro-600x600.jpg'},
      ];
    } else if (plataforma == 'PC Gamer') {
      productos = [
        {'n': 'Rtx 460', 'p': '1.600', 'i': 'https://http2.mlstatic.com/D_Q_NP_2X_916545-CBT81022679143_112024-T.webp'},
        {'n': 'Teclado Gamer Mecánico RGB 87 ', 'p': '1.600', 'i': 'https://media.falabella.com/sodimacCO/509567/public'},
      ];
    }

    return Scaffold(
      backgroundColor: colorTema,
      appBar: AppBar(
        title: Text('CATÁLOGO $plataforma'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.all(20),
            child: Text(
              'EXCLUSIVOS DISPONIBLES',
              style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(15),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                childAspectRatio: 0.75, 
              ),
              itemCount: productos.length,
              itemBuilder: (context, index) {
                return _tarjetaProducto(
                  context, 
                  productos[index]['n']!, 
                  productos[index]['p']!, 
                  productos[index]['i']!
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _tarjetaProducto(BuildContext context, String nombre, String precio, String urlImagen) {
    return Card(
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Column(
        children: [
          Expanded(
            child: Image.network(
              urlImagen, fit: BoxFit.cover, width: double.infinity,
              errorBuilder: (context, error, stackTrace) => const Icon(Icons.videogame_asset, size: 50),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                Text(nombre, style: const TextStyle(fontWeight: FontWeight.bold), maxLines: 1, overflow: TextOverflow.ellipsis),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('\$ $precio', style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold, fontSize: 12)),
                    GestureDetector(
                      onTap: () {
                        listaCarrito.add({'n': nombre, 'p': precio, 'i': urlImagen});
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('$nombre añadido'), backgroundColor: Colors.green, duration: const Duration(milliseconds: 500)),
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(color: Colors.green, borderRadius: BorderRadius.circular(8)),
                        child: const Icon(Icons.add_shopping_cart, size: 18, color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// --- NUEVA PANTALLA: PASARELA DE PAGO ---
class PantallaPago extends StatelessWidget {
  const PantallaPago({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121B28), // Azul oscuro de tu imagen de referencia
      appBar: AppBar(
        title: const Text('FINALIZAR COMPRA', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Center(child: Text('SELECCIONA TU MÉTODO DE PAGO', style: TextStyle(color: Colors.white70, fontSize: 12))),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _metodoPago(Icons.credit_card, "Tarjeta"),
                _metodoPago(Icons.paypal, "PayPal"),
                _metodoPago(Icons.account_balance_wallet, "Google Pay"),
              ],
            ),
            const SizedBox(height: 40),
            const Text('RESUMEN DEL PEDIDO', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 10),
            Expanded(
              child: ListView.builder(
                itemCount: listaCarrito.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(listaCarrito[index]['n']!, style: const TextStyle(color: Colors.white, fontSize: 14)),
                    trailing: Text('\$ ${listaCarrito[index]['p']}', style: const TextStyle(color: Colors.white70)),
                  );
                },
              ),
            ),
            const Divider(color: Colors.white24),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF4CAF50),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                ),
                onPressed: () {
                  listaCarrito.clear();
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('¡Compra realizada con éxito!'), backgroundColor: Colors.blue),
                  );
                },
                child: const Text('CONFIRMAR PAGO', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _metodoPago(IconData icono, String nombre) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.white24),
          ),
          child: Icon(icono, color: Colors.white, size: 30),
        ),
        const SizedBox(height: 5),
        Text(nombre, style: const TextStyle(color: Colors.white70, fontSize: 10)),
      ],
    );
  }
}