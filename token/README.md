# B8C Token Deployment Guide

## Overview

B8C is an SPL token on Solana with the following parameters:

- **Name:** B8C
- **Symbol:** B8C
- **Decimals:** 8
- **Total Supply:** 1,000,000,000
- **Website:** byte-co.in

## Prerequisites

1. **Solana CLI** — Install via `scripts/setup.sh` or manually:
   ```bash
   sh -c "$(curl -sSfL https://release.anza.xyz/stable/install)"
   ```

2. **SPL Token CLI:**
   ```bash
   cargo install spl-token-cli
   ```

3. **A funded Solana wallet:**
   ```bash
   # Generate a new keypair
   solana-keygen new -o ~/.config/solana/b8c-deployer.json

   # For devnet testing, get free SOL
   solana airdrop 2 --keypair ~/.config/solana/b8c-deployer.json --url devnet
   ```

## Deployment

### Step 1: Deploy to Devnet (Test First)

```bash
bash token/deploy.sh devnet
```

This will:
- Create the B8C token mint
- Create your token account
- Mint 1,000,000,000 B8C to your account
- Save deployment info to `token/deployment-devnet.json`

### Step 2: Add Token Metadata

After deploying, add metadata so the token shows its name and logo on wallets and explorers. Use Metaplex Token Metadata:

```bash
# Install Metaplex CLI
npm install -g @metaplex-foundation/cli

# Or use the Metaplex Create tool at https://create.metaplex.com
```

Your metadata JSON (host this at a public URL):

```json
{
  "name": "B8C",
  "symbol": "B8C",
  "description": "8 bits make a byte. B8C is 8 times better than Bitcoin. Fake it til you rake it.",
  "image": "https://byte-co.in/logo.png",
  "external_url": "https://byte-co.in",
  "attributes": [
    { "trait_type": "Decimals", "value": "8" },
    { "trait_type": "Network", "value": "Solana" }
  ]
}
```

### Step 3: Lock the Supply (Recommended)

Revoking mint authority proves to holders that no new tokens can ever be created:

```bash
# Get your mint address from deployment-devnet.json
MINT="<your-mint-address>"

# Revoke mint authority — IRREVERSIBLE
spl-token authorize $MINT mint --disable

# Revoke freeze authority — IRREVERSIBLE
spl-token authorize $MINT freeze --disable
```

**WARNING:** These actions are permanent. Once revoked, they cannot be restored.

### Step 4: Deploy to Mainnet

Once you're satisfied with devnet testing:

```bash
bash token/deploy.sh mainnet
```

This requires real SOL (~1.5 SOL for deployment costs).

### Step 5: Create Liquidity Pool

To make B8C tradeable, create a liquidity pool on a Solana DEX:

- **Raydium:** https://raydium.io/liquidity/create
- **Orca:** https://www.orca.so/liquidity

You will need to pair B8C with SOL or USDC and provide initial liquidity.

## Distribution Plan

After deployment, distribute tokens according to the whitepaper:

| Allocation | Tokens | Action |
|------------|--------|--------|
| Community Airdrop (50%) | 500,000,000 | Transfer to airdrop wallet |
| Team (20%) | 200,000,000 | Transfer to team multisig |
| Marketing (20%) | 200,000,000 | Transfer to marketing wallet |
| Reserve (10%) | 100,000,000 | Transfer to reserve wallet |

```bash
# Example: Transfer to airdrop wallet
spl-token transfer <MINT> 500000000 <AIRDROP_WALLET> --keypair ~/.config/solana/b8c-deployer.json
```

## Verification

After deployment, verify your token on:

- **Solscan:** https://solscan.io/token/<MINT_ADDRESS>
- **Solana Explorer:** https://explorer.solana.com/address/<MINT_ADDRESS>
- **Jupiter:** Submit for listing at https://station.jup.ag/
