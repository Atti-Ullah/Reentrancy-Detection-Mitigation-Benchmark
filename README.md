
# Reentrancy Detection & Mitigation Benchmark

A reproducible Solidity security research project comparing a deliberately
vulnerable ETH vault with a Checks-Effects-Interactions (CEI)-protected
implementation.

The project uses Foundry to test reentrancy behavior and Python to evaluate
static-analysis predictions against manually reviewed ground-truth labels.

## Research Question

How effectively can static-analysis tools identify reentrancy vulnerabilities
in Solidity smart contracts, and how do mitigation techniques affect
vulnerability detection results?

## Project Objectives

- Implement controlled vulnerable and protected Solidity contracts.
- Demonstrate reentrancy through a controlled attacker contract.
- Verify exploit and mitigation behavior using Foundry.
- Establish a labelled benchmark dataset.
- Evaluate static-analysis findings using Python.
- Report accuracy, precision, recall, and F1-score.

## Technology Stack

| Technology | Purpose |
|---|---|
| Solidity | Smart-contract implementation |
| Foundry | Compilation and testing |
| Slither | Planned static analysis |
| Python | Evaluation and reporting |
| Git/GitHub | Version control and reproducibility |

## Project Structure

```text
src/          Solidity contracts
test/         Foundry test suite
script/       Deployment script
analysis/     Python evaluation
dataset/      Contract descriptions and ground truth
research/     Research documentation
reports/      Experiment outputs
```

## Requirements

- Foundry
- Git
- Python 3.10 or newer

## Installation

Clone the repository:

```bash
git clone https://github.com/Atti-Ullah/Reentrancy-Detection-Mitigation-Benchmark.git

cd Reentrancy-Detection-Mitigation-Benchmark
```

Install Foundry's test library:

```bash
forge install foundry-rs/forge-std --no-commit
```

## Build

```bash
forge build
```

## Run Tests

```bash
forge test -vvv
```

## Format Solidity

```bash
forge fmt
```

## Run Python Evaluation

After creating `reports/detections.csv` with actual tool predictions:

```bash
python analysis/evaluate.py
```

The evaluation script generates:

- `reports/metrics.json`
- `reports/metrics.md`

## Security Notice

The vulnerable contract is intentionally insecure and exists only for
controlled local research and education.

Do not deploy it with real funds.

## Research Integrity

This repository distinguishes:

- Manually established ground-truth labels
- Actual static-analysis findings
- Experimentally observed test behavior
- Calculated evaluation metrics

No detection accuracy or benchmark performance claim should be made until
the experiment has been run and its results independently checked.

## Current Status

Initial controlled benchmark implementation.

Future work includes expanding the dataset, integrating Slither, comparing
additional tools, and completing the research evaluation.

## Author

Atti Ullah

GitHub: https://github.com/Atti-Ullah



## Experimental Results

Initial Foundry benchmark:

- 8 tests passed
- 0 tests failed
- Vulnerable implementation successfully exploited
- CEI-protected implementation resisted the tested attack

Gas measurements and experimental observations:

[View Experimental Results](reports/EXPERIMENTAL_RESULTS.md)

These results apply to the initial controlled benchmark and are not
generalized security or detection-accuracy claims.
