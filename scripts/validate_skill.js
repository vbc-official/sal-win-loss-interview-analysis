#!/usr/bin/env node
"use strict";

const fs = require("fs");
const path = require("path");

const SKILL_SPEC = {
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
};

function buildTemplate() {
  const tpl = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    tpl[item.field] = "";
  }
  return tpl;
}

function validateInput(payload) {
  const present = [];
  const missing = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const val = payload[item.field];
    if (val === undefined || val === null || String(val).trim() === "") missing.push(item.field);
    else present.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const score = total > 0 ? Math.round((present.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missing.length === 0, readinessPercent: score, presentFields: present, missingFields: missing };
}

function main() {
  const args = process.argv.slice(2);
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const target = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(target, JSON.stringify(buildTemplate(), null, 2) + "\n", "utf8");
    console.log("Created template:", target);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const result = validateInput(JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")));
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  if (args.includes("--checklist")) {
    SKILL_SPEC.checklist.forEach((item, i) => console.log(`${i + 1}. [ ] ${item}`));
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    requiredFields: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (require.main === module) {
  main();
}

module.exports = { SKILL_SPEC, buildTemplate, validateInput };
