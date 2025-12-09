pragma circom 2.0.0;

include "node_modules/circomlib/circuits/poseidon.circom";

template TxCommitment() {
    signal input sender;
    signal input receiver;

    signal input amount;   // privado
    signal input salt;     // privado

    signal output cm;      // commitment

    component hash = Poseidon(4);

    hash.inputs[0] <== sender;
    hash.inputs[1] <== receiver;
    hash.inputs[2] <== amount;
    hash.inputs[3] <== salt;

    cm <== hash.out;
}

component main = TxCommitment();
