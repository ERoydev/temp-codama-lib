import 'dart:io';

final BasePath =
    '${Directory.current.path}/bin/examples/anchor_data_structures/wallets';


final String arrayMnemonic = File('${BasePath}/array.mnemonic',).readAsStringSync();
final String structMnemonic = File('${BasePath}/struct.mnemonic',).readAsStringSync();
final String enumMnemonic = File('${BasePath}/enum.mnemonic',).readAsStringSync();