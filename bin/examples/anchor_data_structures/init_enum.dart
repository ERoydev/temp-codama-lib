import 'dart:io';

import 'package:solana/solana.dart';
import 'package:lib/lib.dart';

import 'constants.dart';

void initEnum(RpcClient client, Ed25519HDKeyPair payer) async {

  final Ed25519HDKeyPair enumAcc = await Ed25519HDKeyPair.fromMnemonic(
    enumMnemonic,
  );

  final data = InitEnumsInstructionData(
    discriminator: InitEnumsInstructionData.DISCRIMINATOR
  );

  final InitArrayInstructionIx = initEnumsInstruction(
    enumsAcc: enumAcc.publicKey,
    payer: payer.publicKey,
    data: data,
  );

  final message = Message(instructions: [InitArrayInstructionIx]);
  final signature = await client.signAndSendTransaction(message, [payer, enumAcc]);

  print('Init Enum Account Txn Signature: $signature');

  try {} catch (e) {
    print('Error initializing the enum account data structure: $e');
  }
}
