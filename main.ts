// one-emoji-market — entry writer.
//
// The whole job of this script: take the single emoji stored in
// line.txt (sitting next to this file) and place an exact copy of
// those bytes at $MAKEFUN_OUTPUT_DIR/entry.txt, where the judge
// looks for it. Nothing is added, trimmed, or re-encoded, so the
// judged file is byte-for-byte the emoji we picked.
//
// It runs on Node 22+ with only built-in modules, makes no network
// calls, and the output holds no timestamps or random data — run it
// twice and the result is identical.

import { mkdirSync, readFileSync, writeFileSync } from "node:fs";
import { dirname, join } from "node:path";
import { fileURLToPath } from "node:url";

// The directory holding this script — and line.txt beside it.
const scriptDir = dirname(fileURLToPath(import.meta.url));
const emojiFile = join(scriptDir, "line.txt");

// Destination folder, overridable through the environment so local
// runs can point somewhere harmless; defaults to the judging path.
const outputDir = process.env.MAKEFUN_OUTPUT_DIR ?? "/output";
const entryFile = join(outputDir, "entry.txt");

// Pull the emoji in as raw bytes, so the copy stays exact even
// though the glyph is multi-byte UTF-8.
const emojiBytes = readFileSync(emojiFile);

// Create the destination folder when it is missing, then write
// the untouched bytes out.
mkdirSync(outputDir, { recursive: true });
writeFileSync(entryFile, emojiBytes);

console.log(`wrote ${emojiBytes.length} bytes to ${entryFile}`);
