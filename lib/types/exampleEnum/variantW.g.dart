// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'variantW.dart';

// **************************************************************************
// BorshSerializableGenerator
// **************************************************************************

mixin _$VariantW {
  List<BigInt?>? get field0 => throw UnimplementedError();

  Uint8List toBorsh() {
    final writer = BinaryWriter();

    const BOption(BArray(BOption(BU64()))).write(writer, field0);

    return writer.toArray();
  }
}

class _VariantW extends VariantW {
  _VariantW({
    required this.field0,
  }) : super._();

  final List<BigInt?>? field0;
}

class BVariantW implements BType<VariantW> {
  const BVariantW();

  @override
  void write(BinaryWriter writer, VariantW value) {
    writer.writeStruct(value.toBorsh());
  }

  @override
  VariantW read(BinaryReader reader) {
    return VariantW(
      field0: const BOption(BArray(BOption(BU64()))).read(reader),
    );
  }
}

VariantW _$VariantWFromBorsh(Uint8List data) {
  final reader = BinaryReader(data.buffer.asByteData());

  return const BVariantW().read(reader);
}
