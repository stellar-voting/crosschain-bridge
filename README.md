# Cross-Chain Bridge

> A trust-minimized cross-chain bridge for transferring assets between different blockchain networks.

## Overview

**Cross-Chain Bridge** is a Web3 decentralized application built on Ethereum-compatible blockchains. This project leverages smart contracts to provide trustless, transparent, and decentralized functionality.

## Features

- Multi-chain support
- Relayer network
- Merkle proof verification
- Pauser role

## Architecture

```
crosschain-bridge/
├── contracts/           # Solidity smart contracts
│   └── CrossChainBridge.sol
├── frontend/            # Web3 frontend (HTML/JS)
│   └── index.html
├── scripts/             # Deployment & interaction scripts
│   └── deploy.js
├── test/                # Smart contract tests
│   └── CrossChainBridge.test.js
├── .gitignore
├── hardhat.config.js
├── package.json
└── README.md
```

## Tech Stack

| Layer | Technology |
|-------|-----------|
| Smart Contracts | Solidity ^0.8.20 |
| Development Framework | Hardhat |
| Frontend | HTML5, Ethers.js, Web3.js |
| Testing | Chai, Mocha |
| Network | Ethereum / EVM-compatible |

## Installation

```bash
git clone https://github.com/stellar-voting/crosschain-bridge.git
cd crosschain-bridge
npm install
npx hardhat compile
npx hardhat test
```

## Smart Contract

The core contract `CrossChainBridge` is located in `contracts/CrossChainBridge.sol`.

## Deployment

```bash
npx hardhat run scripts/deploy.js --network localhost
npx hardhat run scripts/deploy.js --network goerli
```

## License

MIT License

## Links

- **Organization:** [stellar-voting](https://github.com/stellar-voting)
- **Repository:** [crosschain-bridge](https://github.com/stellar-voting/crosschain-bridge)

---

Built for the decentralized future.
