import 'package:bmi_calculatour/widgets/background_left_shape.dart';
import 'package:bmi_calculatour/widgets/background_right_shape.dart';
import 'package:flutter/material.dart';
import 'package:bmi_calculatour/constant/constant.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final weightContoler = TextEditingController();
  final heightContoler = TextEditingController();

  double resultBMI = 0;
  String resultText = '';
  double widthGood = 100;
  double withBad = 100;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
        appBar: AppBar(
          centerTitle: true,
          backgroundColor: Colors.transparent,
          elevation: 0,
          title: Text(
            'توچنده BMI',
          style: TextStyle(
            color: blackBackground,
          ),
          ),
        ),
        body: SafeArea(child: 
        Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Container(
              width: 130,
              child: TextField(
                controller: weightContoler,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 20.0,
                  fontWeight: FontWeight.bold,
                  color: orangeBackground,
                ),
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  border: InputBorder.none,
                  hintText: 'وزن',
                  hintStyle: TextStyle(
                    color: orangeBackground.withValues(alpha: 0.5),
                  ),
                ),
              ),
            ),
            Container(
              width: 130,
              child: TextField(
                controller: heightContoler,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 20.0,
                  fontWeight: FontWeight.bold,
                  color: orangeBackground,
                ),
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  border: InputBorder.none,
                  hintText: 'قد',
                  hintStyle: TextStyle(
                    color: orangeBackground.withValues(alpha: 0.5),
                  ),
                ),
              ),
            ),
              ],
            ),
            SizedBox(
              height: 40.0,
            ),
            InkWell(
              onTap: () {
                final weight = double.parse(weightContoler.text);
                final height = double.parse(heightContoler.text);

                setState(() {
                  resultBMI = weight / (height * height);

                  if (resultBMI > 25) {
                    withBad = 270;
                    widthGood = 50;
                    resultText = 'شما اضافه وزن دارید';
                  }else if(resultBMI <= 18.5 && resultBMI <= 25){
                    withBad = 50;
                    widthGood = 270;
                    resultText = 'وزن شما نرمال است';
                  }else{
                    withBad = 50;
                    widthGood = 50;
                    resultText = 'شما کمبود وزن دارید';
                  }
                });
              },
              child: Text(
                '!محاسبه کن',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
                ),
            ),
              SizedBox(
              height: 40.0,
            ),
            Text(
              '${resultBMI.toStringAsFixed(2)}',
              style: TextStyle(
                fontSize: 64,
                fontWeight: FontWeight.bold,
              ),
              ),
            Text(
              '$resultText',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 32,
                color: orangeBackground,
              ),
              ),
              SizedBox(
                height: 60,
              ),
              BackgroundRightShape(
                width: withBad,
              ),
              SizedBox(
                height: 15,
              ),
              BackgroundLeftShape(
                width: widthGood,
              ),
          ],
        ),
        ),
      );
  }
}