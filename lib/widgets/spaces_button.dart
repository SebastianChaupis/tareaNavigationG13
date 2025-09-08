import 'package:flutter/material.dart';

class SpacesButton extends StatelessWidget {
  final String text;
  final Widget? nextPage;

  const SpacesButton({
    required this.text,
    required this.nextPage
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20)
          ),
          fixedSize: Size(115, 115),
          elevation: 6,
          shadowColor: Colors.black.withOpacity(0.4)
        ),
        onPressed: () {
          Navigator.push(
            context, MaterialPageRoute(builder: (context)=> nextPage!),
          );
        }, 
        child: Text(
          text,
          style: TextStyle(
            fontSize: 60,            
            color: Color(0xff074988)
          )
        )
      ),
    );
  }
}
