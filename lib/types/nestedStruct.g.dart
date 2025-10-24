// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'nestedStruct.dart';

// **************************************************************************
// BorshSerializableGenerator
// **************************************************************************

mixin _$NestedStruct {
  int get a => throw UnimplementedError();
  bool get b => throw UnimplementedError();

  Uint8List toBorsh() {
    final writer = BinaryWriter();

    const BU32().write(writer, a);
    const BBool().write(writer, b);

    return writer.toArray();
  }
}

class _NestedStruct extends NestedStruct {
  _NestedStruct({
    required this.a,
    required this.b,
  }) : super._();

  final int a;
  final bool b;
}

class BNestedStruct implements BType<NestedStruct> {
  const BNestedStruct();

  @override
  void write(BinaryWriter writer, NestedStruct value) {
    writer.writeStruct(value.toBorsh());
  }

  @override
  NestedStruct read(BinaryReader reader) {
    return NestedStruct(
      a: const BU32().read(reader),
      b: const BBool().read(reader),
    );
  }
}

NestedStruct _$NestedStructFromBorsh(Uint8List data) {
  final reader = BinaryReader(data.buffer.asByteData());

  return const BNestedStruct().read(reader);
}
