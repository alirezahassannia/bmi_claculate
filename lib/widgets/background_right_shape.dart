import 'package:bmi_calculatour/constant/constant.dart';
import 'package:flutter/material.dart';

class BackgroundRightShape extends StatelessWidget {
  final double width;
  const BackgroundRightShape({super.key,this.width=0});

  @override
  Widget build(BuildContext context) {
    return Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            SizedBox(width: 5),
            Text(
              'شاخص منفی',
              style: TextStyle(
                color: Colors.red,
              ),
              ),
            Container(
            width:width,
            height: 30.0,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.only(
                topLeft:  Radius.circular(20.0),
              ),
              color: redBackground,
            ),
          ),
          ],
        );
  }
}