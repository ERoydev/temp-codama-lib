// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'variantB.dart';

// **************************************************************************
// BorshSerializableGenerator
// **************************************************************************

mixin _$VariantB {
  BigInt get x => throw UnimplementedError();
  String get y => throw UnimplementedError();

  Uint8List toBorsh() {
    final writer = BinaryWriter();

    const BI64().write(writer, x);
    const BString().write(writer, y);

    return writer.toArray();
  }
}

class _VariantB extends VariantB {
  _VariantB({
    required this.x,
    required this.y,
  }) : super._();

  final BigInt x;
  final String y;
}

class BVariantB implements BType<VariantB> {
  const BVariantB();

  @override
  void write(BinaryWriter writer, VariantB value) {
    writer.writeStruct(value.toBorsh());
  }

  @override
  VariantB read(BinaryReader reader) {
    return VariantB(
      x: const BI64().read(reader),
      y: const BString().read(reader),
    );
  }
}

VariantB _$VariantBFromBorsh(Uint8List data) {
  final reader = BinaryReader(data.buffer.asByteData());

  return const BVariantB().read(reader);
}
