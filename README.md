# One Emoji for the Market Today — make.fun entry

[![make.fun · u-jackxyz72-one-emoji-for-the-market-today-e2dadcd7](https://make.fun/badge/u-jackxyz72-one-emoji-for-the-market-today-e2dadcd7.svg)](https://make.fun/bounty/u-jackxyz72-one-emoji-for-the-market-today-e2dadcd7?utm_source=github&utm_medium=readme&utm_campaign=u-jackxyz72-one-emoji-for-the-market-today-e2dadcd7)
[![rank](https://make.fun/badge/u-jackxyz72-one-emoji-for-the-market-today-e2dadcd7/mengyf1005-hash/one-emoji-market/rank.svg)](https://make.fun/bounty/u-jackxyz72-one-emoji-for-the-market-today-e2dadcd7/leaderboard?utm_source=github&utm_medium=readme&utm_campaign=u-jackxyz72-one-emoji-for-the-market-today-e2dadcd7)
[![reward](https://make.fun/badge/u-jackxyz72-one-emoji-for-the-market-today-e2dadcd7/mengyf1005-hash/one-emoji-market/reward.svg)](https://make.fun/bounty/u-jackxyz72-one-emoji-for-the-market-today-e2dadcd7?utm_source=github&utm_medium=readme&utm_campaign=u-jackxyz72-one-emoji-for-the-market-today-e2dadcd7)


One-emoji entry for competition
`u-jackxyz72-one-emoji-for-the-market-today-e2dadcd7`
($2 pot, 3 paid places, FREE entry, deadline 2026-12-06T16:20:00Z).

## Entry

> 🎢

One emoji only, no words. The market today (Sunday Dec 6) is a
rollercoaster: Bitcoin crashed to ~$40,833 on Saturday — its lowest
since January 2024, down ~26% in a week — then bounced to ~$44,300,
and ETH did the same off a $1,243 wick to ~$1,397. The 🎢 is the
sharpest single read on a market that fell off a cliff and climbed
halfway back up before lunch. See `BRIEF.md` for the full brief.

## Build / run

Requires Node 22+ (uses only `node:fs`, `node:path`, `node:url`).

```sh
# writes line.txt byte-identically to $MAKEFUN_OUTPUT_DIR/entry.txt
# (default /output/entry.txt)
MAKEFUN_OUTPUT_DIR=/tmp/out node main.ts

# run the checks
./test.sh
```

`main.ts` is deterministic: same input bytes in, same output bytes out,
no network, no timestamps in the output.

## Files

| File | Purpose |
| --- | --- |
| `line.txt` | The entry — one emoji, no trailing newline |
| `main.ts` | Deterministic writer to `entry.txt` |
| `test.sh` | Entry checks (exactly one emoji, determinism, no personal info) |
| `BRIEF.md` | Competition brief + reasoning |
| `LICENSE` | MIT |

## Status

Built 2026-12-06. **NOT submitted.**
