// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'structWithOptionalEnum.dart';

// **************************************************************************
// BorshSerializableGenerator
// **************************************************************************

mixin _$StructWithOptionalEnum {
  ExampleEnum? get fieldOptionalEnum => throw UnimplementedError();

  Uint8List toBorsh() {
    final writer = BinaryWriter();

    const BOption(BEnum<ExampleEnum>({
      VariantA: BVariantA(),
      VariantB: BVariantB(),
      VariantC: BVariantC(),
      VariantD: BVariantD(),
      VariantE: BVariantE(),
      VariantF: BVariantF(),
      VariantG: BVariantG(),
      VariantH: BVariantH(),
      VariantI: BVariantI(),
      VariantJ: BVariantJ(),
      VariantK: BVariantK(),
      VariantM: BVariantM(),
      VariantN: BVariantN(),
      VariantO: BVariantO(),
      VariantP: BVariantP(),
      VariantQ: BVariantQ(),
      VariantR: BVariantR(),
      VariantS: BVariantS(),
      VariantT: BVariantT(),
      VariantU: BVariantU(),
      VariantW: BVariantW(),
      VariantX: BVariantX(),
      VariantY: BVariantY(),
      VariantZ: BVariantZ()
    })).write(writer, fieldOptionalEnum);

    return writer.toArray();
  }
}

class _StructWithOptionalEnum extends StructWithOptionalEnum {
  _StructWithOptionalEnum({
    required this.fieldOptionalEnum,
  }) : super._();

  final ExampleEnum? fieldOptionalEnum;
}

class BStructWithOptionalEnum implements BType<StructWithOptionalEnum> {
  const BStructWithOptionalEnum();

  @override
  void write(BinaryWriter writer, StructWithOptionalEnum value) {
    writer.writeStruct(value.toBorsh());
  }

  @override
  StructWithOptionalEnum read(BinaryReader reader) {
    return StructWithOptionalEnum(
      fieldOptionalEnum: const BOption(BEnum<ExampleEnum>({
        VariantA: BVariantA(),
        VariantB: BVariantB(),
        VariantC: BVariantC(),
        VariantD: BVariantD(),
        VariantE: BVariantE(),
        VariantF: BVariantF(),
        VariantG: BVariantG(),
        VariantH: BVariantH(),
        VariantI: BVariantI(),
        VariantJ: BVariantJ(),
        VariantK: BVariantK(),
        VariantM: BVariantM(),
        VariantN: BVariantN(),
        VariantO: BVariantO(),
        VariantP: BVariantP(),
        VariantQ: BVariantQ(),
        VariantR: BVariantR(),
        VariantS: BVariantS(),
        VariantT: BVariantT(),
        VariantU: BVariantU(),
        VariantW: BVariantW(),
        VariantX: BVariantX(),
        VariantY: BVariantY(),
        VariantZ: BVariantZ()
      })).read(reader),
    );
  }
}

StructWithOptionalEnum _$StructWithOptionalEnumFromBorsh(Uint8List data) {
  final reader = BinaryReader(data.buffer.asByteData());

  return const BStructWithOptionalEnum().read(reader);
}
