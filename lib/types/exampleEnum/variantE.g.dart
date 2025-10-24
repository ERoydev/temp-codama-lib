// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'variantE.dart';

// **************************************************************************
// BorshSerializableGenerator
// **************************************************************************

mixin _$VariantE {
  SimpleStruct get nested => throw UnimplementedError();
  bool get flag => throw UnimplementedError();

  Uint8List toBorsh() {
    final writer = BinaryWriter();

    const BSimpleStruct().write(writer, nested);
    const BBool().write(writer, flag);

    return writer.toArray();
  }
}

class _VariantE extends VariantE {
  _VariantE({
    required this.nested,
    required this.flag,
  }) : super._();

  final SimpleStruct nested;
  final bool flag;
}

class BVariantE implements BType<VariantE> {
  const BVariantE();

  @override
  void write(BinaryWriter writer, VariantE value) {
    writer.writeStruct(value.toBorsh());
  }

  @override
  VariantE read(BinaryReader reader) {
    return VariantE(
      nested: const BSimpleStruct().read(reader),
      flag: const BBool().read(reader),
    );
  }
}

VariantE _$VariantEFromBorsh(Uint8List data) {
  final reader = BinaryReader(data.buffer.asByteData());

  return const BVariantE().read(reader);
}
