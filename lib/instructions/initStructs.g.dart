// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'initStructs.dart';

// **************************************************************************
// BorshSerializableGenerator
// **************************************************************************

mixin _$InitStructsInstructionData {
  Uint8List get discriminator => throw UnimplementedError();

  Uint8List toBorsh() {
    final writer = BinaryWriter();

    const BFixedBytes(8).write(writer, discriminator);

    return writer.toArray();
  }
}

class _InitStructsInstructionData extends InitStructsInstructionData {
  _InitStructsInstructionData({
    required this.discriminator,
  }) : super._();

  final Uint8List discriminator;
}

class BInitStructsInstructionData implements BType<InitStructsInstructionData> {
  const BInitStructsInstructionData();

  @override
  void write(BinaryWriter writer, InitStructsInstructionData value) {
    writer.writeStruct(value.toBorsh());
  }

  @override
  InitStructsInstructionData read(BinaryReader reader) {
    return InitStructsInstructionData(
      discriminator: const BFixedBytes(8).read(reader),
    );
  }
}

InitStructsInstructionData _$InitStructsInstructionDataFromBorsh(
    Uint8List data) {
  final reader = BinaryReader(data.buffer.asByteData());

  return const BInitStructsInstructionData().read(reader);
}
