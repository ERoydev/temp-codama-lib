// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'variantH.dart';

// **************************************************************************
// BorshSerializableGenerator
// **************************************************************************

mixin _$VariantH {
  Uint8List get field0 => throw UnimplementedError();

  Uint8List toBorsh() {
    final writer = BinaryWriter();

    const BBytes().write(writer, field0);

    return writer.toArray();
  }
}

class _VariantH extends VariantH {
  _VariantH({
    required this.field0,
  }) : super._();

  final Uint8List field0;
}

class BVariantH implements BType<VariantH> {
  const BVariantH();

  @override
  void write(BinaryWriter writer, VariantH value) {
    writer.writeStruct(value.toBorsh());
  }

  @override
  VariantH read(BinaryReader reader) {
    return VariantH(
      field0: const BBytes().read(reader),
    );
  }
}

VariantH _$VariantHFromBorsh(Uint8List data) {
  final reader = BinaryReader(data.buffer.asByteData());

  return const BVariantH().read(reader);
}
