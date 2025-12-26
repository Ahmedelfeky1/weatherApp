import 'package:flutter/material.dart';

class NoDataBody extends StatelessWidget {
  const NoDataBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: double.infinity,
      width: double.infinity,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage("assets/images/bg.png"),
          fit: BoxFit.cover,
        ),
      ),
      child: Column(
        children: [

          Spacer(),
          Text(
            "There is no Weather data ",
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
              decoration: TextDecoration.none,
            ),
          ),
          SizedBox(height: 10),
          Text(
            "Search Now ...",
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
              decoration: TextDecoration.none,
            ),
          ),
          Spacer(),
          Image(image: AssetImage("assets/images/House.png")),
        ],
      ),
    );
  }
}
