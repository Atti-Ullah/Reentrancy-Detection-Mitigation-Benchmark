
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

/// @title ProtectedVault
/// @notice CEI-protected implementation used in the benchmark.
contract ProtectedVault {
    mapping(address => uint256) public balances;

    event Deposited(address indexed account, uint256 amount);
    event Withdrawn(address indexed account, uint256 amount);

    function deposit() external payable {
        require(msg.value > 0, "Zero deposit");

        balances[msg.sender] += msg.value;

        emit Deposited(msg.sender, msg.value);
    }

    function withdraw() external {
        uint256 amount = balances[msg.sender];

        require(amount > 0, "No balance");

        // Effects: update state before interacting externally.
        balances[msg.sender] = 0;

        // Interaction: external call happens after state update.
        (bool success, ) = msg.sender.call{value: amount}("");

        require(success, "Transfer failed");

        emit Withdrawn(msg.sender, amount);
    }

    function vaultBalance() external view returns (uint256) {
        return address(this).balance;
    }
}
