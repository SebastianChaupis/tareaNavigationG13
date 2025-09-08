import 'package:flutter/material.dart';
import 'package:tareappg13/models/devices.dart';
import 'package:tareappg13/pages/slider_page.dart';
import 'package:tareappg13/widgets/devices_button.dart';
import 'package:tareappg13/widgets/spaces_button.dart';

class MenuPage extends StatelessWidget {

  final List<Devices> devicesList = [
  Devices(
    name: "TV",
    model: "Samsung QLED",
    mac: "00:1A:2B:3C:4D:5E",
    icon: Icons.tv
  ),
  Devices(
    name: "Refrigerador",
    model: "LG InstaView",
    mac: "11:22:33:44:55:66",
    icon: Icons.kitchen_outlined
  ),
  Devices(
    name: "Puerta sala",
    model: "SmartDoor v2",
    mac: "AA:BB:CC:DD:EE:FF",
    icon: Icons.door_back_door_outlined
  ),
  Devices(
    name: "Cochera",
    model: "GarageMaster 3000",
    mac: "77:88:99:AA:BB:CC",
    icon: Icons.directions_car
  ),
];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Navicury',
          style: TextStyle(
            color: Colors.white
          )
        ), 
        centerTitle: true, 
        automaticallyImplyLeading: false,
        backgroundColor: Color(0xff054A88),        
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Column(
              children: [
                SizedBox(height: 10),   
                Row(
                  children: [
                    Text('Espacios',style: TextStyle(
                      fontWeight: FontWeight.bold
                    )),
                  ],
                ),    
                SizedBox(height: 20),        
                Row(
                  children: [    
                    SpacesButton(text: 'A',nextPage: SliderPage(),),   
                    SpacesButton(text: 'B',nextPage: SliderPage(),), 
                    SpacesButton(text: 'C',nextPage: SliderPage(),), 
                  ],
                ),
                SizedBox(height: 20),   
                Column(
                  children: [
                    Row(
                      children: [
                        Text('Equipos conectados',style: TextStyle(
                          fontWeight: FontWeight.bold
                        )),
                      ],
                    ),
                    SizedBox(height: 10),   
                    SizedBox(
                      height: 450,
                      child: GridView.count(
                        crossAxisCount: 2,
                        children: devicesList.map((device) {
                          return DevicesButton(device: device); 
                        }).toList(),
                      ),
                    ),
                  ],
                ),                    
              ],
            )
          ],
        ),
      ),
    );
  }
}