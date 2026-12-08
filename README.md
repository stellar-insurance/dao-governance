# DAO Governance

> A comprehensive DAO governance framework with proposal creation, voting, and on-chain execution.

## Overview

**DAO Governance** is a Web3 decentralized application built on Ethereum-compatible blockchains. This project leverages smart contracts to provide trustless, transparent, and decentralized functionality.

## Features

- Proposal lifecycle
- Quadratic voting
- Timelock execution
- Delegated voting

## Architecture

```
dao-governance/
├── contracts/           # Solidity smart contracts
│   └── GovernanceDAO.sol
├── frontend/            # Web3 frontend (HTML/JS)
│   └── index.html
├── scripts/             # Deployment & interaction scripts
│   └── deploy.js
├── test/                # Smart contract tests
│   └── GovernanceDAO.test.js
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
git clone https://github.com/stellar-insurance/dao-governance.git
cd dao-governance
npm install
npx hardhat compile
npx hardhat test
```

## Smart Contract

The core contract `GovernanceDAO` is located in `contracts/GovernanceDAO.sol`.

## Deployment

```bash
npx hardhat run scripts/deploy.js --network localhost
npx hardhat run scripts/deploy.js --network goerli
```

## License

MIT License

## Links

- **Organization:** [stellar-insurance](https://github.com/stellar-insurance)
- **Repository:** [dao-governance](https://github.com/stellar-insurance/dao-governance)

---

Built for the decentralized future.
