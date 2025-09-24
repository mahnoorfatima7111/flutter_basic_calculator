import 'package:flutter/material.dart';

class ButtonContainer extends StatelessWidget {
  final String buttonText;
  final Color buttonColor;
  final VoidCallback onTap;

  const ButtonContainer({
    super.key,
    required this.buttonColor,
    required this.buttonText,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    var width = size.width;
    var height = size.height;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        // width: 70,
        // height: 70,
        width: width * 0.136,
        height: height * 0.119,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(10)),
          color: buttonColor,
          boxShadow: [
            BoxShadow(
              color: Colors.grey,
              offset: Offset(4, 4),
              blurRadius: 3,
              spreadRadius: 0.5,
            ),
          ],
        ),
        child: Center(
          child: Text(
            buttonText,
            style: TextStyle(
              fontSize: 24,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
