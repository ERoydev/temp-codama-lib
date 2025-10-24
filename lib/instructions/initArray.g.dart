// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'initArray.dart';

// **************************************************************************
// BorshSerializableGenerator
// **************************************************************************

mixin _$InitArrayInstructionData {
  Uint8List get discriminator => throw UnimplementedError();

  Uint8List toBorsh() {
    final writer = BinaryWriter();

    const BFixedBytes(8).write(writer, discriminator);

    return writer.toArray();
  }
}

class _InitArrayInstructionData extends InitArrayInstructionData {
  _InitArrayInstructionData({
    required this.discriminator,
  }) : super._();

  final Uint8List discriminator;
}

class BInitArrayInstructionData implements BType<InitArrayInstructionData> {
  const BInitArrayInstructionData();

  @override
  void write(BinaryWriter writer, InitArrayInstructionData value) {
    writer.writeStruct(value.toBorsh());
  }

  @override
  InitArrayInstructionData read(BinaryReader reader) {
    return InitArrayInstructionData(
      discriminator: const BFixedBytes(8).read(reader),
    );
  }
}

InitArrayInstructionData _$InitArrayInstructionDataFromBorsh(Uint8List data) {
  final reader = BinaryReader(data.buffer.asByteData());

  return const BInitArrayInstructionData().read(reader);
}
