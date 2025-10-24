// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'variantM.dart';

// **************************************************************************
// BorshSerializableGenerator
// **************************************************************************

mixin _$VariantM {
  List<List<BigInt>> get field0 => throw UnimplementedError();

  Uint8List toBorsh() {
    final writer = BinaryWriter();

    const BArray(BArray(BU64())).write(writer, field0);

    return writer.toArray();
  }
}

class _VariantM extends VariantM {
  _VariantM({
    required this.field0,
  }) : super._();

  final List<List<BigInt>> field0;
}

class BVariantM implements BType<VariantM> {
  const BVariantM();

  @override
  void write(BinaryWriter writer, VariantM value) {
    writer.writeStruct(value.toBorsh());
  }

  @override
  VariantM read(BinaryReader reader) {
    return VariantM(
      field0: const BArray(BArray(BU64())).read(reader),
    );
  }
}

VariantM _$VariantMFromBorsh(Uint8List data) {
  final reader = BinaryReader(data.buffer.asByteData());

  return const BVariantM().read(reader);
}
