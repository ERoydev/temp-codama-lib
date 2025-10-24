import 'dart:io';
import 'dart:typed_data';

import 'package:solana/dto.dart';
import 'package:solana/solana.dart';
import 'init_array.dart';

import 'constants.dart';
import 'package:lib/lib.dart';

// Result: Reading of the array from Blockchain State works as expected for these fields -> Proof Of Deserialization 
void readStruct(RpcClient client, Ed25519HDKeyPair payer) async {
  final systemProgram = Ed25519HDPublicKey.fromBase58(SystemProgram.programId);

  final Ed25519HDKeyPair structAcc = await Ed25519HDKeyPair.fromMnemonic(
    structMnemonic,
  );

  final data = await client.getAccountInfo(
    structAcc.publicKey.toBase58(),
    encoding: Encoding.base64, // or whatever the SDK expects
  );

  StructAccount? structData;

  final accountData = data.value?.data;
  if (accountData is BinaryAccountData) {
    final bytes = Uint8List.fromList(accountData.data); // This is Uint8List
    final structData = StructAccount.fromBorsh(bytes);
    print('Simple Struct Account - \n'
      'name: ${structData.simpleStruct.name}, \n'
      'age: ${structData.simpleStruct.age}, \n'
      'location: ${structData.simpleStruct.location}, \n'
    );

    print('Primitive Account - \n'
      'u8_field: ${structData.primitiveAccount.u8Field}, \n'
      'i8_field: ${structData.primitiveAccount.i8Field}, \n'
      'u16_field: ${structData.primitiveAccount.u16Field}, \n'
      'i16_field: ${structData.primitiveAccount.i16Field}, \n'
      'u32_field: ${structData.primitiveAccount.u32Field}, \n'
      'i32_field: ${structData.primitiveAccount.i32Field}, \n'
      'u64_field: ${structData.primitiveAccount.u64Field}, \n'
      'i64_field: ${structData.primitiveAccount.i64Field}, \n'
      'bool_field: ${structData.primitiveAccount.boolField}, \n'
      'pubkey_field: ${structData.primitiveAccount.pubkeyField} \n'
      'string_field: ${structData.primitiveAccount.stringField} \n'
    );

    print('String Account - \n'
      'simple_string: ${structData.stringAccount.simpleString}, \n'
      'optional_string: ${structData.stringAccount.optionalString}, \n'
    );

    print('Vectors Account - \n'
      'u8_vec: ${structData.vectorAccount.u8Vec}, \n'
      'i16_vec: ${structData.vectorAccount.i64Vec}, \n'
      'string_vec: ${structData.vectorAccount.stringVec}, \n'
      'pubkey_vec: ${structData.vectorAccount.pubkeyVec}, \n'
    );

     print('Optional Account - \n'
      'optional_u32: ${structData.optionalAccount.optionalU32}, \n'
      'optional_vec: ${structData.optionalAccount.optionalVec}, \n'
      'optional_struct: ${structData.optionalAccount != null ? structData.optionalAccount.optionalStruct!.name : null}, \n'
    );

    print('Struct Acc - \n'
      'simple_struct: ${structData.nestedStructs.simpleStruct}, \n'
      '   Simple Struct - a: ${structData.nestedStructs.simpleStruct.a}, b: ${structData.nestedStructs.simpleStruct.b} \n'
      'nested_vec_struct: ${structData.nestedStructs.nestedVecStruct}, \n'
      '   Nested Vec Struct - ${structData.nestedStructs.nestedVecStruct.map((e) => 'a: ${e.a}, b: ${e.b}').join(' | ')} \n'
      'optional_nested: ${structData.nestedStructs.optionalNested} \n'
      '   Optional Nested - a: ${structData.nestedStructs.optionalNested!.a}, b: ${structData.nestedStructs.optionalNested!.b} \n'
    );

    print('Fixed Array Account - \n'
      'u8_array: ${structData.fixedArrayAccount.u8Array}, \n'
      'i32_array: ${structData.fixedArrayAccount.i32Array}, \n'
      'pubkey_array: ${structData.fixedArrayAccount.pubkeyArray}, \n'
    );
    // Enum Checks
    // if (structData.simple_enum is VariantA) {
    //   final v = structAccount.simple_enum as VariantA;
    //   print('simple_enum: VariantA(value0: ${v.value0}, value1: ${v.value1})');
    // } else if (structAccount.simple_enum is VariantB) {
    //   final v = structAccount.simple_enum as VariantB;
    //   print('simple_enum: VariantB(x: ${v.x}, y: ${v.y})');
    // } else if (structAccount.simple_enum is VariantD) {
    //   final v = structAccount.simple_enum as VariantD;
    //   print('simple_enum: VariantD(value0: ${v.value0}, value1: ${v.value1}, value2: ${v.value2})');
    // } else if (structAccount.simple_enum is VariantE) {
    //   final v = structAccount.simple_enum as VariantE;
    //   print('simple_enum: VariantE(nested: (name: ${v.nested.name}, age: ${v.nested.age}, location: ${v.nested.location}), flag: ${v.flag})');
    // } else if (structAccount.simple_enum is VariantF) {
    //   final v = structAccount.simple_enum as VariantF;
    //   print('simple_enum: VariantF(value0: ${v.value0})');
    // } else if (structAccount.simple_enum is VariantG) {
    //   final v = structAccount.simple_enum as VariantG;
    //   print('simple_enum: VariantG(value0: ${v.value0})');
    // } else if (structAccount.simple_enum is VariantH) {
    //   final v = structAccount.simple_enum as VariantH;
    //   print('simple_enum: VariantH(value0: ${v.value0})');
    // } else if (structAccount.simple_enum is VariantI) {
    //   final v = structAccount.simple_enum as VariantI;
    //   print('simple_enum: VariantI(a: ${v.a}, b: ${v.b} c: ${v.c}, d: ${v.d})');
    // } else if (structAccount.simple_enum is VariantC) {
    //   print('simple_enum: VariantC()');
    // } else {
    //   print('Unknown enum variant');
    // }
  } else {
    print('Account data is not in binary format or is null.');
  }





}