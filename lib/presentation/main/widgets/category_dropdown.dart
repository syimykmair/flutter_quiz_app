import 'package:dropdown_flutter/custom_dropdown.dart';
import 'package:flutter/material.dart';
import 'package:quiz_app/data/model/category_model.dart';

class CategoryDropdown extends StatelessWidget {
  final List<CategoryModel> categories;
  final CategoryModel? selectedCategory;
  final ValueChanged<CategoryModel?> onChanged;

  const CategoryDropdown({
    super.key,
    required this.categories,
    required this.selectedCategory,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        const Text(
          'Category',
          style: TextStyle(
            fontSize: 14,
            color: Colors.grey,
          ),
        ),
        SizedBox(
          width: 280,
          height: 56,
          child: DropdownFlutter<CategoryModel>(
            items: categories,
            hintText: 'ALL',
            initialItem: selectedCategory,

            listItemBuilder: (context, item, index, isSelected) {
              return Text(item.name);
            },

            headerBuilder: (context, item, enabled) {
              return Text(
                item.name,
                style: const TextStyle(
                  fontSize: 15,
                ),
              );
            },

            onChanged: onChanged,

            decoration: CustomDropdownDecoration(
              closedFillColor: Colors.white,

              closedBorder: Border.all(
                color: Colors.grey.shade100,
              ),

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