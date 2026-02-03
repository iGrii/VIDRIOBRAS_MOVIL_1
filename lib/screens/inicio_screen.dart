import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class InicioScreen extends StatefulWidget {
  const InicioScreen({super.key});

  @override
  State<InicioScreen> createState() => _InicioScreenState();
}

class _InicioScreenState extends State<InicioScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // El color de fondo ya viene del main (Theme), pero el Stack lo cubre
      body: Stack(
        children: [
          // 1. Fondo Inferior Izquierdo
          Positioned(
            bottom: -160,
            left: 0,
            child: Transform.rotate(
              angle: -50 * (math.pi / 180), 
              child: Image.asset("assets/images/celeste.png", width: 250),
            ),
          ),

          // 2. Fondo Superior Derecho
          Positioned(
            top: -100,
            right: -100,
            child: Transform.rotate(
              angle: 150 * (math.pi / 180),
              child: Image.asset("assets/images/celeste.png", width: 250),
            ),
          ),

          // 3. Logo Central (Opcional, recuperado del diseño original)
          Positioned(
             top: 100,
             left: 0,
             right: 0,
             child: Center(
               child: Image.asset('assets/images/rojo.png', height: 100),
             ),
          ),

          // 4. Capa de UI (Botones)
          SafeArea(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const SizedBox(height: 100), // Espacio para el logo si lo usas
                  
                  // Botón 1: OPERACIONES
                  _botonPersonalizado(
                    context, 
                    texto: "OPERACIONES", 
                    color: const Color(0xFF7EC8E3),
                    origen: 'Operaciones'
                  ),
                  
                  const SizedBox(height: 20),
                  
                  // Botón 2: ALMACÉN
                  _botonPersonalizado(
                    context, 
                    texto: "ALMACÉN", 
                    color: const Color(0xFFB5391A),
                    origen: 'Almacén'
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _botonPersonalizado(BuildContext context, {required String texto, required Color color, required String origen}) {
    return SizedBox(
      width: 220,
      height: 55,
      child: ElevatedButton(
        onPressed: () {
          // Navegación con GoRouter pasando parámetros
          context.push('/login', extra: origen);
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: Colors.white,
          elevation: 5,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
        child: Text(
          texto,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, letterSpacing: 1),
        ),
      ),
    );
  }
}