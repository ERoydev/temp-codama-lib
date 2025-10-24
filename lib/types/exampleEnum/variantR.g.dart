// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'variantR.dart';

// **************************************************************************
// BorshSerializableGenerator
// **************************************************************************

mixin _$VariantR {
  int get field0 => throw UnimplementedError();
  NestedStruct? get field1 => throw UnimplementedError();
  List<BigInt> get field2 => throw UnimplementedError();
  bool get field3 => throw UnimplementedError();

  Uint8List toBorsh() {
    final writer = BinaryWriter();

    const BU8().write(writer, field0);
    const BOption(BNestedStruct()).write(writer, field1);
    const BFixedArray(2, BU64()).write(writer, field2);
    const BBool().write(writer, field3);

    return writer.toArray();
  }
}

class _VariantR extends VariantR {
  _VariantR({
    required this.field0,
    required this.field1,
    required this.field2,
    required this.field3,
  }) : super._();

  final int field0;
  final NestedStruct? field1;
  final List<BigInt> field2;
  final bool field3;
}

class BVariantR implements BType<VariantR> {
  const BVariantR();

  @override
  void write(BinaryWriter writer, VariantR value) {
    writer.writeStruct(value.toBorsh());
  }

  @override
  VariantR read(BinaryReader reader) {
    return VariantR(
      field0: const BU8().read(reader),
      field1: const BOption(BNestedStruct()).read(reader),
      field2: const BFixedArray(2, BU64()).read(reader),
      field3: const BBool().read(reader),
    );
  }
}

VariantR _$VariantRFromBorsh(Uint8List data) {
  final reader = BinaryReader(data.buffer.asByteData());

  return const BVariantR().read(reader);
}
