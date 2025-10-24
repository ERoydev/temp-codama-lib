// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'variantY.dart';

// **************************************************************************
// BorshSerializableGenerator
// **************************************************************************

mixin _$VariantY {
  List<SimpleStruct>? get field0 => throw UnimplementedError();

  Uint8List toBorsh() {
    final writer = BinaryWriter();

    const BOption(BFixedArray(2, BSimpleStruct())).write(writer, field0);

    return writer.toArray();
  }
}

class _VariantY extends VariantY {
  _VariantY({
    required this.field0,
  }) : super._();

  final List<SimpleStruct>? field0;
}

class BVariantY implements BType<VariantY> {
  const BVariantY();

  @override
  void write(BinaryWriter writer, VariantY value) {
    writer.writeStruct(value.toBorsh());
  }

  @override
  VariantY read(BinaryReader reader) {
    return VariantY(
      field0: const BOption(BFixedArray(2, BSimpleStruct())).read(reader),
    );
  }
}

VariantY _$VariantYFromBorsh(Uint8List data) {
  final reader = BinaryReader(data.buffer.asByteData());

  return const BVariantY().read(reader);
}
