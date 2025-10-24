// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'modifyStruct.dart';

// **************************************************************************
// BorshSerializableGenerator
// **************************************************************************

mixin _$ModifyStructInstructionData {
  Uint8List get discriminator => throw UnimplementedError();
  SimpleStruct get simpleStruct => throw UnimplementedError();
  PrimitiveAccount get primitiveAccount => throw UnimplementedError();
  StringAccount get stringAccount => throw UnimplementedError();
  VectorAccount get vectorAccount => throw UnimplementedError();
  OptionalAccount get optionalAccount => throw UnimplementedError();
  StructAcc get nestedStructs => throw UnimplementedError();
  FixedArrayAccount get fixedArrayAccount => throw UnimplementedError();

  Uint8List toBorsh() {
    final writer = BinaryWriter();

    const BFixedBytes(8).write(writer, discriminator);
    const BSimpleStruct().write(writer, simpleStruct);
    const BPrimitiveAccount().write(writer, primitiveAccount);
    const BStringAccount().write(writer, stringAccount);
    const BVectorAccount().write(writer, vectorAccount);
    const BOptionalAccount().write(writer, optionalAccount);
    const BStructAcc().write(writer, nestedStructs);
    const BFixedArrayAccount().write(writer, fixedArrayAccount);

    return writer.toArray();
  }
}

class _ModifyStructInstructionData extends ModifyStructInstructionData {
  _ModifyStructInstructionData({
    required this.discriminator,
    required this.simpleStruct,
    required this.primitiveAccount,
    required this.stringAccount,
    required this.vectorAccount,
    required this.optionalAccount,
    required this.nestedStructs,
    required this.fixedArrayAccount,
  }) : super._();

  final Uint8List discriminator;
  final SimpleStruct simpleStruct;
  final PrimitiveAccount primitiveAccount;
  final StringAccount stringAccount;
  final VectorAccount vectorAccount;
  final OptionalAccount optionalAccount;
  final StructAcc nestedStructs;
  final FixedArrayAccount fixedArrayAccount;
}

class BModifyStructInstructionData
    implements BType<ModifyStructInstructionData> {
  const BModifyStructInstructionData();

  @override
  void write(BinaryWriter writer, ModifyStructInstructionData value) {
    writer.writeStruct(value.toBorsh());
  }

  @override
  ModifyStructInstructionData read(BinaryReader reader) {
    return ModifyStructInstructionData(
      discriminator: const BFixedBytes(8).read(reader),
      simpleStruct: const BSimpleStruct().read(reader),
      primitiveAccount: const BPrimitiveAccount().read(reader),
      stringAccount: const BStringAccount().read(reader),
      vectorAccount: const BVectorAccount().read(reader),
      optionalAccount: const BOptionalAccount().read(reader),
      nestedStructs: const BStructAcc().read(reader),
      fixedArrayAccount: const BFixedArrayAccount().read(reader),
    );
  }
}

ModifyStructInstructionData _$ModifyStructInstructionDataFromBorsh(
    Uint8List data) {
  final reader = BinaryReader(data.buffer.asByteData());

  return const BModifyStructInstructionData().read(reader);
}
