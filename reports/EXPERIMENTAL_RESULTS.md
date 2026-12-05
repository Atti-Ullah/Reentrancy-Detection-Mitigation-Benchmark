# Experimental Results — Reentrancy Detection & Mitigation Benchmark

## 1. Experimental Environment

- Framework: Foundry
- Foundry version: 1.10.1
- Solidity version: 0.8.24 (configured)
- Test framework: forge-std
- Experiment type: Controlled local smart-contract security testing

## 2. Functional Test Results

| Test | Result |
|---|---|
| Vulnerable vault reentrancy exploit | PASS |
| Protected vault reentrancy resistance | PASS |
| Vulnerable vault normal withdrawal | PASS |
| Protected vault normal withdrawal | PASS |
| Zero deposit rejection (vulnerable) | PASS |
| Zero deposit rejection (protected) | PASS |
| Withdrawal without balance (vulnerable) | PASS |
| Withdrawal without balance (protected) | PASS |

**Total: 8 passed, 0 failed, 0 skipped.**

## 3. Gas Measurements

| Contract | Deployment Cost (gas) | Deployment Size (bytes) |
|---|---:|---:|
| VulnerableVault | 213,944 | 772 |
| ProtectedVault | 214,160 | 773 |
| ReentrancyAttacker | 218,777 | 1,020 |

### Function Gas Usage

| Contract | Function | Minimum | Average | Maximum |
|---|---|---:|---:|---:|
| ProtectedVault | deposit | 21,361 | 37,091 | 44,956 |
| ProtectedVault | withdraw | 23,521 | 29,163 | 34,806 |
| VulnerableVault | deposit | 21,361 | 37,091 | 44,956 |
| VulnerableVault | withdraw | 23,521 | 29,163 | 34,805 |
| ReentrancyAttacker | attack | 87,066 | 135,262 | 183,459 |

## 4. Initial Observations

1. The vulnerable implementation was successfully exploited in the controlled test.
2. The CEI-protected implementation resisted the same attack.
3. The protected vault had a deployment cost of 214,160 gas compared with 213,944 gas for the vulnerable vault.
4. The measured deployment-cost difference was 216 gas.
5. These measurements are specific to the recorded Foundry experiment and execution configuration.

## 5. Limitations

- The benchmark currently contains a small number of purpose-built contracts.
- Gas measurements are based on the current test configuration.
- No independent static-analysis evaluation has been completed yet.
- The results do not establish general security or detection accuracy.
- Further experiments are needed to evaluate additional reentrancy patterns.

## 6. Conclusion

The initial controlled experiment demonstrates that the vulnerable withdrawal implementation can be exploited through reentrancy, while the CEI-protected implementation prevents the tested attack.

Further work will expand the benchmark dataset, integrate static-analysis tools, and evaluate detection performance.
