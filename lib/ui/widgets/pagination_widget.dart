import 'dart:math';

import 'package:flutter/material.dart';
import 'package:problem_solving_dashboard/ui/widgets/input_widgets/custom_button_widget.dart';

class PaginationWidget extends StatefulWidget {
  int currentPage;
  final int totalPages;
  final Function(int) onPageChanged;

  PaginationWidget({
    super.key,
    this.currentPage = 1,
    required this.totalPages,
    required this.onPageChanged,
  });

  @override
  State<PaginationWidget> createState() => _PaginationWidgetState();
}

class _PaginationWidgetState extends State<PaginationWidget> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Wrap(
        alignment: WrapAlignment.center,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          _buildPreviousButton(
            onTap: () {
              if (widget.currentPage > 1) {
                setState(() {
                  widget.currentPage--;
                  widget.onPageChanged(widget.currentPage);
                });
              }
            },
          ),
          ..._buildPageNumbers(),
          _buildNextButton(
            onTap: () {
              if (widget.currentPage < widget.totalPages) {
                setState(() {
                  widget.currentPage++;
                  widget.onPageChanged(widget.currentPage);
                });
              }
            },
          ),
        ],
      ),
    );
  }

  List<Widget> _buildPageNumbers() {
    List<Widget> pages = [];
    const int maxVisible = 3;

    if (widget.currentPage - 1 > maxVisible) pages.add(_buildPageItem(1));
    if (widget.currentPage - 1 > maxVisible + 1) pages.add(const Text("..."));

    for (
      int i = max(1, widget.currentPage - maxVisible);
      i <= min(widget.totalPages, widget.currentPage + maxVisible);
      i++
    ) {
      pages.add(_buildPageItem(i));
    }

    if (widget.totalPages - widget.currentPage > maxVisible + 1) {
      pages.add(const Text("..."));
    }
    if (widget.totalPages - widget.currentPage > maxVisible) {
      pages.add(_buildPageItem(widget.totalPages));
    }

    return pages;
  }

  Widget _buildPageItem(int page) {
    return InkWell(
      onTap: () {
        setState(() {
          widget.currentPage = page;
        });
        widget.onPageChanged(page);
      },
      child: IntrinsicWidth(
        child: Container(
          height: 40,
          padding: const EdgeInsets.symmetric(horizontal: 16,vertical: 8),
          decoration: BoxDecoration(
            color: widget.currentPage == page ? Colors.blue : null,
            borderRadius: BorderRadius.circular(4),
            border: Border.all(color: Colors.grey.shade200),
          ),
          child: Center(
            child: Text(
              '$page',
              style: TextStyle(
                color: widget.currentPage == page ? Colors.white : Colors.black,
                fontWeight: FontWeight.bold
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPreviousButton({void Function()? onTap}) {
    return IntrinsicWidth(
      child: SizedBox(
        height: 40,
        child: CustomButtonWidget(
          onTap: onTap,
          text: "Previous",
          prefixIcon: Icons.arrow_circle_left_outlined,
        ),
      ),
    );
  }

  Widget _buildNextButton({void Function()? onTap}) {
    return IntrinsicWidth(
      child: SizedBox(
        height: 40,
        child: CustomButtonWidget(
          onTap: onTap,
          text: "Next",
          suffixIcon: Icons.arrow_circle_right_outlined,
        ),
      ),
    );
  }
}
