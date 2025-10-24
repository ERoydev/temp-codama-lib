// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'structWithEnum.dart';

// **************************************************************************
// BorshSerializableGenerator
// **************************************************************************

mixin _$StructWithEnum {
  ExampleEnum get fieldEnum => throw UnimplementedError();
  List<ExampleEnum> get fieldEnumVec => throw UnimplementedError();

  Uint8List toBorsh() {
    final writer = BinaryWriter();

    const BEnum<ExampleEnum>({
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
    }).write(writer, fieldEnum);
    const BArray(BEnum<ExampleEnum>({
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
    })).write(writer, fieldEnumVec);

    return writer.toArray();
  }
}

class _StructWithEnum extends StructWithEnum {
  _StructWithEnum({
    required this.fieldEnum,
    required this.fieldEnumVec,
  }) : super._();

  final ExampleEnum fieldEnum;
  final List<ExampleEnum> fieldEnumVec;
}

class BStructWithEnum implements BType<StructWithEnum> {
  const BStructWithEnum();

  @override
  void write(BinaryWriter writer, StructWithEnum value) {
    writer.writeStruct(value.toBorsh());
  }

  @override
  StructWithEnum read(BinaryReader reader) {
    return StructWithEnum(
      fieldEnum: const BEnum<ExampleEnum>({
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
      }).read(reader),
      fieldEnumVec: const BArray(BEnum<ExampleEnum>({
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

StructWithEnum _$StructWithEnumFromBorsh(Uint8List data) {
  final reader = BinaryReader(data.buffer.asByteData());

  return const BStructWithEnum().read(reader);
}
