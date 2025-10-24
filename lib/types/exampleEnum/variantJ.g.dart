// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'variantJ.dart';

// **************************************************************************
// BorshSerializableGenerator
// **************************************************************************

mixin _$VariantJ {
  List<SimpleStruct>? get field0 => throw UnimplementedError();

  Uint8List toBorsh() {
    final writer = BinaryWriter();

    const BOption(BArray(BSimpleStruct())).write(writer, field0);

    return writer.toArray();
  }
}

class _VariantJ extends VariantJ {
  _VariantJ({
    required this.field0,
  }) : super._();

  final List<SimpleStruct>? field0;
}

class BVariantJ implements BType<VariantJ> {
  const BVariantJ();

  @override
  void write(BinaryWriter writer, VariantJ value) {
    writer.writeStruct(value.toBorsh());
  }

  @override
  VariantJ read(BinaryReader reader) {
    return VariantJ(
      field0: const BOption(BArray(BSimpleStruct())).read(reader),
    );
  }
}

VariantJ _$VariantJFromBorsh(Uint8List data) {
  final reader = BinaryReader(data.buffer.asByteData());

  return const BVariantJ().read(reader);
}
