#!/bin/bash
# B8C Environment Setup
# Run this once to install dependencies

set -e

echo "========================================"
echo "  B8C Environment Setup"
echo "  byte-co.in"
echo "========================================"
echo ""

# Check for Solana CLI
if ! command -v solana &> /dev/null; then
    echo "[1/3] Installing Solana CLI..."
    sh -c "$(curl -sSfL https://release.anza.xyz/stable/install)"
    export PATH="$HOME/.local/share/solana/install/active_release/bin:$PATH"
    echo 'export PATH="$HOME/.local/share/solana/install/active_release/bin:$PATH"' >> ~/.bashrc
    echo "  ✓ Solana CLI installed"
else
    echo "[1/3] Solana CLI already installed: $(solana --version)"
fi

# Check for spl-token CLI
if ! command -v spl-token &> /dev/null; then
    echo "[2/3] Installing SPL Token CLI..."
    cargo install spl-token-cli
    echo "  ✓ SPL Token CLI installed"
else
    echo "[2/3] SPL Token CLI already installed"
fi

# Check for Node.js (needed for metadata)
if ! command -v node &> /dev/null; then
    echo "[3/3] Node.js not found. Please install Node.js 18+ from https://nodejs.org"
    exit 1
else
    echo "[3/3] Node.js found: $(node --version)"
fi

echo ""
echo "========================================"
echo "  Setup complete!"
echo ""
echo "  Next steps:"
echo "  1. Create or import a wallet:"
echo "     solana-keygen new -o ~/.config/solana/b8c-deployer.json"
echo ""
echo "  2. Fund it with SOL (devnet):"
echo "     solana airdrop 2 --keypair ~/.config/solana/b8c-deployer.json --url devnet"
echo ""
echo "  3. Deploy the token:"
echo "     bash token/deploy.sh devnet"
echo "========================================"
