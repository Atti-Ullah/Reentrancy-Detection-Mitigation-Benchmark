
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import "forge-std/Script.sol";

import "../src/VulnerableVault.sol";
import "../src/ProtectedVault.sol";

contract DeployBenchmark is Script {
    function run()
        external
        returns (
            VulnerableVault vulnerableVault,
            ProtectedVault protectedVault
        )
    {
        vm.startBroadcast();

        vulnerableVault = new VulnerableVault();
        protectedVault = new ProtectedVault();

        vm.stopBroadcast();
    }
}
