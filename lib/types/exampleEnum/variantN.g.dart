// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'variantN.dart';

// **************************************************************************
// BorshSerializableGenerator
// **************************************************************************

mixin _$VariantN {
  List<int>? get field0 => throw UnimplementedError();

  Uint8List toBorsh() {
    final writer = BinaryWriter();

    const BOption(BFixedArray(3, BU32())).write(writer, field0);

    return writer.toArray();
  }
}

class _VariantN extends VariantN {
  _VariantN({
    required this.field0,
  }) : super._();

  final List<int>? field0;
}

class BVariantN implements BType<VariantN> {
  const BVariantN();

  @override
  void write(BinaryWriter writer, VariantN value) {
    writer.writeStruct(value.toBorsh());
  }

  @override
  VariantN read(BinaryReader reader) {
    return VariantN(
      field0: const BOption(BFixedArray(3, BU32())).read(reader),
    );
  }
}

VariantN _$VariantNFromBorsh(Uint8List data) {
  final reader = BinaryReader(data.buffer.asByteData());

  return const BVariantN().read(reader);
}
