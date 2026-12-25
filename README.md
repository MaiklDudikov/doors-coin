# Doors Coin (DOOR)

An independent, fixed-supply ERC-20 on Base for transfers among friends. [Website](https://doors-coin.amicableguppy16.chatgpt.site/) · [Verified source](https://basescan.org/address/0x996A060A5531fF8Fa1bdECDD056B1Eb716A51C0a#code)

## Contract

- Base mainnet, chain ID 8453
- Token `0x996A060A5531fF8Fa1bdECDD056B1Eb716A51C0a`
- Deployer and constructor recipient `0x471a4079d98effbd2febc0a1fcf8306fb7c7751c`
- [Deployment transaction](https://basescan.org/tx/0x571a37bd5f6078bb8045c4a96c28eb9574433953a58626a16a3a0fc26ade93c6)
- Supply of 1,000,000 DOOR with 18 decimals. The constructor issued the entire supply to the recipient. There is no post-deployment mint function.

## Reproduce the build

Use Solidity 0.8.34+commit.80d5c536. The Standard JSON input includes all six original source units, including the imported OpenZeppelin Contracts 5.7.0 files. The settings specify Cancun, the optimizer with 200 runs and the default non-IR pipeline. Paths, line endings and metadata affect byte-for-byte reproduction. The Solidity files in this repository mirror the exact contents in the JSON file.

With Node.js and npm installed, run the following from the repository root. The first command downloads the compiler. The comparison runs locally without a wallet or private keys.

```sh
npm install --ignore-scripts --no-save --no-package-lock solc@0.8.34
node verify.cjs
```

The check compares the recompiled runtime including metadata to `evidence/runtime.hex`, recorded from eth_getCode at Base block 75009751. It also compares the creation bytecode plus the ABI-encoded recipient to the deployment transaction input. To independently check the references, compare the hex files against eth_getCode for the contract and the input field returned by eth_getTransactionByHash for the deployment. Reproduction verifies correspondence of the source and bytecode. It does not assess security.

- Runtime Keccak-256 `0x8142ab7958294fd316258420e2592f3633856d76676a5150efe5c3fad235185a`
- Creation input Keccak-256 `0xf5b7cb8cb0d0e1977fe1d7d8a56a4cc43f75409643c670c2a6b4865b05a9380d`

## Liquidity and concentration

The [initial liquidity transaction](https://basescan.org/tx/0xa193f3c89c92de97a85d053b3ffc1e21f73275df61314cbd6e7b5808fe8209a2) supplied 500,000 DOOR and 60 USDC to the [Uniswap V2 pair](https://basescan.org/address/0x9e4729762bf03bdee27187e505467c004373aa04). At Base block 75009751, the deployer held about 50.52% of DOOR directly, and the pair held about 47.11%. The deployer held 5,477,225,575,050,661 of the 5,477,225,575,051,661 raw LP units. The other 1,000 raw units are protocol minimum liquidity. The deployer can withdraw their liquidity. Low liquidity can cause large price changes.

## Licensing

The Solidity files declare SPDX license identifiers. See LICENSE-OpenZeppelin.txt for the license of the bundled dependencies.
