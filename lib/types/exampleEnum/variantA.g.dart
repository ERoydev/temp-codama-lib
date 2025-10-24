// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'variantA.dart';

// **************************************************************************
// BorshSerializableGenerator
// **************************************************************************

mixin _$VariantA {
  int get field0 => throw UnimplementedError();
  bool get field1 => throw UnimplementedError();

  Uint8List toBorsh() {
    final writer = BinaryWriter();

    const BU32().write(writer, field0);
    const BBool().write(writer, field1);

    return writer.toArray();
  }
}

class _VariantA extends VariantA {
  _VariantA({
    required this.field0,
    required this.field1,
  }) : super._();

  final int field0;
  final bool field1;
}

class BVariantA implements BType<VariantA> {
  const BVariantA();

  @override
  void write(BinaryWriter writer, VariantA value) {
    writer.writeStruct(value.toBorsh());
  }

  @override
  VariantA read(BinaryReader reader) {
    return VariantA(
      field0: const BU32().read(reader),
      field1: const BBool().read(reader),
    );
  }
}

VariantA _$VariantAFromBorsh(Uint8List data) {
  final reader = BinaryReader(data.buffer.asByteData());

  return const BVariantA().read(reader);
}
