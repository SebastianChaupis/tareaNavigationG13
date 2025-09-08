import 'package:flutter/material.dart';
import 'package:tareappg13/pages/menu_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: NetworkImage(
              'https://www.electricidadexpertos.com/wp-content/uploads/2024/11/Termostato-inteligente-en-un-salon-moderno-espanol.webp'
            ), 
            fit: BoxFit.cover,
            alignment: Alignment.topRight,
            colorFilter: ColorFilter.mode(
              Colors.blueAccent.withOpacity(0.8), 
              BlendMode.overlay, 
            ),
          )
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(height: 200),
              Text(
                "Navicury",
                style: TextStyle(
                  fontSize: 60,
                  fontWeight: FontWeight.w500,
                  color: Colors.white
                ),
              ),
              SizedBox(height: 40),
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context, 
                    MaterialPageRoute(
                      builder: (context) => MenuPage()
                    )
                  );
                },
                child: Transform.scale(
                  scaleX: 1.0,
                  scaleY: 1.5,
                  child: Icon(
                    Icons.fingerprint,
                    size: 80,         
                    color: Colors.white       
                  ),
                ),
              ),
              SizedBox(height: 40),
              Text("Presione la pantalla con su dedo", 
              style: TextStyle(
                  color: Colors.white)
                  )
            ],
          ),
        ),
      ),
    );
  }
}
