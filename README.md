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
| GoalToken | `0xE0b32D62DE32f2b003DFcb281b12F0aFb402B6Cb` | [BscScan](https://bscscan.com/address/0xE0b32D62DE32f2b003DFcb281b12F0aFb402B6Cb) |
| BrawlBank | `0x78560cF502E070f0C26b53F6B9e20Be80693ea3a` | [BscScan](https://bscscan.com/address/0x78560cF502E070f0C26b53F6B9e20Be80693ea3a) |
| BrawlExchange | `0x5DEBcfFa0511389581229c28CCD915ACD78E2a08` | [BscScan](https://bscscan.com/address/0x5DEBcfFa0511389581229c28CCD915ACD78E2a08) |
| BrawlMarketplace | `0x992f3e58A03011E24716b83B4DA4e82a265EFdb0` | [BscScan](https://bscscan.com/address/0x992f3e58A03011E24716b83B4DA4e82a265EFdb0) |
| BrawlPreSale | `0x766458E37000C28CE2cc46E2065C790a14Fb41E2` | [BscScan](https://bscscan.com/address/0x766458E37000C28CE2cc46E2065C790a14Fb41E2) |
| BrawlStadiumKing | `0xb3f249ae35d62319c60fD7289DB53cDfb2d644dd` | [BscScan](https://bscscan.com/address/0xb3f249ae35d62319c60fD7289DB53cDfb2d644dd) |
| BrawlTreasury | `0x4FAaCf55043b9927248d7BE661b0bF9f8CEa0150` | [BscScan](https://bscscan.com/address/0x4FAaCf55043b9927248d7BE661b0bF9f8CEa0150) |
| BrawlUnderground | `0xFd905A505065c7a27e42d994D87187e4D3E3e885` | [BscScan](https://bscscan.com/address/0xFd905A505065c7a27e42d994D87187e4D3E3e885) |
| BrawlItemShop | `0x8Ceb69adf2C0d3Bf539E901FAb35e7d410535979` | [BscScan](https://bscscan.com/address/0x8Ceb69adf2C0d3Bf539E901FAb35e7d410535979) |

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
- **Whitepaper**: [docs/FutbolBrawl_Whitepaper_v1.pdf](docs/FutbolBrawl_Whitepaper_v1.pdf)
- **BscScan**: [View contracts on BscScan](https://bscscan.com)

## License

Proprietary. All rights reserved.
