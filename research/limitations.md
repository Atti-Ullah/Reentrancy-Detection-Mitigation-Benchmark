
# Limitations

## Current Limitations

1. The initial dataset contains only two vault targets and one attacker fixture.
2. The contracts represent a simplified reentrancy scenario.
3. The benchmark does not cover cross-function or read-only reentrancy.
4. Static-analysis findings require manual interpretation.
5. Results from a small dataset cannot establish general tool accuracy.
6. A passing Foundry test suite does not prove the absence of all vulnerabilities.
7. The current Python evaluator expects manually prepared prediction records.

## Future Improvements

- Add more vulnerable and protected contract samples.
- Include different reentrancy patterns.
- Compare multiple static-analysis tools.
- Add automated extraction and normalization of tool findings.
- Record tool versions and exact execution settings.
- Add independent review of ground-truth labels.
- Evaluate false positives and false negatives across a larger dataset.
