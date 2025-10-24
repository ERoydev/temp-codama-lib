// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'variantU.dart';

// **************************************************************************
// BorshSerializableGenerator
// **************************************************************************

mixin _$VariantU {
  List<NestedStruct> get nestedStructs => throw UnimplementedError();
  bool? get flag => throw UnimplementedError();

  Uint8List toBorsh() {
    final writer = BinaryWriter();

    const BArray(BNestedStruct()).write(writer, nestedStructs);
    const BOption(BBool()).write(writer, flag);

    return writer.toArray();
  }
}

class _VariantU extends VariantU {
  _VariantU({
    required this.nestedStructs,
    required this.flag,
  }) : super._();

  final List<NestedStruct> nestedStructs;
  final bool? flag;
}

class BVariantU implements BType<VariantU> {
  const BVariantU();

  @override
  void write(BinaryWriter writer, VariantU value) {
    writer.writeStruct(value.toBorsh());
  }

  @override
  VariantU read(BinaryReader reader) {
    return VariantU(
      nestedStructs: const BArray(BNestedStruct()).read(reader),
      flag: const BOption(BBool()).read(reader),
    );
  }
}

VariantU _$VariantUFromBorsh(Uint8List data) {
  final reader = BinaryReader(data.buffer.asByteData());

  return const BVariantU().read(reader);
}
