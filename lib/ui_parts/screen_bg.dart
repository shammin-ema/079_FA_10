import 'package:flutter/material.dart';

// this widget shows a full screen background image
class ScreenBg extends StatelessWidget 
{
  const ScreenBg({super.key});
  @override
  Widget build(BuildContext context) 
  {
    return Stack(
      children: [
        // this takes full screen height and width
        SizedBox(
          height: MediaQuery.of(context).size.height * 1,
          width: double.infinity,
          child: Image.asset(
            'assets/bg_image1.jpg', // background image from assets
            fit: BoxFit.cover, // cover the full area
          ),
        ),
        
        // back arrow button on top left
        Positioned(
          top: 20,
          left: 10,
          child: IconButton(
            icon: Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () 
            {
              Navigator.of(context).maybePop(); // go back if possible
            },
          ),
        ),
      ],
    );
  }
}
 