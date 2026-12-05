
# Research Question

## Title

Reentrancy Detection and Mitigation Benchmark for Solidity Smart Contracts

## Main Research Question

How effectively can static-analysis tools identify reentrancy vulnerabilities
in Solidity smart contracts, and how do secure coding practices affect the
presence of those vulnerabilities?

## Sub-Questions

1. Can static-analysis tools distinguish a vulnerable withdrawal pattern
   from a CEI-protected implementation?
2. Which reentrancy-related findings are reported by the selected tools?
3. Do the findings agree with the experimentally established ground truth?
4. How does the vulnerable implementation behave compared with the
   protected implementation under the same attack?
5. What limitations affect the reliability of the benchmark?

## Objectives

- Develop controlled vulnerable and protected Solidity contracts.
- Demonstrate reentrancy behavior through Foundry tests.
- Establish manually reviewed ground-truth labels.
- Run static-analysis tools against the benchmark samples.
- Measure precision, recall, F1-score, and accuracy.
- Document experimental results and limitations.

## Scope

This initial benchmark focuses on a simple ETH vault and a reentrancy
vulnerability caused by an external call before a state update.

It does not claim to detect every form of reentrancy or replace a
professional smart-contract audit.
