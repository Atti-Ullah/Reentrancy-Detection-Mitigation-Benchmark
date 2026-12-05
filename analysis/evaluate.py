
import argparse
import csv
import json
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]

DEFAULT_GROUND_TRUTH = ROOT / "dataset" / "ground_truth.csv"
DEFAULT_PREDICTIONS = ROOT / "reports" / "detections.csv"
DEFAULT_OUTPUT = ROOT / "reports"


def read_csv(path):
    if not path.exists():
        raise FileNotFoundError(f"File not found: {path}")

    with path.open("r", newline="", encoding="utf-8") as file:
        return list(csv.DictReader(file))


def parse_binary(value, field_name, contract_id):
    normalized = str(value).strip().lower()

    if normalized in {"1", "true", "yes", "vulnerable"}:
        return 1

    if normalized in {"0", "false", "no", "safe", "not_vulnerable"}:
        return 0

    raise ValueError(
        f"Invalid {field_name} value for {contract_id}: {value!r}"
    )


def index_rows(rows, id_field, source_name):
    indexed = {}

    for row in rows:
        contract_id = row.get(id_field, "").strip()

        if not contract_id:
            raise ValueError(
                f"Missing {id_field} in {source_name}"
            )

        if contract_id in indexed:
            raise ValueError(
                f"Duplicate contract ID {contract_id} in {source_name}"
            )

        indexed[contract_id] = row

    return indexed


def calculate_metrics(ground_truth, predictions):
    truth_rows = index_rows(
        ground_truth, "contract_id", "ground truth"
    )
    prediction_rows = index_rows(
        predictions, "contract_id", "predictions"
    )

    missing = sorted(set(truth_rows) - set(prediction_rows))
    unknown = sorted(set(prediction_rows) - set(truth_rows))

    if missing:
        raise ValueError(
            f"Missing predictions for: {', '.join(missing)}"
        )

    if unknown:
        raise ValueError(
            f"Unknown contract IDs in predictions: {', '.join(unknown)}"
        )

    tp = fp = tn = fn = 0

    for contract_id, truth_row in truth_rows.items():
        prediction_row = prediction_rows[contract_id]

        actual = parse_binary(
            truth_row["actual_vulnerable"],
            "actual_vulnerable",
            contract_id,
        )

        predicted = parse_binary(
            prediction_row["predicted_vulnerable"],
            "predicted_vulnerable",
            contract_id,
        )

        if actual == 1 and predicted == 1:
            tp += 1
        elif actual == 0 and predicted == 1:
            fp += 1
        elif actual == 0 and predicted == 0:
            tn += 1
        else:
            fn += 1

    total = tp + fp + tn + fn

    accuracy = (tp + tn) / total if total else 0.0
    precision = tp / (tp + fp) if (tp + fp) else 0.0
    recall = tp / (tp + fn) if (tp + fn) else 0.0

    f1 = (
        2 * precision * recall / (precision + recall)
        if (precision + recall)
        else 0.0
    )

    return {
        "sample_count": total,
        "true_positive": tp,
        "false_positive": fp,
        "true_negative": tn,
        "false_negative": fn,
        "accuracy": round(accuracy, 4),
        "precision": round(precision, 4),
        "recall": round(recall, 4),
        "f1_score": round(f1, 4),
    }


def main():
    parser = argparse.ArgumentParser(
        description="Evaluate reentrancy detection results."
    )

    parser.add_argument(
        "--ground-truth",
        type=Path,
        default=DEFAULT_GROUND_TRUTH,
    )
    parser.add_argument(
        "--predictions",
        type=Path,
        default=DEFAULT_PREDICTIONS,
    )
    parser.add_argument(
        "--output-dir",
        type=Path,
        default=DEFAULT_OUTPUT,
    )

    args = parser.parse_args()

    truth = read_csv(args.ground_truth)
    predictions = read_csv(args.predictions)

    metrics = calculate_metrics(truth, predictions)

    args.output_dir.mkdir(parents=True, exist_ok=True)

    json_path = args.output_dir / "metrics.json"
    markdown_path = args.output_dir / "metrics.md"

    with json_path.open("w", encoding="utf-8") as file:
        json.dump(metrics, file, indent=4)

    report = [
        "# Reentrancy Detection Evaluation",
        "",
        f"- Samples evaluated: {metrics['sample_count']}",
        f"- Accuracy: {metrics['accuracy']}",
        f"- Precision: {metrics['precision']}",
        f"- Recall: {metrics['recall']}",
        f"- F1-score: {metrics['f1_score']}",
        "",
        "## Confusion Matrix",
        "",
        "| Metric | Count |",
        "|---|---:|",
        f"| True positives | {metrics['true_positive']} |",
        f"| False positives | {metrics['false_positive']} |",
        f"| True negatives | {metrics['true_negative']} |",
        f"| False negatives | {metrics['false_negative']} |",
        "",
        "> These results depend on the supplied dataset and predictions. "
        "They are not evidence of general tool accuracy.",
    ]

    markdown_path.write_text(
        "\n".join(report) + "\n",
        encoding="utf-8",
    )

    print("Evaluation completed.")
    print(f"JSON report: {json_path}")
    print(f"Markdown report: {markdown_path}")
    print(json.dumps(metrics, indent=4))


if __name__ == "__main__":
    main()
