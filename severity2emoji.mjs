import { readFile } from "node:fs/promises";

(async () => {
  /** @type {string} */
  const wasm = "./severity2emoji.wasm";

  const pbytes = readFile(wasm);
  const pwasm = pbytes.then(WebAssembly.instantiate);

  const { module, instance } = await pwasm;
  const { exports } = instance;
  const { severity2emoji } = exports;

  /** @type {string[]} */
  const args = process.argv.slice(2);

  /** @type {string} */
  const sarg = args[0] ?? "0";

  /** @type {number} */
  const iarg = Number.parseInt(sarg);

  const iemoji = severity2emoji(iarg);
  const obuf = Buffer.allocUnsafe(4);
  obuf.writeInt32BE(iemoji);
  const ch3 = obuf.slice(1,4);

  if(0 === iemoji) return;

  console.info(`severity: ${iarg}`);
  process.stdout.write(ch3);
  console.info("");
  console.info("");

})();
