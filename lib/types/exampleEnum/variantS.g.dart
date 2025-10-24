// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'variantS.dart';

// **************************************************************************
// BorshSerializableGenerator
// **************************************************************************

mixin _$VariantS {
  List<BigInt>? get field0 => throw UnimplementedError();

  Uint8List toBorsh() {
    final writer = BinaryWriter();

    const BOption(BArray(BU64())).write(writer, field0);

    return writer.toArray();
  }
}

class _VariantS extends VariantS {
  _VariantS({
    required this.field0,
  }) : super._();

  final List<BigInt>? field0;
}

class BVariantS implements BType<VariantS> {
  const BVariantS();

  @override
  void write(BinaryWriter writer, VariantS value) {
    writer.writeStruct(value.toBorsh());
  }

  @override
  VariantS read(BinaryReader reader) {
    return VariantS(
      field0: const BOption(BArray(BU64())).read(reader),
    );
  }
}

VariantS _$VariantSFromBorsh(Uint8List data) {
  final reader = BinaryReader(data.buffer.asByteData());

  return const BVariantS().read(reader);
}
