class MenuItem {
  String icon;
  String name;

  MenuItem({required this.icon, required this.name});

  factory MenuItem.fromJson(Map<String, dynamic> srcJson) {
    return MenuItem(
      icon: srcJson['icon'] as String,
      name: srcJson['name'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'icon': icon,
      'name': name,
    };
  }
}