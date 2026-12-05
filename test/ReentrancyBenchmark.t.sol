
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import "forge-std/Test.sol";

import "../src/VulnerableVault.sol";
import "../src/ProtectedVault.sol";
import "../src/ReentrancyAttacker.sol";

contract ReentrancyBenchmarkTest is Test {
    VulnerableVault public vulnerableVault;
    ProtectedVault public protectedVault;

    function setUp() public {
        vulnerableVault = new VulnerableVault();
        protectedVault = new ProtectedVault();
    }

    function testVulnerableVaultCanBeDrained() public {
        // The test contract needs 10 ETH for the victim deposit
        // and 1 ETH to fund the attacker's initial deposit.
        vm.deal(address(this), 11 ether);

        vulnerableVault.deposit{value: 10 ether}();

        ReentrancyAttacker attacker =
            new ReentrancyAttacker(address(vulnerableVault));

        attacker.attack{value: 1 ether}();

        assertEq(address(vulnerableVault).balance, 0 ether);
        assertEq(address(attacker).balance, 11 ether);
        assertEq(attacker.reentryCount(), 11);
    }

    function testProtectedVaultResistsReentrancy() public {
        vm.deal(address(this), 11 ether);

        protectedVault.deposit{value: 10 ether}();

        ReentrancyAttacker attacker =
            new ReentrancyAttacker(address(protectedVault));

        attacker.attack{value: 1 ether}();

        // The attacker's initial 1 ETH is returned.
        assertEq(address(attacker).balance, 1 ether);

        // The victim's 10 ETH remains in the protected vault.
        assertEq(address(protectedVault).balance, 10 ether);

        // The receive function is triggered once; re-entry fails.
        assertEq(attacker.reentryCount(), 1);
    }

    function testVulnerableVaultNormalWithdrawal() public {
        vm.deal(address(this), 2 ether);

        vulnerableVault.deposit{value: 1 ether}();
        vulnerableVault.withdraw();

        assertEq(address(this).balance, 2 ether);
        assertEq(address(vulnerableVault).balance, 0);
    }

    function testProtectedVaultNormalWithdrawal() public {
        vm.deal(address(this), 2 ether);

        protectedVault.deposit{value: 1 ether}();
        protectedVault.withdraw();

        assertEq(address(this).balance, 2 ether);
        assertEq(address(protectedVault).balance, 0);
    }

    function testCannotDepositZeroIntoVulnerableVault() public {
        vm.expectRevert("Zero deposit");
        vulnerableVault.deposit();
    }

    function testCannotDepositZeroIntoProtectedVault() public {
        vm.expectRevert("Zero deposit");
        protectedVault.deposit();
    }

    function testCannotWithdrawWithoutBalanceFromVulnerableVault() public {
        vm.expectRevert("No balance");
        vulnerableVault.withdraw();
    }

    function testCannotWithdrawWithoutBalanceFromProtectedVault() public {
        vm.expectRevert("No balance");
        protectedVault.withdraw();
    }

    receive() external payable {}
}
