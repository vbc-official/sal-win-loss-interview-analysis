#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="374"
SKILL_SLUG="sal-win-loss-interview-analysis"
REPO_URL="https://github.com/vbc-official/sal-win-loss-interview-analysis.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Sampled Deal Cohort" "10-20 recent Closed-Won, Closed-Lost, and No-Decision deals (>= median ACV) from the last 60 days."
  printf '  - %s: %s\n' "Neutral Interviewer" "Product Marketing, RevOps, Enablement, or external analyst not tied to the deal commission."
  printf '  - %s: %s\n' "Interview Guide" "20-minute structured question set covering trigger, evaluation, demo, pricing, and final decision."
  printf '  - %s: %s\n' "CRM Deal Records" "Rep-logged loss reasons, competitors listed, and deal cycle length for comparison."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] 20-minute neutral Win-Loss interview guide."
  printf '%s\n' "2. [ ] Balanced sample of 12-20 completed buyer interviews (Won, Lost, No Decision)."
  printf '%s\n' "3. [ ] CRM vs. Buyer-Reality gap analysis."
  printf '%s\n' "4. [ ] Quarterly Win-Loss Executive Readout with assigned GTM and Product action items."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --playbook)
    printf 'Workflow Playbook for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. Select a Balanced Interview Sample"
  printf '   - %s\n' "Pull 5-8 Closed-Won, 5-8 Closed-Lost, and 3-4 No-Decision deals closed within the past 30-60 days."
  printf '   - %s\n' "Target economic buyers or active evaluators rather than peripheral contacts."
  printf '%s\n' "2. Invite Buyers with Neutral Positioning"
  printf '   - %s\n' "Send a short, non-salesy invitation from Product Marketing or Leadership promising zero sales pitching and 20 minutes max."
  printf '   - %s\n' "Offer an optional modest thank-you (e.g., charity donation or gift card where compliant)."
  printf '%s\n' "3. Conduct Structured, Non-Defensive Interviews"
  printf '   - %s\n' "Ask open-ended questions across: Buying Trigger, Shortlist Selection, Demo/Evaluation Experience, Pricing/ROI Perception, and Final Decision Driver."
  printf '   - %s\n' "Probe vague answers ('the price was high') to uncover whether value wasn't proved or packaging didn't fit."
  printf '%s\n' "4. Synthesize Patterns and Compare Against CRM Tags"
  printf '   - %s\n' "Tag verbatim findings across Product Gap, Pricing/Packaging, Sales Execution, Competitive Strength, and Status Quo."
  printf '   - %s\n' "Compare buyer-stated reasons against what reps logged in CRM to expose blind spots."
  printf '%s\n' "5. Deliver Actionable Readout to GTM and Product"
  printf '   - %s\n' "Present top 3-5 high-leverage fixes (e.g., battlecard update, demo flow change, packaging tweak) with anonymized buyer quotes."
  printf '   - %s\n' "Assign owners and track win-rate movement over the subsequent two quarters."
    printf '\nRules & Guardrails:\n'
  printf '  * %s\n' "Neutrality Rule: The deal AE must not attend the Win-Loss interview; assure confidentiality of individual quotes if requested."
  printf '  * %s\n' "Freshness Window: Conduct interviews within 14-60 days of deal close while evaluation details are fresh."
  printf '  * %s\n' "Balanced Sample Rule: At least 35% of interviews must be Closed-Won or No-Decision, not just Competitive Losses."
    ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
