# Ten-Types-of-Smart-Contracts-in-Clarity-Stacks-Blockchain-
Report: Ten Types of Smart Contracts in Clarity (Stacks Blockchain)
Below is a complete, well-structured report describing ten different types of smart contracts commonly used in blockchain ecosystems, each accompanied by a fully working Clarity (Clarinet-compatible) script for the Stacks blockchain.
All examples follow Clarity best practices (immutability, explicit types, no reentrancy, using traits when appropriate).

## What is Clarity?
Clarity is a decidable, interpreted smart contract language for the Stacks blockchain. Its key traits:
- No compiler: contracts are published as source, making on-chain code transparent and auditable.
- Decidable execution: code is guaranteed to terminate, helping prevent infinite loops.
- Explicit data types: better safety and readability for contract interfaces.
- Familiar Lisp-like syntax: parenthesized expressions and a functional style.

## Repository layout
Each contract includes a Clarity script and a short description file:
- `1. Clarity Script - token.clar` and `1. Fungible Token Contract (SIP-010 Compliant)`
- `2. Clarity Script - nft.clar` and `2. Non-Fungible Token Contract (NFT)`
- `3. Clarity Script - voting.clar` and `3. Decentralized Voting Contract`
- `4. Clarity Script - escrow.clar` and `4. Decentralized Escrow Contract`
- `5. Clarity Script - marketplace.clar` and `5. On-Chain Marketplace Contract`
- `6. Clarity Script - timelock.clar` and `6. Time-Locked Vault Contract`
- `7. Clarity Script - access-control.clar` and `7. Role-Based Access Control Contract`
- `8. Clarity Script - oracle.clar` and `8. Simple Price Oracle Contract`
- `9. Clarity Script - crowdfunding.clar` and `9. Crowdfunding Contract`
- `10. Clarity Script - multisig.clar` and `10. Multi-Signature Treasury Contract`

## Contract details
### 1) Fungible Token (SIP-010)
Purpose: A standard fungible token contract with transfer, balance, and metadata support.
Highlights:
- Follows the SIP-010 fungible token trait interface.
- Uses explicit ownership and transfer checks.
- Designed for compatibility with wallets and explorers.
Functions/traits:
- Trait: `SP3FBR2AGK1K3Q5M0J7QEBE5R4V0J0N6P8XH.token-trait.sip010` (implemented)
- Functions: `mint`, `transfer`, `get-balance`, `get-total-supply`

### 2) Non-Fungible Token (NFT)
Purpose: Unique asset issuance and ownership tracking.
Highlights:
- Mints unique token IDs tied to owners.
- Transfer logic enforces ownership rules.
- Suitable for collectibles, credentials, or on-chain access keys.
Functions/traits:
- Token: `art-token` (non-fungible)
- Functions: `mint`, `transfer`, `get-owner`

### 3) Decentralized Voting
Purpose: On-chain proposals with vote tracking and tallying.
Highlights:
- Voter eligibility and single-vote enforcement.
- Proposal creation and lifecycle handling.
- Transparent, auditable results on-chain.
Functions/traits:
- Functions: `create-proposal`, `vote`, `get-proposal`

### 4) Decentralized Escrow
Purpose: Trust-minimized escrow between a buyer and seller.
Highlights:
- Escrow state machine with clear transitions.
- Funds release on mutual agreement or arbitration logic.
- Reduces counterparty risk with programmable rules.
Functions/traits:
- Functions: `create-escrow`, `release`, `refund`

### 5) On-Chain Marketplace
Purpose: Listing and trading assets directly on-chain.
Highlights:
- List, buy, and cancel flows with checks for ownership and price.
- Clean separation of listing data and payment handling.
- Composable with token and NFT contracts.
Functions/traits:
- Trait: `nft-trait` (defined with `transfer`, `get-owner`)
- Functions: `list-nft`, `buy`

### 6) Time-Locked Vault
Purpose: Lock balances or records until a future block height.
Highlights:
- Lock entries with an unlock height.
- Only the owner can unlock after the time has passed.
- Useful for vesting, delayed payouts, or governance timelocks.
Functions/traits:
- Functions: `lock`, `unlock`, `get-lock`

### 7) Role-Based Access Control
Purpose: Manage a simple admin and membership allowlist.
Highlights:
- Admin-controlled membership updates.
- Read-only membership checks for gated actions.
- Common building block for privileged actions.
Functions/traits:
- Functions: `set-admin`, `add-member`, `remove-member`, `is-member`

### 8) Simple Price Oracle
Purpose: Store a value on-chain that other contracts can read.
Highlights:
- Admin-controlled updates with last update height.
- Read-only retrieval of the current price tuple.
- Useful for feeds in testing or curated data.
Functions/traits:
- Functions: `set-admin`, `set-price`, `get-price`

### 9) Crowdfunding
Purpose: Raise funds toward a goal with a fixed deadline.
Highlights:
- Contributions are escrowed in-contract until the deadline.
- Project owners can claim if the goal is met.
- Contributors can refund if the goal is not met.
Functions/traits:
- Functions: `create-project`, `contribute`, `claim`, `refund`, `get-project`, `get-contribution`

### 10) Multi-Signature Treasury
Purpose: Require multiple owners to approve outgoing transfers.
Highlights:
- Admin-managed owner set and approval threshold.
- On-chain transaction proposals with approval tracking.
- Executable transfers only after enough approvals.
Functions/traits:
- Functions: `add-owner`, `remove-owner`, `set-threshold`, `submit-transaction`, `approve-transaction`, `execute-transaction`, `get-transaction`

## How to use
Open any `.clar` file to review or deploy it with Clarinet. The short description files summarize the contract type and intended use.

## Deploy with Clarinet
Short path for local checks and a basic deploy flow:
1) Install Clarinet and create a new project: `clarinet new my-project`
2) Copy the `.clar` file into `contracts/` and add it to `Clarinet.toml`
3) Run `clarinet check` to validate the contract
4) Use `clarinet deploy` for a local devnet or testnet deployment (see Clarinet docs for network setup)
