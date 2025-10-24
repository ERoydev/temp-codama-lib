// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'primitiveAccount.dart';

// **************************************************************************
// BorshSerializableGenerator
// **************************************************************************

mixin _$PrimitiveAccount {
  int get u8Field => throw UnimplementedError();
  int get i8Field => throw UnimplementedError();
  int get u16Field => throw UnimplementedError();
  int get i16Field => throw UnimplementedError();
  int get u32Field => throw UnimplementedError();
  int get i32Field => throw UnimplementedError();
  BigInt get u64Field => throw UnimplementedError();
  BigInt get i64Field => throw UnimplementedError();
  bool get boolField => throw UnimplementedError();
  Ed25519HDPublicKey get pubkeyField => throw UnimplementedError();
  String get stringField => throw UnimplementedError();

  Uint8List toBorsh() {
    final writer = BinaryWriter();

    const BU8().write(writer, u8Field);
    const BI8().write(writer, i8Field);
    const BU16().write(writer, u16Field);
    const BI16().write(writer, i16Field);
    const BU32().write(writer, u32Field);
    const BI32().write(writer, i32Field);
    const BU64().write(writer, u64Field);
    const BI64().write(writer, i64Field);
    const BBool().write(writer, boolField);
    const BPublicKey().write(writer, pubkeyField);
    const BString().write(writer, stringField);

    return writer.toArray();
  }
}

class _PrimitiveAccount extends PrimitiveAccount {
  _PrimitiveAccount({
    required this.u8Field,
    required this.i8Field,
    required this.u16Field,
    required this.i16Field,
    required this.u32Field,
    required this.i32Field,
    required this.u64Field,
    required this.i64Field,
    required this.boolField,
    required this.pubkeyField,
    required this.stringField,
  }) : super._();

  final int u8Field;
  final int i8Field;
  final int u16Field;
  final int i16Field;
  final int u32Field;
  final int i32Field;
  final BigInt u64Field;
  final BigInt i64Field;
  final bool boolField;
  final Ed25519HDPublicKey pubkeyField;
  final String stringField;
}

class BPrimitiveAccount implements BType<PrimitiveAccount> {
  const BPrimitiveAccount();

  @override
  void write(BinaryWriter writer, PrimitiveAccount value) {
    writer.writeStruct(value.toBorsh());
  }

  @override
  PrimitiveAccount read(BinaryReader reader) {
    return PrimitiveAccount(
      u8Field: const BU8().read(reader),
      i8Field: const BI8().read(reader),
      u16Field: const BU16().read(reader),
      i16Field: const BI16().read(reader),
      u32Field: const BU32().read(reader),
      i32Field: const BI32().read(reader),
      u64Field: const BU64().read(reader),
      i64Field: const BI64().read(reader),
      boolField: const BBool().read(reader),
      pubkeyField: const BPublicKey().read(reader),
      stringField: const BString().read(reader),
    );
  }
}

PrimitiveAccount _$PrimitiveAccountFromBorsh(Uint8List data) {
  final reader = BinaryReader(data.buffer.asByteData());

  return const BPrimitiveAccount().read(reader);
}
