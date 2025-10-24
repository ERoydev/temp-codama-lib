// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stringAccount.dart';

// **************************************************************************
// BorshSerializableGenerator
// **************************************************************************

mixin _$StringAccount {
  String get simpleString => throw UnimplementedError();
  String? get optionalString => throw UnimplementedError();

  Uint8List toBorsh() {
    final writer = BinaryWriter();

    const BString().write(writer, simpleString);
    const BOption(BString()).write(writer, optionalString);

    return writer.toArray();
  }
}

class _StringAccount extends StringAccount {
  _StringAccount({
    required this.simpleString,
    required this.optionalString,
  }) : super._();

  final String simpleString;
  final String? optionalString;
}

class BStringAccount implements BType<StringAccount> {
  const BStringAccount();

  @override
  void write(BinaryWriter writer, StringAccount value) {
    writer.writeStruct(value.toBorsh());
  }

  @override
  StringAccount read(BinaryReader reader) {
    return StringAccount(
      simpleString: const BString().read(reader),
      optionalString: const BOption(BString()).read(reader),
    );
  }
}

StringAccount _$StringAccountFromBorsh(Uint8List data) {
  final reader = BinaryReader(data.buffer.asByteData());

  return const BStringAccount().read(reader);
}
