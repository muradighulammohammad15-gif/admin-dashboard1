import 'package:bmi_calculator/calculator.dart';
import 'package:bmi_calculator/components/bottom_button.dart';
import 'package:bmi_calculator/constants.dart';
import 'package:bmi_calculator/components/icon_content.dart';
import 'package:bmi_calculator/screens/results_page.dart';
import 'package:bmi_calculator/components/reusable_card.dart';
import 'package:bmi_calculator/components/round_icon_button.dart';
import 'package:flutter/material.dart';



enum Gender{male, female}

class InputPage extends StatefulWidget {
  const InputPage({super.key});

  @override
  State<InputPage> createState() => _InputPageState();
}

class _InputPageState extends State<InputPage> {
  Gender? selectedGender;
  int height = 160;
  int weight = 60;
  int age = 20;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(

        title: Text('BMI CALCULATOR',
          // style: TextStyle(color: Colors.white),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(child: Row(
            children: [
              Expanded(
                child: ReusableCard(
                  onPress: (){
                    setState(() {
                      selectedGender = Gender.male;
                    });
                  },
                  color: selectedGender == Gender.male
                      ? kActiveCardColor
                      : kInactiveCardColor,
                child: IconContent(
                  icon: Icons.male,
                  label: 'MALE',
                ),
                              ),
              ),
              Expanded(
                  child: ReusableCard(
                    onPress: (){
                      setState(() {
                        selectedGender = Gender.female;
                      });
                    },
                    color: selectedGender == Gender.female
                        ? kActiveCardColor
                        : kInactiveCardColor,
                                  child: IconContent(
                  icon: Icons.female,
                  label: 'FEMALE',
                                  ),
                                )),
            ],
          )),
          Expanded(child: ReusableCard(
            color: Color(0xFF1D1E33),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('HEIGHT',
                style: kLabelTextStyle,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    Text(
                      height.toString(),
                    style: kNumberTextStyle,
                    ),
                    Text(
                      'cm',
                    style: kLabelTextStyle,
                    ),
                  ],
                ),
                SliderTheme(
                  data: SliderTheme.of(context).copyWith(
                    trackHeight: 1,
                    inactiveTrackColor: Color(0xFF8D8E98),
                    activeTrackColor: Colors.white,
                    overlayColor: Color(0x1fEB1555),
                    thumbColor: Color(0xFFEB1555),
                    thumbShape:
                      RoundSliderThumbShape(enabledThumbRadius: 10),
                    overlayShape:
                      RoundSliderOverlayShape(overlayRadius: 20)
                  ),
                  child: Slider(
                    value: height.toDouble(),
                      min: 120,
                      max: 220,
                      onChanged: (double newValue){
                    setState(() {
                      height = newValue.round();
                    });

                      },),
                ),
              ],
            ),
          ),
          ),
          Expanded(child: Row(
            children: [
              Expanded(
                  child: ReusableCard(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'WEIGHT',
                          style: kLabelTextStyle,
                        ),
                        Text(
                          weight.toString(),
                          style: kNumberTextStyle,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            RoundIconButton(icon: Icons.remove, onPress: (){
                              setState(() {
                                weight--;
                              });
                            }),
                            SizedBox(width: 35),
                            RoundIconButton(icon: Icons.add, onPress: (){
                              setState(() {
                                weight++;
                              });
                            },),
                          ],
                        ),

                      ],
                    ),
                  )),
              Expanded(child: ReusableCard(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'AGE',
                      style: kLabelTextStyle,
                    ),
                    Text(
                      age.toString(),
                      style: kNumberTextStyle,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        RoundIconButton(
                            icon: Icons.remove, onPress: (){
                              setState(() {
                                age--;
                              });
                        }),
                        // FloatingActionButton(
                        //   backgroundColor: Color(0xFF4C4F5E),
                        //   onPressed: (){},
                        //   child: Icon(
                        //     Icons.add,
                        //     color: Colors.white,
                        //   ),
                        //   shape: CircleBorder(),
                        //   mini: true,
                        // ),
                        SizedBox(width: 35),
                        RoundIconButton(
                            icon: Icons.add, onPress:
                        (){
                              setState(() {
                                age++;
                              });
                        }),
                      ],
                    ),
                  ],
                ),
              )),
            ],
          )),
          BottomButton(
            title: 'CALCULATE YOUR BMI',
            onTop: (){
              Calculator calculator = Calculator(height: height, weight: weight);
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => ResultsPage(
                        bmiResult: calculator.calculateBMI(),
                        resultText: calculator.getResult(),
                        interpretation: calculator.getInterpretation(),
                      ),
                  ),
              );
            },
          )
        ],
      ),
    );
  }
}








