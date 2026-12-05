
# Literature Review

## Research Background

Reentrancy is a smart-contract security issue in which an external call
can transfer control to another contract before the original operation
has completed. If contract state is not updated safely, the external
contract may call back into the original function.

## Key Concepts

### 1. Reentrancy

The benchmark studies a withdrawal function that sends Ether before
clearing the caller's recorded balance.

### 2. Checks-Effects-Interactions

The Checks-Effects-Interactions pattern places validation first,
state updates second, and external interactions last.

The protected vault uses this ordering.

### 3. Static Analysis

Static-analysis tools inspect program code without requiring the
contract to be executed in a live blockchain environment.

This project plans to evaluate Slither findings against manually
reviewed ground-truth labels.

## Initial References

1. Solidity documentation — Security Considerations:
   https://docs.soliditylang.org/en/latest/security-considerations.html

2. Slither documentation:
   https://github.com/crytic/slither

3. Smart Contract Weakness Classification — SWC-107:
   https://swcregistry.io/docs/SWC-107/

## Literature Review Status

This is an initial reference list, not a completed systematic literature
review. Before academic submission, add relevant peer-reviewed papers,
their publication details, research methods, findings, and limitations.
