# Foundry UUPS Upgrade Demo

Minimal Foundry project showing how to deploy and upgrade a UUPS proxy using OpenZeppelin upgradeable contracts.

## What This Project Demonstrates

- Deploying an implementation contract (`BoxV1`) plus `ERC1967Proxy`.
- Initializing ownership through proxy constructor calldata.
- Upgrading the proxy to `BoxV2` with `upgradeToAndCall`.
- Verifying behavior before and after upgrade through Foundry tests.

## Tech Stack

- Foundry (`forge`, `cast`, `anvil`)
- Solidity `^0.8.19`
- OpenZeppelin Contracts + OpenZeppelin Upgradeable Contracts
- foundry-devops helper for latest deployment lookup in scripts

## Project Layout

- `src/BoxV1.sol`: Initial UUPS implementation.
- `src/BoxV2.sol`: Upgraded implementation with `setValue`.
- `script/DeployBox.s.sol`: Deploys `BoxV1` and proxy.
- `script/UpgradeBox.s.sol`: Deploys `BoxV2` and upgrades proxy.
- `test/DeployAndUpgradeTest.t.sol`: End-to-end deployment/upgrade tests.

## Prerequisites

1. Install Foundry:

```bash
curl -L https://foundry.paradigm.xyz | bash
foundryup
```

2. Verify tools:

```bash
forge --version
cast --version
anvil --version
```

## Install Dependencies

This repository already includes dependencies under `lib/`. If you ever need to refresh them:

```bash
forge install
```

## Build, Test, and Format

```bash
forge build
forge test -vv
forge fmt
```

Optional gas report:

```bash
forge test --gas-report
```

## Local Deploy and Upgrade Walkthrough

1. Start a local chain:

```bash
anvil
```

2. In another terminal, export environment variables:

```bash
export PRIVATE_KEY=<anvil_private_key>
export RPC_URL=http://127.0.0.1:8545
```

3. Deploy `BoxV1` + proxy:

```bash
forge script script/DeployBox.s.sol:DeployBox \
	--rpc-url $RPC_URL \
	--private-key $PRIVATE_KEY \
	--broadcast
```

4. Upgrade proxy to `BoxV2`:

```bash
forge script script/UpgradeBox.s.sol:UpgradeBox \
	--rpc-url $RPC_URL \
	--private-key $PRIVATE_KEY \
	--broadcast
```

## Verify Behavior with Tests

The included test suite checks:

- V1 proxy reports version `1`.
- V2 function calls revert before upgrade.
- Upgrade succeeds and V2 logic (`setValue`) works after upgrade.

Run:

```bash
forge test -vv
```

## Notes on Upgrade Safety

- Keep storage layout compatible between versions.
- Do not reorder/remove existing state variables.
- Restrict upgrade authorization (`onlyOwner` in `_authorizeUpgrade`).
- Keep constructors disabled for upgradeable implementations.

## Useful Commands

```bash
forge clean
forge snapshot
cast --help
```

## References

- Foundry Book: https://book.getfoundry.sh/
- OpenZeppelin Upgrades Guide: https://docs.openzeppelin.com/upgrades
