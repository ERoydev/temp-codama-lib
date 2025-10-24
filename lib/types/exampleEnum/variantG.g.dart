// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'variantG.dart';

// **************************************************************************
// BorshSerializableGenerator
// **************************************************************************

mixin _$VariantG {
  String? get field0 => throw UnimplementedError();

  Uint8List toBorsh() {
    final writer = BinaryWriter();

    const BOption(BString()).write(writer, field0);

    return writer.toArray();
  }
}

class _VariantG extends VariantG {
  _VariantG({
    required this.field0,
  }) : super._();

  final String? field0;
}

class BVariantG implements BType<VariantG> {
  const BVariantG();

  @override
  void write(BinaryWriter writer, VariantG value) {
    writer.writeStruct(value.toBorsh());
  }

  @override
  VariantG read(BinaryReader reader) {
    return VariantG(
      field0: const BOption(BString()).read(reader),
    );
  }
}

VariantG _$VariantGFromBorsh(Uint8List data) {
  final reader = BinaryReader(data.buffer.asByteData());

  return const BVariantG().read(reader);
}
