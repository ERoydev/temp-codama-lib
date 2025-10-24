// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'variantZ.dart';

// **************************************************************************
// BorshSerializableGenerator
// **************************************************************************

mixin _$VariantZ {
  List<Uint8List>? get field0 => throw UnimplementedError();

  Uint8List toBorsh() {
    final writer = BinaryWriter();

    const BOption(BArray(BFixedBytes(2))).write(writer, field0);

    return writer.toArray();
  }
}

class _VariantZ extends VariantZ {
  _VariantZ({
    required this.field0,
  }) : super._();

  final List<Uint8List>? field0;
}

class BVariantZ implements BType<VariantZ> {
  const BVariantZ();

  @override
  void write(BinaryWriter writer, VariantZ value) {
    writer.writeStruct(value.toBorsh());
  }

  @override
  VariantZ read(BinaryReader reader) {
    return VariantZ(
      field0: const BOption(BArray(BFixedBytes(2))).read(reader),
    );
  }
}

VariantZ _$VariantZFromBorsh(Uint8List data) {
  final reader = BinaryReader(data.buffer.asByteData());

  return const BVariantZ().read(reader);
}
