// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import {
    OwnableUpgradeable
} from "@openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol";
import {
    Initializable
} from "@openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol";
import {
    UUPSUpgradeable
} from "@openzeppelin/contracts-upgradeable/proxy/utils/UUPSUpgradeable.sol";

/// @title BoxV2
/// @author Aryan Pandey
/// @notice Upgraded UUPS implementation adding write support for the stored value.
/// @dev Keeps storage layout compatible with `BoxV1`.
contract BoxV2 is Initializable, OwnableUpgradeable, UUPSUpgradeable {
    /// @dev Storage slot preserved from V1 to keep upgrade safety.
    uint256 internal value;

    /// @custom:oz-upgrades-unsafe-allow constructor
    constructor() {
        _disableInitializers();
    }

    /// @notice Initializes ownership for the proxy instance.
    /// @dev Must be called once, generally during proxy construction.
    function initialize() public initializer {
        __Ownable_init(msg.sender);
    }

    /// @notice Updates the stored value.
    /// @param newValue The value to persist in proxy storage.
    function setValue(uint256 newValue) public {
        value = newValue;
    }

    /// @notice Returns the currently stored value.
    /// @return Current `value` in proxy storage.
    function getValue() public view returns (uint256) {
        return value;
    }

    /// @notice Returns the implementation version.
    /// @return The semantic version number for this implementation.
    function version() public pure returns (uint256) {
        return 2;
    }

    /// @notice Authorizes an implementation upgrade.
    /// @dev Restricted to the current owner by `onlyOwner`.
    /// @param newImplementation Address of the new implementation contract.
    function _authorizeUpgrade(
        address newImplementation
    ) internal override onlyOwner {}
}
