import 'package:flutter/material.dart';
import 'package:loay_bmi_assignment/core/colors.dart';
import 'package:loay_bmi_assignment/page/result_screen.dart';
import 'package:loay_bmi_assignment/widgets/gender_card.dart';
import 'package:loay_bmi_assignment/widgets/main_button.dart';
import 'package:loay_bmi_assignment/widgets/weight_age_card.dart';
class BmiScreen extends StatefulWidget {
  const BmiScreen({super.key});
  @override
  State<BmiScreen> createState() => _BmiScreenState();
}

class _BmiScreenState extends State<BmiScreen> {
  int height = 170;
  bool isMale = true;
  int weight = 60;
  int age = 24;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor:
         AppColors.backgroundgColor,
        title: const Text(
          'BMI Calculator',
          style: 
          TextStyle(color:
           AppColors.whiteColor),
        ),
      ),
      body: Padding(
        padding:
         const EdgeInsets.all(15),
        child: Column(
          spacing: 10,
          children: [
            maleAndFemale(),
            heightUi(),
            weightAndAge(),
            MainButton(
          onTap: () {
                double result = weight / (height * height * 0.0001);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ResultScreen(result: result),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
  Expanded heightUi() {
    return Expanded(
      child: Container(
        decoration: BoxDecoration(
          color:
           AppColors.secondaryColor,
          borderRadius:
           BorderRadius.circular(10),
        ),
        child:
         Column(
          mainAxisAlignment:
           MainAxisAlignment.center,
          spacing: 10,
          children: [
            Text(
              'Height',
              style: TextStyle(color: AppColors.whiteColor, fontSize: 18),
            ),
            Row(
              mainAxisAlignment:
               MainAxisAlignment.center,
              crossAxisAlignment: 
              CrossAxisAlignment.baseline,
              textBaseline:
               TextBaseline.alphabetic,
              children: [
                Text(
                  height.toString(),
                  style: 
                  TextStyle(
                    color:
                     AppColors.whiteColor,
                    fontSize: 40,
                    fontWeight:
                     FontWeight.bold,
                  ),
                ),
                Text('cm', 
                style: 
                TextStyle(color: AppColors.whiteColor)),
              ],
            ),
            Slider(
              value: height.toDouble(),
              min: 80,
              max: 220,
              onChanged: (value) {
                setState(() {
                  height = value.toInt();
                });
              },
              activeColor: AppColors.primaryColor,
              inactiveColor: AppColors.greyColor,
            ),
          ],
        ),
      ),
    );
  }

  Expanded maleAndFemale() {
    return Expanded(
      child: Row(
        spacing: 10,
        children: [
          GenderCard(

            title: 'male',
            icon: Icons.male,
            color: isMale ?
             AppColors.primaryColor : AppColors.secondaryColor,
            onTap: () {
              setState(() {
                isMale = true;
              });
            },
          ),
          GenderCard(
            title: 'female',
            icon: Icons.female,
            color: !isMale ? AppColors.primaryColor : AppColors.secondaryColor,
            onTap: () {
              setState(() {
                isMale = false;
              });
            },
          ),
        ],
      ),
    );
  }

  Expanded weightAndAge() {
    return Expanded(
      child: Row(
        spacing: 10,
        children: [
          WeightAgeCard(
            title: 'weight',
            value: weight,
            onAdd: () {
              setState(() {
                weight++;
              });
            },
            onRemove: () {
              if (weight > 30) {
                setState(() {
                  weight--;
                });
              }
            },
          ),
          WeightAgeCard(
            title: 'age',
            value: age,
            onAdd: () {
              setState(() {
                age++;
              });
            },
            onRemove: () {
              if (age > 18) {
                setState(() {
                  age--;
                });
              }
            },
          ),
        ],
      ),
    );
  }
}