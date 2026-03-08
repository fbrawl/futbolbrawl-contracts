# FutbolBrawl

A web3 football management game with on-chain player ownership, dual-token economy, and competitive leagues built on **BNB Smart Chain (BSC)**.

## Technology Stack

- **Blockchain**: BNB Smart Chain (BSC), Chain ID: 56
- **Smart Contracts**: Solidity ^0.8.20
- **Frontend**: React + shadcn/ui + ethers.js
- **Backend**: PHP / Slim Framework, Go daemons
- **Development**: Foundry, OpenZeppelin v5 libraries
- **RPC**: BNB Smart Chain public and private endpoints

## Supported Networks

- **BNB Smart Chain Mainnet** (Chain ID: 56)
- **BNB Smart Chain Testnet** (Chain ID: 97)

## Contract Addresses

All contracts are deployed and verified on **BNB Smart Chain Mainnet**.

| Contract | Address | Verified |
|----------|---------|----------|
| GoalToken | `0x_GOAL_TOKEN_ADDRESS` | [BscScan](https://bscscan.com/address/0x_GOAL_TOKEN_ADDRESS) |
| BrawlBank | `0x_BRAWL_BANK_ADDRESS` | [BscScan](https://bscscan.com/address/0x_BRAWL_BANK_ADDRESS) |
| BrawlExchange | `0x_BRAWL_EXCHANGE_ADDRESS` | [BscScan](https://bscscan.com/address/0x_BRAWL_EXCHANGE_ADDRESS) |
| BrawlMarketplace | `0x_BRAWL_MARKETPLACE_ADDRESS` | [BscScan](https://bscscan.com/address/0x_BRAWL_MARKETPLACE_ADDRESS) |
| BrawlPreSale | `0x_BRAWL_PRESALE_ADDRESS` | [BscScan](https://bscscan.com/address/0x_BRAWL_PRESALE_ADDRESS) |
| BrawlStadiumKing | `0x_BRAWL_STADIUMKING_ADDRESS` | [BscScan](https://bscscan.com/address/0x_BRAWL_STADIUMKING_ADDRESS) |
| BrawlTreasury | `0x_BRAWL_TREASURY_ADDRESS` | [BscScan](https://bscscan.com/address/0x_BRAWL_TREASURY_ADDRESS) |
| BrawlUnderground | `0x_BRAWL_UNDERGROUND_ADDRESS` | [BscScan](https://bscscan.com/address/0x_BRAWL_UNDERGROUND_ADDRESS) |
| BrawlItemShop | `0x_BRAWL_ITEMSHOP_ADDRESS` | [BscScan](https://bscscan.com/address/0x_BRAWL_ITEMSHOP_ADDRESS) |

## Features

- **Dual-token economy**: $GOAL (governance/premium) and $CASH (in-game currency) connected via BrawlBank at a 1:1.5 conversion rate
- **On-chain player marketplace**: Buy, sell, and trade players with backend-enforced pricing floors and anti-manipulation mechanics
- **Stadium King mode**: King-of-the-hill competitive system with on-chain prize distribution and anti-sniping protection
- **Audited contract suite**: All 9 smart contracts audited for reentrancy, oracle manipulation, signature replay, and access control vulnerabilities
- **Gas-efficient design**: Optimized for BNB Smart Chain low-fee environment, all transactions settle on BSC mainnet

## Architecture

```
Frontend (React + shadcn/ui)
    |
    v
Backend API (PHP / Slim)
    |
    ├── MariaDB 11.8 (game state, player data)
    ├── Go Daemons (training manager, match engine, BSC event listeners)
    └── BNB Smart Chain (token transfers, marketplace, prize settlement)
```

## Development

This repository contains the public smart contract source code for the FutbolBrawl protocol deployed on BNB Smart Chain.

### Build

```bash
forge build
```

### Test

```bash
forge test
```

### Deploy to BSC Mainnet

```bash
forge script script/Deploy.s.sol:DeployFutbolBrawl \
    --rpc-url bsc_mainnet \
    --broadcast \
    --verify \
    --etherscan-api-key $BSCSCAN_API_KEY
```

### Deploy to BSC Testnet

```bash
forge script script/Deploy.s.sol:DeployFutbolBrawl \
    --rpc-url bsc_testnet \
    --broadcast \
    --verify \
    --etherscan-api-key $BSCSCAN_API_KEY
```

## Security

All smart contracts follow OpenZeppelin v5 standards and have undergone security audits covering:

- Reentrancy attack vectors
- Oracle manipulation risks
- Signature replay protection
- Access control validation
- Gas optimization for BSC
- Edge case analysis

Audit findings ranged from medium to low severity. All identified issues have been addressed prior to mainnet deployment on BNB Smart Chain.

## Links

- **Website**: [futbolbrawl.com](https://futbolbrawl.com)
- **App**: [app.futbolbrawl.com](https://app.futbolbrawl.com)
- **Whitepaper**: [docs/whitepaper.pdf](docs/whitepaper.pdf)
- **BscScan**: [View contracts on BscScan](https://bscscan.com)

## License

Proprietary. All rights reserved.
