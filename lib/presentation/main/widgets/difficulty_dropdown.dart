import 'package:dropdown_flutter/custom_dropdown.dart';
import 'package:flutter/material.dart';

class DifficultyDropdown extends StatelessWidget {
  final List<String> difficulties;
  final String? selectedDifficulty;
  final ValueChanged<String?> onChanged;

  const DifficultyDropdown({
    super.key,
    required this.difficulties,
    required this.selectedDifficulty,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        const Text(
          'Difficulty',
          style: TextStyle(
            fontSize: 14,
            color: Colors.grey,
          ),
        ),
        SizedBox(
          width: 280,
          height: 56,

          child: DropdownFlutter<String>(
            items: difficulties,

            hintText: 'ALL',
            initialItem: selectedDifficulty,

            listItemBuilder: (context, item, index, isSelected) {
              return Text(item);
            },

            headerBuilder: (context, item, enabled) {
              return Text(item, style: const TextStyle(fontSize: 15));
            },

            onChanged: onChanged,

            decoration: CustomDropdownDecoration(
              closedFillColor: Colors.white,

              closedBorder: Border.all(color: Colors.grey.shade100),

              closedBorderRadius: BorderRadius.circular(6),

              expandedBorderRadius: BorderRadius.circular(6),

              expandedFillColor: Colors.white,
              closedSuffixIcon: const Icon(
                Icons.arrow_drop_down,
                color: Color(0xff6674F5),
                size: 34,
              ),
              expandedSuffixIcon: const Icon(
                Icons.arrow_drop_up,
                color: Color(0xff6674F5),
                size: 34,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
