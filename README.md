# B8C — byte-co.in

**8 bits make a byte. B8C is 8 times better than Bitcoin.**

*Fake it til you rake it.*

---

## What is B8C?

B8C is a community-driven meme coin built on the Solana blockchain. Powered by the mascot **Buster Bytecoin**, B8C combines efficient infrastructure with self-aware branding.

### The Ticker: B8C

The name works on four levels:

- **Byte** — 8 bits = 1 byte. The fundamental unit of digital data.
- **Bite** — To copy someone's style. A transparent nod to meme coin culture.
- **Bait** — "Bait, see?" We're telling you what it is. You're still here.
- **8** — The number at the heart of computing.

## Token Details

| Parameter | Value |
|-----------|-------|
| Token Name | B8C |
| Ticker | B8C |
| Blockchain | Solana (SPL Token) |
| Total Supply | 1,000,000,000 |
| Decimals | 8 |

## Distribution

| Allocation | Percentage |
|------------|-----------|
| Community Airdrop | 50% |
| Team | 20% |
| Marketing & Partnerships | 20% |
| Reserve | 10% |

## Project Structure

```
b8c/
├── README.md
├── docs/
│   ├── whitepaper.md          # Whitepaper (markdown)
│   └── B8C_Whitepaper.docx    # Whitepaper (Word)
├── token/
│   ├── README.md              # Deployment instructions
│   └── deploy.sh              # Token deployment script
├── website/
│   └── index.html             # Landing page for byte-co.in
├── assets/
│   └── brand-guide.md         # Brand guidelines and character spec
└── scripts/
    └── setup.sh               # Environment setup
```

## Quick Start

### Prerequisites

- Solana CLI installed
- A Solana wallet with SOL for deployment fees
- Node.js 18+

### Deploy to Devnet (Testing)

```bash
# Set up environment
bash scripts/setup.sh

# Deploy to devnet
bash token/deploy.sh devnet
```

### Deploy to Mainnet

```bash
# Deploy to mainnet (requires real SOL)
bash token/deploy.sh mainnet
```

## Links

- **Website:** [byte-co.in](https://byte-co.in)
- **Twitter:** [@B8Ccoin](https://twitter.com/B8Ccoin)
- **Reddit:** [r/B8Ccoin](https://reddit.com/r/B8Ccoin)
- **Discord:** B8C Community

## Team

- **Allen** — Founder and project lead
- **Patrick** — Inspiration and early contributor

## License

MIT
