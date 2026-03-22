// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import {Script} from "forge-std/Script.sol";
import {BoxV1} from "../src/BoxV1.sol";
import {
    ERC1967Proxy
} from "@openzeppelin/contracts/proxy/ERC1967/ERC1967Proxy.sol";

/// @title DeployBox
/// @author Aryan Pandey
/// @notice Deploys BoxV1 and an ERC1967 proxy initialized to it.
contract DeployBox is Script {
    /// @notice Script entrypoint used by Foundry.
    /// @return proxy Address of the deployed ERC1967 proxy.
    function run() external returns (address) {
        address proxy = deployBox();
        return proxy;
    }

    /// @notice Deploys the V1 implementation and proxy with initialize calldata.
    /// @dev Uses `vm.startBroadcast()` so transactions are signed by the configured broadcaster.
    /// @return Address of the deployed proxy contract.
    function deployBox() public returns (address) {
        vm.startBroadcast();
        BoxV1 box = new BoxV1();
        bytes memory initData = abi.encodeCall(BoxV1.initialize, ());
        ERC1967Proxy proxy = new ERC1967Proxy(address(box), initData);
        vm.stopBroadcast();
        return address(proxy);
    }
}
