import 'dart:io';
import 'dart:typed_data';

import 'package:solana/dto.dart';
import 'package:solana/solana.dart';
import 'init_array.dart';

import 'constants.dart';
import 'package:lib/lib.dart';


// Result: Reading of the array from Blockchain State works as expected for these fields -> Proof Of Deserialization 
void readEnum(RpcClient client, Ed25519HDKeyPair payer) async {
  final systemProgram = Ed25519HDPublicKey.fromBase58(SystemProgram.programId);

  final Ed25519HDKeyPair enumAcc = await Ed25519HDKeyPair.fromMnemonic(
    enumMnemonic,
  );

   final data = await client.getAccountInfo(
    enumAcc.publicKey.toBase58(),
    encoding: Encoding.base64, // or whatever the SDK expects
  );

  EnumAccount enumData;


  final accountData = data.value?.data;
  if (accountData is BinaryAccountData) {
    final bytes = Uint8List.fromList(accountData.data); // This is Uint8List
    final enumData = EnumAccount.fromBorsh(bytes);
    print(enumData.toString());
  }

}