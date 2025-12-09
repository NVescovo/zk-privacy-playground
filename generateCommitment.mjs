import * as circomlibjs from "circomlibjs";

async function main() {
  const poseidon = await circomlibjs.buildPoseidon();
  const F = poseidon.F;

  const sender = 1n;
  const receiver = 2n;
  const amount = 100n;   // privado
  const salt = 999n;     // privado

  const cm = poseidon([sender, receiver, amount, salt]);
  const cmBigInt = F.toObject(cm);

  console.log("Commitment:", cmBigInt.toString());
}

main();
