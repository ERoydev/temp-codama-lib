import 'dart:convert';
import 'dart:io';
import 'dart:js_interop';
import 'dart:typed_data';

import 'package:solana/dto.dart';
import 'package:solana/solana.dart';
import 'init_array.dart';
import 'package:lib/lib.dart';

import 'constants.dart';

// Result: Reading of the array from Blockchain State works as expected for these fields -> Proof Of Deserialization 
void readArray(RpcClient client, Ed25519HDKeyPair payer) async {
  final systemProgram = Ed25519HDPublicKey.fromBase58(SystemProgram.programId);

  final Ed25519HDKeyPair arrayAcc = await Ed25519HDKeyPair.fromMnemonic(
    arrayMnemonic,
  );

  // final data = await client.getAccountInfo('11111111111111111111111111111111');
  final data = await client.getAccountInfo(
    arrayAcc.publicKey.toBase58(),
    encoding: Encoding.base64, // or whatever the SDK expects
  );

  ArrayAccount? arrayData;

  final accountData = data.value?.data;
  if (accountData is BinaryAccountData) {
    final bytes = Uint8List.fromList(accountData.data); // This is Uint8List
    final arrayData = ArrayAccount.fromBorsh(bytes);
    print('i8Array: ${arrayData.i8Array}');
    print('u16Array: ${arrayData.u16Array}');
    print('u8Array: ${arrayData.u8Array}');
    print('i8Array: ${arrayData.i8Array}');
    print('i16Array: ${arrayData.i16Array}');
    print('u32Array: ${arrayData.u32Array}');
    print('i32Array: ${arrayData.i32Array}');
    print('u64Array: ${arrayData.u64Array}');
    print('i64Array: ${arrayData.i64Array}');
    print('fixedI8: ${arrayData.fixedI8}');
    print('fixedU16: ${arrayData.fixedU16}');
    print('fixedI16: ${arrayData.fixedI16}');
    print('fixedU32: ${arrayData.fixedU32}');
    print('fixedI32: ${arrayData.fixedI32}');
    print('fixedU64: ${arrayData.fixedU64}');
    print('fixedI64: ${arrayData.fixedI64}');
    print('stringVector: ${arrayData.stringVector}'); 
    print('boolVector: ${arrayData.booleanVector}');
    print('pubkeyVector: ${arrayData.pubkeyVector}');
    print('structVector: ${arrayData.structVector}');
    print('nestedU32: ${arrayData.nestedU32}');
    print('optionalStr: ${arrayData.optionalStr}');
    print('optionU32: ${arrayData.optionU32}');
    print('optionalVecStruct: ${arrayData.optionalVecStruct}');
    print('optionalFixArray: ${arrayData.optionalFixArr}');
  } else {
    print('Account data is not in binary format or is null.');
  }



  // // Inspect SimpleStruct
  // print('\n ========= Struct Vector Details: ========');
  // for (var struct in arrayAccount.struct_vector) {
  //   print('Name: ${struct.name}, Age: ${struct.age}, Location: ${struct.location}');
  // }

  // print('\n ========= Optional Struct Vector Details: ========');
  // if (arrayAccount.optional_vec_struct != null) {
  //   for (var struct in arrayAccount.optional_vec_struct!) {
  //     print('Name: ${struct.name}, Age: ${struct.age}, Location: ${struct.location}');
  //   }
  // }
}