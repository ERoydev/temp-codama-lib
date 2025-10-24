// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'initEnums.dart';

// **************************************************************************
// BorshSerializableGenerator
// **************************************************************************

mixin _$InitEnumsInstructionData {
  Uint8List get discriminator => throw UnimplementedError();

  Uint8List toBorsh() {
    final writer = BinaryWriter();

    const BFixedBytes(8).write(writer, discriminator);

    return writer.toArray();
  }
}

class _InitEnumsInstructionData extends InitEnumsInstructionData {
  _InitEnumsInstructionData({
    required this.discriminator,
  }) : super._();

  final Uint8List discriminator;
}

class BInitEnumsInstructionData implements BType<InitEnumsInstructionData> {
  const BInitEnumsInstructionData();

  @override
  void write(BinaryWriter writer, InitEnumsInstructionData value) {
    writer.writeStruct(value.toBorsh());
  }

  @override
  InitEnumsInstructionData read(BinaryReader reader) {
    return InitEnumsInstructionData(
      discriminator: const BFixedBytes(8).read(reader),
    );
  }
}

InitEnumsInstructionData _$InitEnumsInstructionDataFromBorsh(Uint8List data) {
  final reader = BinaryReader(data.buffer.asByteData());

  return const BInitEnumsInstructionData().read(reader);
}
