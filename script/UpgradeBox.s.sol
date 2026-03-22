// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import {Script} from "forge-std/Script.sol";
import {BoxV1} from "../src/BoxV1.sol";
import {BoxV2} from "../src/BoxV2.sol";
import {DevOpsTools} from "lib/foundry-devops/src/DevOpsTools.sol";

/// @title UpgradeBox
/// @author Aryan Pandey
/// @notice Deploys a new BoxV2 implementation and upgrades the latest deployed proxy.
contract UpgradeBox is Script {
    /// @notice Script entrypoint used by Foundry.
    /// @dev Resolves the latest `ERC1967Proxy` deployment from broadcast artifacts.
    /// @return proxy Address of the upgraded proxy.
    function run() external returns (address) {
        address mostRecentlyDeployedProxy = DevOpsTools
            .get_most_recent_deployment("ERC1967Proxy", block.chainid);

        vm.startBroadcast();
        BoxV2 newBox = new BoxV2();
        vm.stopBroadcast();
        address proxy = upgradeBox(mostRecentlyDeployedProxy, address(newBox));
        return proxy;
    }

    /// @notice Upgrades a proxy to a new Box implementation.
    /// @param proxyAddress Address of the ERC1967 proxy to upgrade.
    /// @param newBox Address of the new implementation (BoxV2).
    /// @return Address of the upgraded proxy.
    function upgradeBox(
        address proxyAddress,
        address newBox
    ) public returns (address) {
        vm.startBroadcast();
        BoxV1 proxy = BoxV1(payable(proxyAddress));
        proxy.upgradeToAndCall(address(newBox), "");
        vm.stopBroadcast();
        return address(proxy);
    }
}
