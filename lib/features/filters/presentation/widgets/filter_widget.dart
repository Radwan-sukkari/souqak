import 'package:flutter/material.dart';
import '../../../../common/size.dart';

// خريطة الترجمة من القيمة الأصلية إلى العربية
const Map<String, String> schoolLabels = {
  "true":"نعم",
  "false":"لا",
  "kg1": "طفولة أولى",
  "kg2": "طفولة ثانية",
  "kg3": "طفولة ثالثة",
  "1st": "الصف الأول",
  "2nd": "الصف الثاني",
  "3rd": "الصف الثالث",
  "4th": "الصف الرابع",
  "5th": "الصف الخامس",
  "6th": "الصف السادس",
  "7th": "الصف السابع",
  "8th": "الصف الثامن",
  "9th": "الصف التاسع",
  "10th": "الصف العاشر",
  "11th": "الصف الحادي عشر",
  "12th": "الصف الثاني عشر",
};

class FilterWidget<T> extends StatefulWidget {
  final String label;
  final List<T> items;
  final Function(List<T> selectedItems) onChanged;

  const FilterWidget({
    super.key,
    required this.label,
    required this.items,
    required this.onChanged,
  });

  @override
  State<FilterWidget<T>> createState() => _FilterWidgetState<T>();
}

class _FilterWidgetState<T> extends State<FilterWidget<T>> {
  final List<T> _selectedItems = [];

  void _showMultiSelectDialog() {
    showDialog(
      context: context,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (context, setStateDialog) {
            return AlertDialog(
              title: Text(widget.label),
              content: SingleChildScrollView(
                child: Column(
                  children: widget.items.map((item) {
                    final isSelected = _selectedItems.contains(item);
                    final itemKey = item.toString();
                    final label = schoolLabels[itemKey] ?? itemKey;

                    return CheckboxListTile(
                      value: isSelected,
                      title: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(child: Text(label)),
                        ],
                      ),
                      onChanged: (_) {
                        setState(() {
                          if (isSelected) {
                            _selectedItems.remove(item);
                          } else {
                            _selectedItems.add(item);
                          }
                        });
                        setStateDialog(() {}); // Refresh dialog
                        widget.onChanged(_selectedItems);
                      },
                    );
                  }).toList(),
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('تم'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _showMultiSelectDialog,
      child: Container(
        height: height(36),
        width: width(161.3),
        padding: EdgeInsets.symmetric(horizontal: width(8)),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(4),
          border: Border.all(
            color: Theme.of(context).colorScheme.outline,
            width: 0.8,
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                _selectedItems.isEmpty
                    ? widget.label
                    : _selectedItems
                    .map((e) =>
                schoolLabels[e.toString()] ?? e.toString())
                    .join(', '),
                style: Theme.of(context).textTheme.bodySmall,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const Icon(Icons.arrow_drop_down),
          ],
        ),
      ),
    );
  }
}
