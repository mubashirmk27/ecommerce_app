class ComboDetail {
  final int id;
  final List<ComboItem> details;
  final String name;
  final String place;
  final String expDate;
  final bool isActive;

  ComboDetail({
    required this.id,
    required this.details,
    required this.name,
    required this.place,
    required this.expDate,
    required this.isActive,
  });

  factory ComboDetail.fromJson(Map<String, dynamic> json) {
    return ComboDetail(
      id: json['id'],
      details: (json['details'] as List)
          .map((item) => ComboItem.fromJson(item))
          .toList(),
      name: json['name'],
      place: json['place'],
      expDate: json['exp_date'],
      isActive: json['is_active'],
    );
  }
}

class ComboItem {
  final int id;
  final int quantity;
  final int combo;
  final int product;
  final int batch;
  final int unit;

  ComboItem({
    required this.id,
    required this.quantity,
    required this.combo,
    required this.product,
    required this.batch,
    required this.unit,
  });

  factory ComboItem.fromJson(Map<String, dynamic> json) {
    return ComboItem(
      id: json['id'],
      quantity: json['quantity'],
      combo: json['combo'],
      product: json['product'],
      batch: json['batch'],
      unit: json['unit'],
    );
  }
}