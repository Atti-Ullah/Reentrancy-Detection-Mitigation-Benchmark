
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

/// @title VulnerableVault
/// @notice Deliberately vulnerable contract for reentrancy research.
/// @dev Do not deploy this contract with real funds.
contract VulnerableVault {
    mapping(address => uint256) public balances;

    event Deposited(address indexed account, uint256 amount);
    event Withdrawn(address indexed account, uint256 amount);

    function deposit() external payable {
        require(msg.value > 0, "Zero deposit");

        balances[msg.sender] += msg.value;

        emit Deposited(msg.sender, msg.value);
    }

    /// @notice Deliberately vulnerable: sends ETH before clearing the balance.
    function withdraw() external {
        uint256 amount = balances[msg.sender];

        require(amount > 0, "No balance");

        // Vulnerability: external call occurs before state update.
        (bool success, ) = msg.sender.call{value: amount}("");

        require(success, "Transfer failed");

        // The attacker can re-enter before this line executes.
        balances[msg.sender] = 0;

        emit Withdrawn(msg.sender, amount);
    }

    function vaultBalance() external view returns (uint256) {
        return address(this).balance;
    }
}
