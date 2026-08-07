import 'package:flutter/material.dart';
import 'package:squiggly_slider/slider.dart';

class QuestionAmountSlider extends StatelessWidget {
  final ValueNotifier<double> notifier;

  const QuestionAmountSlider({
    super.key,
    required this.notifier,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [

        ValueListenableBuilder(
          valueListenable: notifier,
          builder: (context, value, _) {
            return Row(
              children: [
                const Text(
                  'Questions amount: ',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey,
                  ),
                ),

                Text(
                  value.round().toString(),
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.deepPurple,
                  ),
                ),
              ],
            );
          },
        ),


        const SizedBox(height: 6),


        ValueListenableBuilder(
    valueListenable: notifier,
    builder: (context, double value, _) {
    return Transform.scale(
    scaleX: 1.15,
    child: SquigglySlider(
    min: 1,
    max: 20,

    value: value.round().toDouble(),

    squiggleAmplitude: 5,
    squiggleWavelength: 5,
    squiggleSpeed: 0.3,

    onChanged: (value) {
    notifier.value = value;
    },
    ),
    );
    },
    )
      ],
    );
  }
}