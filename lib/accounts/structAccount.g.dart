// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'structAccount.dart';

// **************************************************************************
// BorshSerializableGenerator
// **************************************************************************

mixin _$StructAccount {
  Uint8List get discriminator => throw UnimplementedError();
  SimpleStruct get simpleStruct => throw UnimplementedError();
  PrimitiveAccount get primitiveAccount => throw UnimplementedError();
  FixedArrayAccount get fixedArrayAccount => throw UnimplementedError();
  StringAccount get stringAccount => throw UnimplementedError();
  VectorAccount get vectorAccount => throw UnimplementedError();
  OptionalAccount get optionalAccount => throw UnimplementedError();
  StructAcc get nestedStructs => throw UnimplementedError();

  Uint8List toBorsh() {
    final writer = BinaryWriter();

    const BFixedBytes(8).write(writer, discriminator);
    const BSimpleStruct().write(writer, simpleStruct);
    const BPrimitiveAccount().write(writer, primitiveAccount);
    const BFixedArrayAccount().write(writer, fixedArrayAccount);
    const BStringAccount().write(writer, stringAccount);
    const BVectorAccount().write(writer, vectorAccount);
    const BOptionalAccount().write(writer, optionalAccount);
    const BStructAcc().write(writer, nestedStructs);

    return writer.toArray();
  }
}

class _StructAccount extends StructAccount {
  _StructAccount({
    required this.discriminator,
    required this.simpleStruct,
    required this.primitiveAccount,
    required this.fixedArrayAccount,
    required this.stringAccount,
    required this.vectorAccount,
    required this.optionalAccount,
    required this.nestedStructs,
  }) : super._();

  final Uint8List discriminator;
  final SimpleStruct simpleStruct;
  final PrimitiveAccount primitiveAccount;
  final FixedArrayAccount fixedArrayAccount;
  final StringAccount stringAccount;
  final VectorAccount vectorAccount;
  final OptionalAccount optionalAccount;
  final StructAcc nestedStructs;
}

class BStructAccount implements BType<StructAccount> {
  const BStructAccount();

  @override
  void write(BinaryWriter writer, StructAccount value) {
    writer.writeStruct(value.toBorsh());
  }

  @override
  StructAccount read(BinaryReader reader) {
    return StructAccount(
      discriminator: const BFixedBytes(8).read(reader),
      simpleStruct: const BSimpleStruct().read(reader),
      primitiveAccount: const BPrimitiveAccount().read(reader),
      fixedArrayAccount: const BFixedArrayAccount().read(reader),
      stringAccount: const BStringAccount().read(reader),
      vectorAccount: const BVectorAccount().read(reader),
      optionalAccount: const BOptionalAccount().read(reader),
      nestedStructs: const BStructAcc().read(reader),
    );
  }
}

StructAccount _$StructAccountFromBorsh(Uint8List data) {
  final reader = BinaryReader(data.buffer.asByteData());

  return const BStructAccount().read(reader);
}
