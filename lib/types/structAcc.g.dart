// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'structAcc.dart';

// **************************************************************************
// BorshSerializableGenerator
// **************************************************************************

mixin _$StructAcc {
  NestedStruct get simpleStruct => throw UnimplementedError();
  List<NestedStruct> get nestedVecStruct => throw UnimplementedError();
  NestedStruct? get optionalNested => throw UnimplementedError();

  Uint8List toBorsh() {
    final writer = BinaryWriter();

    const BNestedStruct().write(writer, simpleStruct);
    const BArray(BNestedStruct()).write(writer, nestedVecStruct);
    const BOption(BNestedStruct()).write(writer, optionalNested);

    return writer.toArray();
  }
}

class _StructAcc extends StructAcc {
  _StructAcc({
    required this.simpleStruct,
    required this.nestedVecStruct,
    required this.optionalNested,
  }) : super._();

  final NestedStruct simpleStruct;
  final List<NestedStruct> nestedVecStruct;
  final NestedStruct? optionalNested;
}

class BStructAcc implements BType<StructAcc> {
  const BStructAcc();

  @override
  void write(BinaryWriter writer, StructAcc value) {
    writer.writeStruct(value.toBorsh());
  }

  @override
  StructAcc read(BinaryReader reader) {
    return StructAcc(
      simpleStruct: const BNestedStruct().read(reader),
      nestedVecStruct: const BArray(BNestedStruct()).read(reader),
      optionalNested: const BOption(BNestedStruct()).read(reader),
    );
  }
}

StructAcc _$StructAccFromBorsh(Uint8List data) {
  final reader = BinaryReader(data.buffer.asByteData());

  return const BStructAcc().read(reader);
}
