import 'package:flutter/material.dart';

class CustomMultiSelectDropdown extends StatefulWidget {
  final List<DropdownItem> items;

  const CustomMultiSelectDropdown({super.key, required this.items});

  @override
  _CustomMultiSelectDropdownState createState() =>
      _CustomMultiSelectDropdownState();
}

class _CustomMultiSelectDropdownState extends State<CustomMultiSelectDropdown> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        DropdownButton<DropdownItem>(
          hint: Text('Select Options'),
          items:
              widget.items.map((item) {
                return DropdownMenuItem<DropdownItem>(
                  value: item,
                  // Value is needed for DropdownMenuItem, but not directly used for selection
                  child: Row(
                    children: [
                      Checkbox(
                        value: item.isSelected,
                        onChanged: (bool? newValue) {
                          setState(() {
                            item.isSelected = newValue!;
                          });
                        },
                      ),
                      Text(item.name),
                    ],
                  ),
                );
              }).toList(),
          onChanged: (DropdownItem? selectedItem) {
            // Handle item selection if needed, but the checkbox handles the state
          },
        ),
        // Display selected items here (e.g., using a Wrap of Chips)
        Wrap(
          children:
              widget.items
                  .where((item) => item.isSelected)
                  .map((item) => Chip(label: Text(item.name)))
                  .toList(),
        ),
      ],
    );
  }
}

class DropdownItem {
  String name;
  bool isSelected;

  DropdownItem({required this.name, required this.isSelected});
}
