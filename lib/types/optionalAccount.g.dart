// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'optionalAccount.dart';

// **************************************************************************
// BorshSerializableGenerator
// **************************************************************************

mixin _$OptionalAccount {
  int? get optionalU32 => throw UnimplementedError();
  List<BigInt>? get optionalVec => throw UnimplementedError();
  SimpleStruct? get optionalStruct => throw UnimplementedError();

  Uint8List toBorsh() {
    final writer = BinaryWriter();

    const BOption(BU32()).write(writer, optionalU32);
    const BOption(BArray(BI64())).write(writer, optionalVec);
    const BOption(BSimpleStruct()).write(writer, optionalStruct);

    return writer.toArray();
  }
}

class _OptionalAccount extends OptionalAccount {
  _OptionalAccount({
    required this.optionalU32,
    required this.optionalVec,
    required this.optionalStruct,
  }) : super._();

  final int? optionalU32;
  final List<BigInt>? optionalVec;
  final SimpleStruct? optionalStruct;
}

class BOptionalAccount implements BType<OptionalAccount> {
  const BOptionalAccount();

  @override
  void write(BinaryWriter writer, OptionalAccount value) {
    writer.writeStruct(value.toBorsh());
  }

  @override
  OptionalAccount read(BinaryReader reader) {
    return OptionalAccount(
      optionalU32: const BOption(BU32()).read(reader),
      optionalVec: const BOption(BArray(BI64())).read(reader),
      optionalStruct: const BOption(BSimpleStruct()).read(reader),
    );
  }
}

OptionalAccount _$OptionalAccountFromBorsh(Uint8List data) {
  final reader = BinaryReader(data.buffer.asByteData());

  return const BOptionalAccount().read(reader);
}
