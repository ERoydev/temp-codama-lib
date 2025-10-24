// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'simpleStruct.dart';

// **************************************************************************
// BorshSerializableGenerator
// **************************************************************************

mixin _$SimpleStruct {
  String get name => throw UnimplementedError();
  int get age => throw UnimplementedError();
  String get location => throw UnimplementedError();

  Uint8List toBorsh() {
    final writer = BinaryWriter();

    const BString().write(writer, name);
    const BU32().write(writer, age);
    const BString().write(writer, location);

    return writer.toArray();
  }
}

class _SimpleStruct extends SimpleStruct {
  _SimpleStruct({
    required this.name,
    required this.age,
    required this.location,
  }) : super._();

  final String name;
  final int age;
  final String location;
}

class BSimpleStruct implements BType<SimpleStruct> {
  const BSimpleStruct();

  @override
  void write(BinaryWriter writer, SimpleStruct value) {
    writer.writeStruct(value.toBorsh());
  }

  @override
  SimpleStruct read(BinaryReader reader) {
    return SimpleStruct(
      name: const BString().read(reader),
      age: const BU32().read(reader),
      location: const BString().read(reader),
    );
  }
}

SimpleStruct _$SimpleStructFromBorsh(Uint8List data) {
  final reader = BinaryReader(data.buffer.asByteData());

  return const BSimpleStruct().read(reader);
}
