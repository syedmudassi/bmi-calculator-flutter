import 'package:bmi_calculator/screens/results_page.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:bmi_calculator/components/reusable_card.dart';
import '../components/icon_content.dart';
import '../constant.dart';
import '../components/bottom_button.dart';
import '../components/round_icon_button.dart';
import 'package:bmi_calculator/calculator_brain.dart';

enum Gender {
  male,
  female,
}


class Inputpage extends StatefulWidget {

  @override
  State<Inputpage> createState() => _InputpageState();
}

class _InputpageState extends State<Inputpage> {

  Gender? Selectedgender;

  int height = 181;
  int weight = 60;
  int age = 20;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(child: Text('BMI CALCULATOR',style: TextStyle(color: Colors.white),)),
      ),
      body:
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: Row(
                children: [
                  Expanded(
                    child: ReusableCard(
                      onpress: (){
                        setState(() {
                          Selectedgender = Gender.male;
                        });
                      },
                      colour:  Selectedgender == Gender.male ? kActivecardcolor : kInactivecardcolor,
                      cardchild: IconContent(
                        icon: FontAwesomeIcons.mars,
                        label: 'MALE',
                      ),
                    ),
                  ),
                  Expanded(
                    child: ReusableCard(
                      onpress: (){
                        setState(() {
                          Selectedgender = Gender.female;
                        });
                      },
                      colour:  Selectedgender == Gender.female ? kActivecardcolor : kInactivecardcolor,
                      cardchild: IconContent(
                        icon: FontAwesomeIcons.venus,
                        label: 'FEMALE',
                      ),
                    ),
                  )
                ],
              ),
            ),
            Expanded(
              child: ReusableCard(
                onpress: (){

                },
                colour: kActivecardcolor,
                cardchild:
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('HEIGHT',
                    style: kLabeltextstyle,
                    ),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.baseline,
                      textBaseline: TextBaseline.alphabetic,
                      children: [
                        Text(height.toString(),
                          style: kNumbertextstyle,
                        ),
                        Text('cm',
                          style: kLabeltextstyle,
                        )
                      ],
                    ),
                    SliderTheme(
                      data: SliderTheme.of(context).copyWith(
                        thumbColor: Color(0xFFEB1555),
                        overlayColor: Color(0x29EB1555),
                        activeTrackColor: Colors.white,
                        inactiveTrackColor: Color(0xFF8D8E98),
                        thumbShape: RoundSliderThumbShape(enabledThumbRadius: 15),
                        overlayShape: RoundSliderOverlayShape(overlayRadius: 30)
                      ),
                      child: Slider(
                          value: height.toDouble(),
                          min: 120,
                          max: 220,
                          onChanged: (double newvalue){
                            setState(() {
                              height = newvalue.round();
                            });
                          }
                      ),
                    )
                  ],
                ),
              ),
            ),
            Expanded(
              child: Row(
                children: [
                  Expanded(
                    child: ReusableCard(
                      colour:  kActivecardcolor,
                      cardchild: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text('WEIGHT',style: kLabeltextstyle,),
                          Text(weight.toString(),style: kNumbertextstyle,),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                             RoundIconButton(
                                 FontAwesomeIcons.minus,
                                     () {
                               setState(() {
                                 weight--;
                               });
                             }),
                              SizedBox(width: 10,),
                              RoundIconButton(
                                FontAwesomeIcons.plus,
                                  (){
                                  setState(() {
                                    weight++;
                                  });
                                  }
                              ),
                            ],
                          )
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    child: ReusableCard(
                      colour: kActivecardcolor,
                      cardchild: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text('AGE',style: kLabeltextstyle,),
                          Text(age.toString(),style: kNumbertextstyle,),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              RoundIconButton(FontAwesomeIcons.minus,
                                      () {
                                setState(() {
                                  age--;
                                });
                              }),
                              SizedBox(width: 10,),
                              RoundIconButton(FontAwesomeIcons.plus,
                                      () {
                                setState(() {
                                  age++;
                                });
                              })
                            ],
                          )
                        ],
                      ),
                    ),
                  )

                ],
              ),
            ),
            BottomButton('CALCULATE', () {CalculatorBrain calc = CalculatorBrain(height:height,weight: weight);
                Navigator.push(context,
                MaterialPageRoute(
                    builder: (context){
                      return ResultPage(
                        bmiResult: calc.calculateBMI(),
                        resultText: calc.getResult(),
                        interpretation: calc.getInterpretation(),
                      );
                    },
                ),
                );
                },
            ),
  ],
        ),
    );
  }
}





