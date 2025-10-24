// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'variantF.dart';

// **************************************************************************
// BorshSerializableGenerator
// **************************************************************************

mixin _$VariantF {
  List<int> get field0 => throw UnimplementedError();

  Uint8List toBorsh() {
    final writer = BinaryWriter();

    const BArray(BU32()).write(writer, field0);

    return writer.toArray();
  }
}

class _VariantF extends VariantF {
  _VariantF({
    required this.field0,
  }) : super._();

  final List<int> field0;
}

class BVariantF implements BType<VariantF> {
  const BVariantF();

  @override
  void write(BinaryWriter writer, VariantF value) {
    writer.writeStruct(value.toBorsh());
  }

  @override
  VariantF read(BinaryReader reader) {
    return VariantF(
      field0: const BArray(BU32()).read(reader),
    );
  }
}

VariantF _$VariantFFromBorsh(Uint8List data) {
  final reader = BinaryReader(data.buffer.asByteData());

  return const BVariantF().read(reader);
}
