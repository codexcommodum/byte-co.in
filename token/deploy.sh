#!/bin/bash
# B8C Token Deployment Script
# Usage: bash deploy.sh [devnet|mainnet]

set -e

NETWORK="${1:-devnet}"
KEYPAIR="$HOME/.config/solana/b8c-deployer.json"
TOKEN_NAME="B8C"
TOTAL_SUPPLY=1000000000
DECIMALS=8

echo "========================================"
echo "  B8C Token Deployment"
echo "  byte-co.in"
echo "========================================"
echo ""
echo "  Network:  $NETWORK"
echo "  Supply:   $TOTAL_SUPPLY $TOKEN_NAME"
echo "  Decimals: $DECIMALS"
echo "========================================"
echo ""

# Validate network
if [[ "$NETWORK" != "devnet" && "$NETWORK" != "mainnet" && "$NETWORK" != "mainnet-beta" ]]; then
    echo "ERROR: Invalid network. Use 'devnet' or 'mainnet'"
    exit 1
fi

# Map mainnet shorthand
if [[ "$NETWORK" == "mainnet" ]]; then
    NETWORK="mainnet-beta"
fi

# Set Solana cluster
echo "[1/6] Setting cluster to $NETWORK..."
solana config set --url "$NETWORK" --keypair "$KEYPAIR"
echo ""

# Check wallet balance
echo "[2/6] Checking wallet balance..."
BALANCE=$(solana balance --keypair "$KEYPAIR" | awk '{print $1}')
echo "  Balance: $BALANCE SOL"

if [[ "$NETWORK" == "devnet" ]]; then
    # Minimum ~0.5 SOL needed for devnet deployment
    MIN_BALANCE="0.5"
else
    # Minimum ~1.5 SOL needed for mainnet (token + metadata + rent)
    MIN_BALANCE="1.5"
fi

ENOUGH=$(echo "$BALANCE >= $MIN_BALANCE" | bc -l 2>/dev/null || echo "0")
if [[ "$ENOUGH" != "1" ]]; then
    echo "  WARNING: Low balance. Need at least $MIN_BALANCE SOL."
    if [[ "$NETWORK" == "devnet" ]]; then
        echo "  Requesting airdrop..."
        solana airdrop 2 --keypair "$KEYPAIR"
        echo "  Airdrop received."
    else
        echo "  Please fund your wallet before deploying to mainnet."
        exit 1
    fi
fi
echo ""

# Create the token mint
echo "[3/6] Creating B8C token mint with $DECIMALS decimals..."
TOKEN_MINT=$(spl-token create-token --decimals "$DECIMALS" --keypair "$KEYPAIR" 2>&1 | grep "Creating token" | awk '{print $3}')

if [[ -z "$TOKEN_MINT" ]]; then
    echo "ERROR: Failed to create token. Check your balance and try again."
    exit 1
fi
echo "  Token Mint Address: $TOKEN_MINT"
echo ""

# Create associated token account
echo "[4/6] Creating token account..."
TOKEN_ACCOUNT=$(spl-token create-account "$TOKEN_MINT" --keypair "$KEYPAIR" 2>&1 | grep "Creating account" | awk '{print $3}')
echo "  Token Account: $TOKEN_ACCOUNT"
echo ""

# Mint the full supply
echo "[5/6] Minting $TOTAL_SUPPLY B8C tokens..."
spl-token mint "$TOKEN_MINT" "$TOTAL_SUPPLY" --keypair "$KEYPAIR"
echo "  Supply minted."
echo ""

# Save deployment info
DEPLOY_FILE="token/deployment-${NETWORK}.json"
echo "[6/6] Saving deployment info to $DEPLOY_FILE..."
cat > "$DEPLOY_FILE" << EOF
{
  "network": "$NETWORK",
  "tokenName": "B8C",
  "tokenSymbol": "B8C",
  "website": "https://byte-co.in",
  "mintAddress": "$TOKEN_MINT",
  "tokenAccount": "$TOKEN_ACCOUNT",
  "totalSupply": $TOTAL_SUPPLY,
  "decimals": $DECIMALS,
  "deployedAt": "$(date -u +%Y-%m-%dT%H:%M:%SZ)",
  "deployer": "$(solana address --keypair "$KEYPAIR")"
}
EOF
echo "  Saved."
echo ""

echo "========================================"
echo "  DEPLOYMENT COMPLETE"
echo "========================================"
echo ""
echo "  Token Mint:    $TOKEN_MINT"
echo "  Token Account: $TOKEN_ACCOUNT"
echo "  Network:       $NETWORK"
echo "  Supply:        $TOTAL_SUPPLY B8C"
echo ""
echo "  View on Solscan:"
if [[ "$NETWORK" == "devnet" ]]; then
    echo "  https://solscan.io/token/${TOKEN_MINT}?cluster=devnet"
else
    echo "  https://solscan.io/token/${TOKEN_MINT}"
fi
echo ""
echo "  NEXT STEPS:"
echo "  1. Add token metadata (name, symbol, logo):"
echo "     See token/README.md for Metaplex instructions"
echo ""
echo "  2. Revoke mint authority (optional, makes supply fixed):"
echo "     spl-token authorize $TOKEN_MINT mint --disable"
echo ""
echo "  3. Revoke freeze authority (recommended for trust):"
echo "     spl-token authorize $TOKEN_MINT freeze --disable"
echo ""
echo "  4. Set up liquidity pool on Raydium or Orca"
echo "========================================"
