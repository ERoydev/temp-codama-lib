// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'variantT.dart';

// **************************************************************************
// BorshSerializableGenerator
// **************************************************************************

mixin _$VariantT {
  Uint8List get field0 => throw UnimplementedError();

  Uint8List toBorsh() {
    final writer = BinaryWriter();

    const BFixedBytes(4).write(writer, field0);

    return writer.toArray();
  }
}

class _VariantT extends VariantT {
  _VariantT({
    required this.field0,
  }) : super._();

  final Uint8List field0;
}

class BVariantT implements BType<VariantT> {
  const BVariantT();

  @override
  void write(BinaryWriter writer, VariantT value) {
    writer.writeStruct(value.toBorsh());
  }

  @override
  VariantT read(BinaryReader reader) {
    return VariantT(
      field0: const BFixedBytes(4).read(reader),
    );
  }
}

VariantT _$VariantTFromBorsh(Uint8List data) {
  final reader = BinaryReader(data.buffer.asByteData());

  return const BVariantT().read(reader);
}
