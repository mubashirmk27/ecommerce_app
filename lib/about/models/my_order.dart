import 'dart:convert';

class MyOrder {
  final int orderId;
  final DateTime orderDate;
  final List<Detail> details;

  MyOrder({
    required this.orderId,
    required this.orderDate,
    required this.details,
  });

  factory MyOrder.fromJson(Map<String, dynamic> json) => MyOrder(
        orderId: json["orderId"] ?? 0, // FIX
        orderDate: json["orderDate"] != null
            ? DateTime.parse(json["orderDate"])
            : DateTime.now(), // FIX
        details: json["details"] == null
            ? []
            : List<Detail>.from(json["details"].map((x) => Detail.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "orderId": orderId,
        "orderDate": orderDate.toIso8601String(),
        "details": List<dynamic>.from(details.map((x) => x.toJson())),
      };
}

// ---------------- DETAIL -----------------

class Detail {
  final int detailsId;
  final int quantity;
  final double price;
  final double total;
  final Product product;
  final Batch batch;
  final Unit unit;

  Detail({
    required this.detailsId,
    required this.quantity,
    required this.price,
    required this.total,
    required this.product,
    required this.batch,
    required this.unit,
  });

  factory Detail.fromJson(Map<String, dynamic> json) => Detail(
        detailsId: json["detailsId"] ?? 0,
        quantity: json["quantity"] ?? 0,
        price: double.tryParse(json["price"]?.toString() ?? "0") ?? 0.0, // FIX
        total: double.tryParse(json["total"]?.toString() ?? "0") ?? 0.0, // FIX
        product: Product.fromJson(json["product"] ?? {}),
        batch: Batch.fromJson(json["batch"] ?? {}),
        unit: Unit.fromJson(json["unit"] ?? {}),
      );

  Map<String, dynamic> toJson() => {
        "detailsId": detailsId,
        "quantity": quantity,
        "price": price,
        "total": total,
        "product": product.toJson(),
        "batch": batch.toJson(),
        "unit": unit.toJson(),
      };
}

// ---------------- BATCH -----------------

class Batch {
  final int id;
  final BatchName name;
  final SerialNo serialNo;
  final DateTime expDate;
  final String price;
  final DateTime manDate;
  final int baseUom;
  final String barCode;
  final Desc desc;

  Batch({
    required this.id,
    required this.name,
    required this.serialNo,
    required this.expDate,
    required this.price,
    required this.manDate,
    required this.baseUom,
    required this.barCode,
    required this.desc,
  });

  factory Batch.fromJson(Map<String, dynamic> json) => Batch(
        id: json["id"] ?? 0,
        name: batchNameValues.map[json["name"]] ?? BatchName.SG_202405100_SS,
        serialNo:
            serialNoValues.map[json["serialNo"]] ?? SerialNo.SG556677889,
        expDate: json["expDate"] != null
            ? DateTime.parse(json["expDate"])
            : DateTime.now(),
        price: json["price"]?.toString() ?? "0",
        manDate: json["manDate"] != null
            ? DateTime.parse(json["manDate"])
            : DateTime.now(),
        baseUom: json["baseUom"] ?? 0,
        barCode: json["barCode"] ?? "",
        desc: descValues.map[json["desc"]] ??
            Desc.REFINED_SUGAR_1_KG_PACKET_BEST_FOR_EVERYDAY_USE,
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": batchNameValues.reverse[name],
        "serialNo": serialNoValues.reverse[serialNo],
        "expDate": expDate.toIso8601String(),
        "price": price,
        "manDate": manDate.toIso8601String(),
        "baseUom": baseUom,
        "barCode": barCode,
        "desc": descValues.reverse[desc],
      };
}

// ---------------- PRODUCT -----------------

class Product {
  final int id;
  final Alias alias;
  final String icon;
  final String description;

  Product({
    required this.id,
    required this.alias,
    required this.icon,
    required this.description,
  });

  factory Product.fromJson(Map<String, dynamic> json) => Product(
        id: json["id"] ?? 0,
        alias: aliasValues.map[json["alias"]] ?? Alias.AAAAAA,
        icon: json["icon"] ?? "", // FIX
        description: json["description"] ?? "No Description", // FIX
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "alias": aliasValues.reverse[alias],
        "icon": icon,
        "description": description,
      };
}

// ---------------- UNIT -----------------

class Unit {
  final int id;
  final UnitName name;

  Unit({
    required this.id,
    required this.name,
  });

  factory Unit.fromJson(Map<String, dynamic> json) => Unit(
        id: json["id"] ?? 0,
        name: unitNameValues.map[json["name"]] ?? UnitName.PIECES,
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": unitNameValues.reverse[name],
      };
}

// ---------------- ENUMS -----------------
enum Desc { REFINED_SUGAR_1_KG_PACKET_BEST_FOR_EVERYDAY_USE }

enum BatchName { SG_202405100_SS }

enum SerialNo { SG556677889 }

enum Alias {
  AAAAAA,
  CANON_PRINTER_LBP2900,
  EXECUTIVE_DESK,
  HP_MFP_M126_NW,
  P001,
  PREMIUM_CHAIR,
  SHOES_101,
}

enum UnitName { PIECES }

final descValues = EnumValues({
  "REFINED_SUGAR_1_KG_PACKET_BEST_FOR_EVERYDAY_USE":
      Desc.REFINED_SUGAR_1_KG_PACKET_BEST_FOR_EVERYDAY_USE,
});

final batchNameValues = EnumValues({
  "SG-202405100-SS": BatchName.SG_202405100_SS,
});

final serialNoValues = EnumValues({
  "SG556677889": SerialNo.SG556677889,
});

final aliasValues = EnumValues({
  "AAAAAA": Alias.AAAAAA,
  "CANON_PRINTER_LBP2900": Alias.CANON_PRINTER_LBP2900,
  "EXECUTIVE_DESK": Alias.EXECUTIVE_DESK,
  "HP_MFP_M126_NW": Alias.HP_MFP_M126_NW,
  "P001": Alias.P001,
  "PREMIUM_CHAIR": Alias.PREMIUM_CHAIR,
  "SHOES_101": Alias.SHOES_101,
});

final unitNameValues = EnumValues({
  "PIECES": UnitName.PIECES,
});

class EnumValues<T> {
  final Map<String, T> map;
  late Map<T, String> reverseMap;

  EnumValues(this.map);

  Map<T, String> get reverse =>
      reverseMap = map.map((k, v) => MapEntry(v, k));
}
