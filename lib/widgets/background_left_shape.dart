import 'package:bmi_calculatour/constant/constant.dart';
import 'package:flutter/material.dart';

class BackgroundLeftShape extends StatelessWidget {
  final double width;
  
  const BackgroundLeftShape({super.key,this.width = 0});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [

        Container(
          width: width,
          height: 30.0,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.only(
              bottomRight: Radius.circular(20.0),
            ),
            color: greenBackground,
          ),
        ),
        SizedBox(width: 5),
        Text(
          'شاخص مثبت',
          style: TextStyle(
            color: Colors.green,
          ),
          ),
      ],
    );
  }
}