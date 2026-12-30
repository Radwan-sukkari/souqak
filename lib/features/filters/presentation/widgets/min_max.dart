import 'package:flutter/material.dart';
import 'package:ur_comfort_app/common/size.dart';
import 'package:intl/intl.dart';

class AreaRangeSelector extends StatefulWidget {
  final ValueChanged<RangeValues>? onChanged;
  final double maxValue;
  final int divisions;

  const AreaRangeSelector({
    super.key,
    this.onChanged,
    required this.maxValue,
    required this.divisions,
  });

  @override
  State<AreaRangeSelector> createState() => _AreaRangeSelectorState();
}

class _AreaRangeSelectorState extends State<AreaRangeSelector> {
  double minValue = 0;
  double maxValue = 0;

  RangeValues selectedRange = const RangeValues(100, 300);

  final TextEditingController _fromController = TextEditingController();
  final TextEditingController _toController = TextEditingController();

  final numberFormat = NumberFormat('#,###');

  @override
  void initState() {
    super.initState();
    maxValue = widget.maxValue;
    _updateTextFields();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      widget.onChanged?.call(selectedRange);
    });
  }



  void _updateTextFields() {
    _fromController.text = numberFormat.format(selectedRange.start.toInt());
    _toController.text = numberFormat.format(selectedRange.end.toInt());
  }

  @override
  void dispose() {
    _fromController.dispose();
    _toController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("السعر", style: Theme.of(context).textTheme.titleMedium),
        SizedBox(height: height(8)),
        Row(
          children: [
            Expanded(child: _buildInputField("من", _fromController)),
            SizedBox(width: width(10)),
            Expanded(child: _buildInputField("إلى", _toController)),
          ],
        ),
        RangeSlider(
          values: selectedRange,
          min: minValue,
          max: maxValue,
          divisions: widget.divisions,
          labels: RangeLabels(
            selectedRange.start.toStringAsFixed(0),
            selectedRange.end.toStringAsFixed(0),
          ),
          onChanged: (RangeValues values) {
            setState(() {
              selectedRange = values;
              _updateTextFields();
            });
            widget.onChanged?.call(values); // 🟢 نرسل القيم إلى الصفحة الأم
          },
          activeColor: Theme.of(context).colorScheme.secondary,
          inactiveColor: Theme.of(
            context,
          ).colorScheme.secondary.withValues(alpha: 0.3),
        ),
      ],
    );
  }

  Widget _buildInputField(String label, TextEditingController controller) {
    return SizedBox(
      height: height(45),
      child: TextFormField(
        readOnly: true,
        controller: controller,
        decoration: InputDecoration(
          labelText: label,
          suffixText: "\$",
          contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 5),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(6)),
        ),
      ),
    );
  }
}
