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

/// @title BoxV1
/// @author Aryan Pandey
/// @notice Initial implementation for a UUPS-upgradeable storage box.
/// @dev Uses OpenZeppelin upgradeable contracts and disables initializers in the constructor.
contract BoxV1 is Initializable, OwnableUpgradeable, UUPSUpgradeable {
    /// @dev Storage slot preserved across upgrades.
    uint256 internal value;

    /// @custom:oz-upgrades-unsafe-allow constructor
    constructor() {
        _disableInitializers();
    }

    /// @notice Initializes ownership for the proxy instance.
    /// @dev Must be called only once via proxy deployment init data.
    function initialize() public initializer {
        __Ownable_init(msg.sender);
    }

    /// @notice Returns the currently stored value.
    /// @return Current `value` in proxy storage.
    function getValue() public view returns (uint256) {
        return value;
    }

    /// @notice Returns the implementation version.
    /// @return The semantic version number for this implementation.
    function version() public pure returns (uint256) {
        return 1;
    }

    /// @notice Authorizes an implementation upgrade.
    /// @dev Restricted to the current owner by `onlyOwner`.
    /// @param newImplementation Address of the new implementation contract.
    function _authorizeUpgrade(
        address newImplementation
    ) internal override onlyOwner {}
}
