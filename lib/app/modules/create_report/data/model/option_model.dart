class OptionModel {
  final String title;
  final List<int> values;
  final int index;
  bool? isExpanded = false;

  OptionModel({
    required this.title,
    required this.values,
    required this.index,
    this.isExpanded,
  });
}
