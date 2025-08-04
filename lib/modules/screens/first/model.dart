class BottomMenuItem {
  final String title;
  final bool isSelected;

  BottomMenuItem({
    required this.title,
    this.isSelected = false,
  });

  BottomMenuItem copyWith({bool? isSelected}) {
    return BottomMenuItem(
      title: title,
      isSelected: isSelected ?? this.isSelected,
    );
  }
}
