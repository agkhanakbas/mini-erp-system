import 'package:MSB_Musteri_Platformu/girisEkrani.dart';
import 'package:flutter/material.dart';

class AcilisEkrani extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        Image.asset(
          'assets/acilisekrani.png',
          fit: BoxFit.fill,
        ),
        Positioned(
          top: 92,
          left: 370,
          child: GestureDetector(
            onTap: () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (context) => GirisEkrani()));
            },
            child: Image.asset(
              'assets/girislogo.png',
              height: 200,
              width: 200,
            ),
          ),
        ),
      ],
    );
  }
}
