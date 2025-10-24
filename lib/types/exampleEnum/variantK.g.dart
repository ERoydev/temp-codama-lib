// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'variantK.dart';

// **************************************************************************
// BorshSerializableGenerator
// **************************************************************************

mixin _$VariantK {
  List<SimpleStruct> get field0 => throw UnimplementedError();

  Uint8List toBorsh() {
    final writer = BinaryWriter();

    const BFixedArray(2, BSimpleStruct()).write(writer, field0);

    return writer.toArray();
  }
}

class _VariantK extends VariantK {
  _VariantK({
    required this.field0,
  }) : super._();

  final List<SimpleStruct> field0;
}

class BVariantK implements BType<VariantK> {
  const BVariantK();

  @override
  void write(BinaryWriter writer, VariantK value) {
    writer.writeStruct(value.toBorsh());
  }

  @override
  VariantK read(BinaryReader reader) {
    return VariantK(
      field0: const BFixedArray(2, BSimpleStruct()).read(reader),
    );
  }
}

VariantK _$VariantKFromBorsh(Uint8List data) {
  final reader = BinaryReader(data.buffer.asByteData());

  return const BVariantK().read(reader);
}
