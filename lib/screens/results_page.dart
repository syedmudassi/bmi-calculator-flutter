import 'package:bmi_calculator/constant.dart';
import 'package:bmi_calculator/components/reusable_card.dart';
import 'package:flutter/material.dart';
import '../components/bottom_button.dart';

class ResultPage extends StatefulWidget {

  ResultPage({required this.bmiResult,required this.resultText,required this.interpretation});

 final String bmiResult;
 final String resultText;
 final String interpretation;

  @override
  State<ResultPage> createState() => _ResultPageState();
}

class _ResultPageState extends State<ResultPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(child: Text('BMI CALCULATOR',style: TextStyle(color: Colors.white))),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
        Container(
          padding: EdgeInsets.all(15),
         alignment: Alignment.bottomLeft,
              child: Text('Your Result',
                style: ktitletextstyle,
            ),
        ),
        Expanded(
          flex: 5,
          child: ReusableCard(colour: kActivecardcolor, cardchild:
          Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(widget.resultText.toUpperCase(),
                  style: kResultTextStyle,
              ),
              Text(widget.bmiResult,
                style: kBMITextStyle,
              ),
              Text(
                widget.interpretation,
                style: kBodyTextStyle,
                textAlign: TextAlign.center,
              )
            ],
          )
          )
        ),
          BottomButton('RE-CALCULATE', () => Navigator.pop(context))
        ],
      ),

    );
  }
}

