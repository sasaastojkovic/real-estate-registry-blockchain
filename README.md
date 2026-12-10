# Real Estate Registry (Ethereum Sepolia)

Decentralized system for recording real estate ownership on the Ethereum blockchain. A Solidity smart contract stores properties and their owners, and a simple HTML/JavaScript frontend lets users register properties, look them up and transfer ownership through MetaMask.

> Seminar paper for the course *Blockchain Technologies and Applications* (Blokčejn tehnologije i aplikacije), Information Technology School (ITS), Belgrade, 2026.

## Features

- **Register a property:** store an address/description and area (m²); the caller becomes the owner.
- **View a property:** read ID, address, area and current owner directly from the blockchain (free, no gas).
- **Transfer ownership:** only the current owner can transfer a property to another Ethereum address.
- **Events:** `PropertyRegistered` and `OwnershipTransferred` make every change traceable on the blockchain.

## How it works

### Smart contract (`contracts/RealEstateRegistry.sol`)

Each property is stored in a `Property` struct:

| Field | Description |
|-------|-------------|
| `id` | unique property identifier |
| `addressInfo` | address or text description of the property |
| `area` | area in square meters |
| `owner` | Ethereum address of the current owner |

| Function | Description |
|----------|-------------|
| `registerProperty(string _addressInfo, uint _area)` | creates a new property owned by `msg.sender` and emits `PropertyRegistered` |
| `transferOwnership(uint _propertyId, address _newOwner)` | changes the owner; reverts with `"You are not owner"` if the caller is not the current owner; emits `OwnershipTransferred` |
| `getProperty(uint _propertyId)` | view function returning ID, address, area and owner |
| `propertyCount` / `properties` | public state: total number of properties and the mapping of all properties |

### Frontend (`frontend/index.html`)

A single-page app using [ethers.js](https://docs.ethers.org) v6 to talk to the contract through MetaMask. It has three cards: **Register Property**, **Get Property** and **Transfer Ownership**.

## Deployed contract

- **Network:** Ethereum Sepolia testnet
- **Address:** `0x588A70d974f3cD82F09f7d925a8380e260069084`
- **Explorer:** [View on Sepolia Etherscan](https://sepolia.etherscan.io/address/0x588A70d974f3cD82F09f7d925a8380e260069084)

## How to run the frontend

1. Install the **[MetaMask](https://metamask.io)** browser extension and create a wallet.
2. Switch MetaMask to the **Sepolia** test network (enable "Show test networks" in MetaMask settings).
3. Get free test ETH from a Sepolia faucet. It has no real value and is only used to pay for transaction gas.
4. Open `frontend/index.html` in the browser. If MetaMask does not react when opening the file directly, serve the folder through a local server, for example with the VS Code *Live Server* extension or:
   ```
   cd frontend
   python -m http.server 8000
   ```
   and open `http://localhost:8000`.
5. Click **Connect MetaMask** and confirm the connection.
6. Use the cards to register a property, look it up by ID, or transfer ownership. Every action that changes data asks you to confirm a transaction in MetaMask.

## Deploying your own contract

1. Open [Remix IDE](https://remix.ethereum.org) and create a file with the contents of `contracts/RealEstateRegistry.sol`.
2. Compile it with Solidity `^0.8.20`.
3. In **Deploy & Run Transactions** choose *Injected Provider - MetaMask* (with Sepolia selected) and click **Deploy**.
4. Copy the new contract address into the `contractAddress` constant in `frontend/index.html`.

## Project structure

```
├── contracts/
│   └── RealEstateRegistry.sol   # Solidity smart contract
├── frontend/
│   └── index.html               # HTML/JavaScript frontend (ethers.js + MetaMask)
├── docs/
│   ├── Seminarski.pdf           # seminar paper (in Serbian)
│   └── Blokcejn.pptx            # presentation (in Serbian)
└── README.md
```

## Technologies

- Solidity
- Ethereum (Sepolia testnet)
- MetaMask
- ethers.js
- HTML, JavaScript
- Remix IDE, VS Code

## Limitations and possible improvements

This is a simplified model of a digital land registry. Possible next steps:
- storing more detailed property information,
- role-based access control (for example, only authorized registrars can register properties),
- integration with existing state registry systems.

## Author

Saša Stojković
