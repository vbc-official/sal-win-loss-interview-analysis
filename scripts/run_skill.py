#!/usr/bin/env python3
"""Python runner and input validator for sal-win-loss-interview-analysis."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "374",
  "slug": "sal-win-loss-interview-analysis",
  "title": "Conducting Unbiased Win-Loss Buyer Interviews to Improve Win Rates",
  "description": "Runs objective, third-party-style Win-Loss buyer interviews and synthesizes root causes across product, pricing, sales execution, and competition to raise win rates.",
  "category": "Sales, CRM & Customer Success",
  "language": "en",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Sampled Deal Cohort",
      "detail": "10-20 recent Closed-Won, Closed-Lost, and No-Decision deals (>= median ACV) from the last 60 days."
    },
    {
      "field": "Neutral Interviewer",
      "detail": "Product Marketing, RevOps, Enablement, or external analyst not tied to the deal commission."
    },
    {
      "field": "Interview Guide",
      "detail": "20-minute structured question set covering trigger, evaluation, demo, pricing, and final decision."
    },
    {
      "field": "CRM Deal Records",
      "detail": "Rep-logged loss reasons, competitors listed, and deal cycle length for comparison."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Select a Balanced Interview Sample",
      "actions": [
        "Pull 5-8 Closed-Won, 5-8 Closed-Lost, and 3-4 No-Decision deals closed within the past 30-60 days.",
        "Target economic buyers or active evaluators rather than peripheral contacts."
      ]
    },
    {
      "stepTitle": "Invite Buyers with Neutral Positioning",
      "actions": [
        "Send a short, non-salesy invitation from Product Marketing or Leadership promising zero sales pitching and 20 minutes max.",
        "Offer an optional modest thank-you (e.g., charity donation or gift card where compliant)."
      ]
    },
    {
      "stepTitle": "Conduct Structured, Non-Defensive Interviews",
      "actions": [
        "Ask open-ended questions across: Buying Trigger, Shortlist Selection, Demo/Evaluation Experience, Pricing/ROI Perception, and Final Decision Driver.",
        "Probe vague answers ('the price was high') to uncover whether value wasn't proved or packaging didn't fit."
      ]
    },
    {
      "stepTitle": "Synthesize Patterns and Compare Against CRM Tags",
      "actions": [
        "Tag verbatim findings across Product Gap, Pricing/Packaging, Sales Execution, Competitive Strength, and Status Quo.",
        "Compare buyer-stated reasons against what reps logged in CRM to expose blind spots."
      ]
    },
    {
      "stepTitle": "Deliver Actionable Readout to GTM and Product",
      "actions": [
        "Present top 3-5 high-leverage fixes (e.g., battlecard update, demo flow change, packaging tweak) with anonymized buyer quotes.",
        "Assign owners and track win-rate movement over the subsequent two quarters."
      ]
    }
  ],
  "rules": [
    "Neutrality Rule: The deal AE must not attend the Win-Loss interview; assure confidentiality of individual quotes if requested.",
    "Freshness Window: Conduct interviews within 14-60 days of deal close while evaluation details are fresh.",
    "Balanced Sample Rule: At least 35% of interviews must be Closed-Won or No-Decision, not just Competitive Losses."
  ],
  "pitfalls": [
    "Trusting CRM 'Closed-Lost: Price' dropdowns, which reps select 60% of the time as a default catch-all.",
    "Having the AE call the lost prospect, resulting in polite brush-offs instead of honest feedback.",
    "Collecting interview transcripts without synthesizing concrete owner-assigned actions for Sales and Product."
  ],
  "checklist": [
    "20-minute neutral Win-Loss interview guide.",
    "Balanced sample of 12-20 completed buyer interviews (Won, Lost, No Decision).",
    "CRM vs. Buyer-Reality gap analysis.",
    "Quarterly Win-Loss Executive Readout with assigned GTM and Product action items."
  ]
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
