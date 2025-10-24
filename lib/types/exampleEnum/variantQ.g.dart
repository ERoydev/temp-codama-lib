// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'variantQ.dart';

// **************************************************************************
// BorshSerializableGenerator
// **************************************************************************

mixin _$VariantQ {
  List<SimpleStruct?>? get field0 => throw UnimplementedError();

  Uint8List toBorsh() {
    final writer = BinaryWriter();

    const BOption(BArray(BOption(BSimpleStruct()))).write(writer, field0);

    return writer.toArray();
  }
}

class _VariantQ extends VariantQ {
  _VariantQ({
    required this.field0,
  }) : super._();

  final List<SimpleStruct?>? field0;
}

class BVariantQ implements BType<VariantQ> {
  const BVariantQ();

  @override
  void write(BinaryWriter writer, VariantQ value) {
    writer.writeStruct(value.toBorsh());
  }

  @override
  VariantQ read(BinaryReader reader) {
    return VariantQ(
      field0: const BOption(BArray(BOption(BSimpleStruct()))).read(reader),
    );
  }
}

VariantQ _$VariantQFromBorsh(Uint8List data) {
  final reader = BinaryReader(data.buffer.asByteData());

  return const BVariantQ().read(reader);
}
