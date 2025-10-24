// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'variantD.dart';

// **************************************************************************
// BorshSerializableGenerator
// **************************************************************************

mixin _$VariantD {
  int get field0 => throw UnimplementedError();
  int get field1 => throw UnimplementedError();
  String get field2 => throw UnimplementedError();

  Uint8List toBorsh() {
    final writer = BinaryWriter();

    const BU8().write(writer, field0);
    const BI16().write(writer, field1);
    const BString().write(writer, field2);

    return writer.toArray();
  }
}

class _VariantD extends VariantD {
  _VariantD({
    required this.field0,
    required this.field1,
    required this.field2,
  }) : super._();

  final int field0;
  final int field1;
  final String field2;
}

class BVariantD implements BType<VariantD> {
  const BVariantD();

  @override
  void write(BinaryWriter writer, VariantD value) {
    writer.writeStruct(value.toBorsh());
  }

  @override
  VariantD read(BinaryReader reader) {
    return VariantD(
      field0: const BU8().read(reader),
      field1: const BI16().read(reader),
      field2: const BString().read(reader),
    );
  }
}

VariantD _$VariantDFromBorsh(Uint8List data) {
  final reader = BinaryReader(data.buffer.asByteData());

  return const BVariantD().read(reader);
}
