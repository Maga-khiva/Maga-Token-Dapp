# 💎 MagaToken DApp — Full-Stack Web3 Monorepo

The MagaToken DApp is a complete, production-ready decentralized application built using a **monorepo structure**. It combines the user-facing interface, an optional dedicated API layer, and core Ethereum smart contracts for seamless, token-based interactions.

It features secure wallet connection (MetaMask) and an intuitive UI for viewing token balances and interacting with the blockchain.

-----

## 📂 Project Structure

This repository is organized into three distinct, independent components:

```
MagaToken-DApp/

├── frontend/         # 💻 React DApp Interface (Deployment: Netlify)
│   ├── src/          # Components, Hooks, and DApp logic
│   └── package.json
│
├── backend/          # ⚙️ Node.js/Express API Layer (Deployment: Render/Railway)
│   ├── src/          # Server entry point, routes, and services
│   └── package.json
│
├── smart-contracts/  # 🔗 Solidity Contracts (Deployment: Hardhat)
│   ├── contracts/    # All .sol files (Token logic)
│   └── package.json
│
└── README.md         # (You are here)
```

-----

## 🚀 Frontend (React Client)

The user interface for the DApp, focused on a clean UX and secure Web3 interactions.

### Tech Stack

  * **React** (Create React App/Vite)
  * **TailwindCSS** (Styling Framework)
  * **Ethers.js** (Wallet connection & contract interaction)

### Running Locally

1.  Navigate to the frontend directory:
    ```bash
    cd frontend
    ```
2.  Install dependencies and start the application:
    ```bash
    npm install
    npm start
    ```
    The DApp will be accessible at: **`http://localhost:3000`**

### Netlify Deployment

For automatic continuous deployment, connect this repository to Netlify using the following settings:

| Setting | Value |
| :--- | :--- |
| **Base directory** | `frontend` |
| **Build command** | `npm run build` |
| **Publish directory** | `build` (or `dist` for Vite) |

-----

## ⚙️ Backend (Node.js API)

An optional, centralized API layer for serving analytics, handling complex off-chain tasks, or managing user data.

### Tech Stack

  * **Node.js** & **Express.js**
  * `dotenv` & `cors`
  * **Ethers.js** (Optional: for server-side blockchain reads)

### Running Locally

1.  Navigate to the backend directory:
    ```bash
    cd backend
    ```
2.  Install dependencies and start the server:
    ```bash
    npm install
    npm run dev
    ```
    The server will be running on: **`http://localhost:5000`**

> **Note:** Use the local `.env` file within the `backend/` directory to securely store private keys, API URLs, and RPC endpoints.

-----

## 🔗 Smart Contracts (Solidity)

The foundation of the DApp, containing the MagaToken logic and deployment scripts.

### Build and Deployment

1.  Navigate to the smart contracts directory:
    ```bash
    cd smart-contracts
    ```
2.  Install dependencies and compile:
    ```bash
    npm install
    npx hardhat compile
    ```
3.  Deploy to a test network (e.g., Sepolia):
    ```bash
    npx hardhat run scripts/deploy.js --network sepolia
    ```

> **Integration:** Save your deployed contract address and ABI into `frontend/src/contracts/` for the React application to interact with the blockchain.

-----

## ✨ Key Features

  * ✅ **Wallet Management:** Connect and disconnect using MetaMask.
  * ✅ **Token Display:** View connected wallet's ETH and MagaToken balances.
  * ✅ **Modular Design:** Built with React hooks and components for easy scaling.
  * ✅ **Centralized Codebase:** Efficient monorepo structure for centralized version control.

## 🧑‍💻 Author

## Maga — Blockchain Developer 

GitHub: [@Maga-khiva](https://www.google.com/search?q=https://github.com/Maga-khiva)

## 📜 License

This project is open-sourced under the **MIT License**.

-----