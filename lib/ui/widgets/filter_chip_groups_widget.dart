import 'package:flutter/material.dart';

class FilterChipGroupsWidget extends StatefulWidget {
  final Map<String, List<String>> chipGroups;
  final Map<String, int> chipIndexSelectedInGroup;
  final void Function(String group, int indexItem, bool selected)? onSelected;

  const FilterChipGroupsWidget({
    super.key,
    required this.chipGroups,
    this.onSelected,
    this.chipIndexSelectedInGroup = const {},
  });

  @override
  State<FilterChipGroupsWidget> createState() => _FilterChipGroupsWidgetState();
}

class _FilterChipGroupsWidgetState extends State<FilterChipGroupsWidget> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    int groupCount = widget.chipGroups.keys.length;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: List<Widget>.generate(groupCount, (index) {
        String key = widget.chipGroups.keys.toList()[index];
        return _buildChipsGroup(key, context);
      }),
    );
  }

  Widget _buildChipsGroup(String key, BuildContext context) {
    int itemCount = widget.chipGroups[key]!.length;
    if (!widget.chipIndexSelectedInGroup.containsKey(key)) {
      widget.chipIndexSelectedInGroup[key] = -1;
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          key,
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        SizedBox(height: 4),
        Wrap(
          children: List<Widget>.generate(itemCount, (index) {
            return _buildChip(key, index, context);
          }),
        ),
      ],
    );
  }

  Widget _buildChip(String key, int index, BuildContext context) {
    Color? labelColor =
        (widget.chipIndexSelectedInGroup[key] == index
            ? Theme.of(context).colorScheme.onSecondary
            : null);
    int itemCount = widget.chipGroups[key]!.length;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 4, vertical: 2),
      child: FilterChip(
        label: Text(
          widget.chipGroups[key]![index],
          style: TextStyle(color: labelColor),
        ),
        selectedColor: Theme.of(context).colorScheme.secondary,
        selected: widget.chipIndexSelectedInGroup[key] == index,
        onSelected: (selected) {
          setState(() {
            if (selected) {
              widget.chipIndexSelectedInGroup[key] = index;
            } else {
              widget.chipIndexSelectedInGroup[key] = -1;
            }
          });
          if (widget.onSelected != null) {
            widget.onSelected!(key, index, selected);
          }
        },
      ),
    );
  }
}
