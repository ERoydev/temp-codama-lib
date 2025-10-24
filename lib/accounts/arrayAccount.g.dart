// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'arrayAccount.dart';

// **************************************************************************
// BorshSerializableGenerator
// **************************************************************************

mixin _$ArrayAccount {
  Uint8List get discriminator => throw UnimplementedError();
  Uint8List get u8Array => throw UnimplementedError();
  List<int> get i8Array => throw UnimplementedError();
  List<int> get u16Array => throw UnimplementedError();
  List<int> get i16Array => throw UnimplementedError();
  List<int> get u32Array => throw UnimplementedError();
  List<int> get i32Array => throw UnimplementedError();
  List<BigInt> get u64Array => throw UnimplementedError();
  List<BigInt> get i64Array => throw UnimplementedError();
  List<int> get fixedI8 => throw UnimplementedError();
  List<int> get fixedU16 => throw UnimplementedError();
  List<int> get fixedI16 => throw UnimplementedError();
  List<int> get fixedU32 => throw UnimplementedError();
  List<int> get fixedI32 => throw UnimplementedError();
  List<BigInt> get fixedU64 => throw UnimplementedError();
  List<BigInt> get fixedI64 => throw UnimplementedError();
  List<String> get stringVector => throw UnimplementedError();
  List<bool> get booleanVector => throw UnimplementedError();
  List<Ed25519HDPublicKey> get pubkeyVector => throw UnimplementedError();
  List<SimpleStruct> get structVector => throw UnimplementedError();
  List<List<int>> get nestedU32 => throw UnimplementedError();
  List<int>? get optionU32 => throw UnimplementedError();
  List<SimpleStruct>? get optionalVecStruct => throw UnimplementedError();
  String? get optionalStr => throw UnimplementedError();
  List<int>? get optionalFixArr => throw UnimplementedError();

  Uint8List toBorsh() {
    final writer = BinaryWriter();

    const BFixedBytes(8).write(writer, discriminator);
    const BBytes().write(writer, u8Array);
    const BArray(BI8()).write(writer, i8Array);
    const BArray(BU16()).write(writer, u16Array);
    const BArray(BI16()).write(writer, i16Array);
    const BArray(BU32()).write(writer, u32Array);
    const BArray(BI32()).write(writer, i32Array);
    const BArray(BU64()).write(writer, u64Array);
    const BArray(BI64()).write(writer, i64Array);
    const BFixedArray(2, BI8()).write(writer, fixedI8);
    const BFixedArray(2, BU16()).write(writer, fixedU16);
    const BFixedArray(2, BI16()).write(writer, fixedI16);
    const BFixedArray(2, BU32()).write(writer, fixedU32);
    const BFixedArray(2, BI32()).write(writer, fixedI32);
    const BFixedArray(2, BU64()).write(writer, fixedU64);
    const BFixedArray(2, BI64()).write(writer, fixedI64);
    const BArray(BString()).write(writer, stringVector);
    const BArray(BBool()).write(writer, booleanVector);
    const BArray(BPublicKey()).write(writer, pubkeyVector);
    const BArray(BSimpleStruct()).write(writer, structVector);
    const BArray(BArray(BU32())).write(writer, nestedU32);
    const BOption(BArray(BU32())).write(writer, optionU32);
    const BOption(BArray(BSimpleStruct())).write(writer, optionalVecStruct);
    const BOption(BString()).write(writer, optionalStr);
    const BOption(BFixedArray(2, BU32())).write(writer, optionalFixArr);

    return writer.toArray();
  }
}

class _ArrayAccount extends ArrayAccount {
  _ArrayAccount({
    required this.discriminator,
    required this.u8Array,
    required this.i8Array,
    required this.u16Array,
    required this.i16Array,
    required this.u32Array,
    required this.i32Array,
    required this.u64Array,
    required this.i64Array,
    required this.fixedI8,
    required this.fixedU16,
    required this.fixedI16,
    required this.fixedU32,
    required this.fixedI32,
    required this.fixedU64,
    required this.fixedI64,
    required this.stringVector,
    required this.booleanVector,
    required this.pubkeyVector,
    required this.structVector,
    required this.nestedU32,
    required this.optionU32,
    required this.optionalVecStruct,
    required this.optionalStr,
    required this.optionalFixArr,
  }) : super._();

  final Uint8List discriminator;
  final Uint8List u8Array;
  final List<int> i8Array;
  final List<int> u16Array;
  final List<int> i16Array;
  final List<int> u32Array;
  final List<int> i32Array;
  final List<BigInt> u64Array;
  final List<BigInt> i64Array;
  final List<int> fixedI8;
  final List<int> fixedU16;
  final List<int> fixedI16;
  final List<int> fixedU32;
  final List<int> fixedI32;
  final List<BigInt> fixedU64;
  final List<BigInt> fixedI64;
  final List<String> stringVector;
  final List<bool> booleanVector;
  final List<Ed25519HDPublicKey> pubkeyVector;
  final List<SimpleStruct> structVector;
  final List<List<int>> nestedU32;
  final List<int>? optionU32;
  final List<SimpleStruct>? optionalVecStruct;
  final String? optionalStr;
  final List<int>? optionalFixArr;
}

class BArrayAccount implements BType<ArrayAccount> {
  const BArrayAccount();

  @override
  void write(BinaryWriter writer, ArrayAccount value) {
    writer.writeStruct(value.toBorsh());
  }

  @override
  ArrayAccount read(BinaryReader reader) {
    return ArrayAccount(
      discriminator: const BFixedBytes(8).read(reader),
      u8Array: const BBytes().read(reader),
      i8Array: const BArray(BI8()).read(reader),
      u16Array: const BArray(BU16()).read(reader),
      i16Array: const BArray(BI16()).read(reader),
      u32Array: const BArray(BU32()).read(reader),
      i32Array: const BArray(BI32()).read(reader),
      u64Array: const BArray(BU64()).read(reader),
      i64Array: const BArray(BI64()).read(reader),
      fixedI8: const BFixedArray(2, BI8()).read(reader),
      fixedU16: const BFixedArray(2, BU16()).read(reader),
      fixedI16: const BFixedArray(2, BI16()).read(reader),
      fixedU32: const BFixedArray(2, BU32()).read(reader),
      fixedI32: const BFixedArray(2, BI32()).read(reader),
      fixedU64: const BFixedArray(2, BU64()).read(reader),
      fixedI64: const BFixedArray(2, BI64()).read(reader),
      stringVector: const BArray(BString()).read(reader),
      booleanVector: const BArray(BBool()).read(reader),
      pubkeyVector: const BArray(BPublicKey()).read(reader),
      structVector: const BArray(BSimpleStruct()).read(reader),
      nestedU32: const BArray(BArray(BU32())).read(reader),
      optionU32: const BOption(BArray(BU32())).read(reader),
      optionalVecStruct: const BOption(BArray(BSimpleStruct())).read(reader),
      optionalStr: const BOption(BString()).read(reader),
      optionalFixArr: const BOption(BFixedArray(2, BU32())).read(reader),
    );
  }
}

ArrayAccount _$ArrayAccountFromBorsh(Uint8List data) {
  final reader = BinaryReader(data.buffer.asByteData());

  return const BArrayAccount().read(reader);
}
