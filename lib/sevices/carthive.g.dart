// GENERATED CODE - DO NOT MODIFY BY HAND

// part of 'carthive.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

import 'package:flutter_ecommerce_app/sevices/carthive.dart';
import 'package:hive/hive.dart';

class CartItemAdapter extends TypeAdapter<CartItem> {
  @override
  final int typeId = 0;

  @override
  CartItem read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return CartItem(
      productId: fields[0] as int,
      productName: fields[1] as String,
      price: fields[2] as double,
      imageUrl: fields[3] as String,
      quantity: fields[4] as int,
      addedAt: fields[5] as DateTime,
      syncedWithApi: fields[6] as bool,
     
    )..key = fields[8] as int?;
    

  }

  @override
  void write(BinaryWriter writer, CartItem obj) {
    writer
      ..writeByte(8)
      ..writeByte(0)
      ..write(obj.productId)
      ..writeByte(1)
      ..write(obj.productName)
      ..writeByte(2)
      ..write(obj.price)
      ..writeByte(3)
      ..write(obj.imageUrl)
      ..writeByte(4)
      ..write(obj.quantity)
      ..writeByte(5)
      ..write(obj.addedAt)
      ..writeByte(6)
      ..write(obj.syncedWithApi)
      ..writeByte(7)
      ..write(obj.key);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CartItemAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
