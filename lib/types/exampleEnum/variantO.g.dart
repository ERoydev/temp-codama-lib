// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'variantO.dart';

// **************************************************************************
// BorshSerializableGenerator
// **************************************************************************

mixin _$VariantO {
  List<NestedStruct> get items => throw UnimplementedError();
  bool? get flag => throw UnimplementedError();

  Uint8List toBorsh() {
    final writer = BinaryWriter();

    const BArray(BNestedStruct()).write(writer, items);
    const BOption(BBool()).write(writer, flag);

    return writer.toArray();
  }
}

class _VariantO extends VariantO {
  _VariantO({
    required this.items,
    required this.flag,
  }) : super._();

  final List<NestedStruct> items;
  final bool? flag;
}

class BVariantO implements BType<VariantO> {
  const BVariantO();

  @override
  void write(BinaryWriter writer, VariantO value) {
    writer.writeStruct(value.toBorsh());
  }

  @override
  VariantO read(BinaryReader reader) {
    return VariantO(
      items: const BArray(BNestedStruct()).read(reader),
      flag: const BOption(BBool()).read(reader),
    );
  }
}

VariantO _$VariantOFromBorsh(Uint8List data) {
  final reader = BinaryReader(data.buffer.asByteData());

  return const BVariantO().read(reader);
}
