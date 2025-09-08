import 'package:flutter/material.dart';
import 'package:tareappg13/models/devices.dart';
import 'package:tareappg13/pages/device_page.dart';

class DevicesButton extends StatelessWidget {
  final Devices device;

  DevicesButton({required this.device});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20)
          ),
          fixedSize: Size(180, 180),
          elevation: 6,
          shadowColor: Colors.black.withOpacity(0.4)
        ),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => DevicePage(device: device))
          );          
        }, 
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              device.icon,
              size: 75,
              color: Color(0xff074988),
            ),
            Text(device.name)
          ],
        )
      ),
    );
  }
}
