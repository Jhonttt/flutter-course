import 'package:flutter/widgets.dart';
import 'package:imc_calculator/components/gender_selector.dart';
import 'package:imc_calculator/components/height_selector.dart';
import 'package:imc_calculator/components/number_selector.dart';
import 'package:imc_calculator/core/app_colors.dart';
import 'package:imc_calculator/core/text_styles.dart';
import 'package:imc_calculator/screens/imc_result_screen.dart';
import 'package:material_ui/material_ui.dart';

int increment(int value) {
  return value + 1;
}

int decrement(int value) {
  return value - 1;
}

class ImcHomeScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<ImcHomeScreen> createState() => _ImcHomeScreenState();
}

class _ImcHomeScreenState extends State<ImcHomeScreen> {
  double selectedHeight = 175;
  int selectedWeight = 80;
  int selectedAge = 30;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GenderSelector(),
        HeightSelector(
          selectedHeight: selectedHeight,
          onMove: (value) {
            setState(() {
              selectedHeight = value;
            });
          },
        ),
        Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Expanded(
                child: NumberSelector(
                  title: "Peso",
                  value: selectedWeight,
                  onDecrement: () {
                    setState(() {
                      selectedWeight = decrement(selectedWeight);
                    });
                  },
                  onIncrement: () {
                    setState(() {
                      selectedWeight = increment(selectedWeight);
                    });
                  },
                ),
              ),
              SizedBox(width: 16),
              Expanded(
                child: NumberSelector(
                  title: "Edad",
                  value: selectedAge,
                  onDecrement: () {
                    setState(() {
                      selectedAge = decrement(selectedAge);
                    });
                  },
                  onIncrement: () {
                    setState(() {
                      selectedAge = increment(selectedAge);
                    });
                  },
                ),
              ),
            ],
          ),
        ),
        Spacer(),
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: SizedBox(
            height: 60,
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ImcResultScreen(height: selectedHeight, weight: selectedWeight)),
                );
              },
              style: ButtonStyle(
                shape: WidgetStateProperty.all(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(8),
                  ),
                ),
                backgroundColor: WidgetStateProperty.all(AppColors.primary),
              ),
              child: Text("Calcular", style: TextStyles.bodyText),
            ),
          ),
        ),
      ],
    );
  }
}
