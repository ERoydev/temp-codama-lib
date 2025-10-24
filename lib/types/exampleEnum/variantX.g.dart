// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'variantX.dart';

// **************************************************************************
// BorshSerializableGenerator
// **************************************************************************

mixin _$VariantX {
  NestedStruct get nestedStruct => throw UnimplementedError();
  List<NestedStruct> get nestedVec => throw UnimplementedError();

  Uint8List toBorsh() {
    final writer = BinaryWriter();

    const BNestedStruct().write(writer, nestedStruct);
    const BArray(BNestedStruct()).write(writer, nestedVec);

    return writer.toArray();
  }
}

class _VariantX extends VariantX {
  _VariantX({
    required this.nestedStruct,
    required this.nestedVec,
  }) : super._();

  final NestedStruct nestedStruct;
  final List<NestedStruct> nestedVec;
}

class BVariantX implements BType<VariantX> {
  const BVariantX();

  @override
  void write(BinaryWriter writer, VariantX value) {
    writer.writeStruct(value.toBorsh());
  }

  @override
  VariantX read(BinaryReader reader) {
    return VariantX(
      nestedStruct: const BNestedStruct().read(reader),
      nestedVec: const BArray(BNestedStruct()).read(reader),
    );
  }
}

VariantX _$VariantXFromBorsh(Uint8List data) {
  final reader = BinaryReader(data.buffer.asByteData());

  return const BVariantX().read(reader);
}
