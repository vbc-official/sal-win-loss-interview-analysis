# Conducting Unbiased Win-Loss Buyer Interviews to Improve Win Rates (Phỏng vấn Win-Loss khách quan giúp nâng cao tỷ lệ chốt đơn)

> **Category / Danh mục:** Sales, CRM & Customer Success | **Repository:** `vbc-official/sal-win-loss-interview-analysis` | **License:** MIT

- **EN:** Runs objective, third-party-style Win-Loss buyer interviews and synthesizes root causes across product, pricing, sales execution, and competition to raise win rates.
- **VI:** **Phỏng vấn Win-Loss khách quan giúp nâng cao tỷ lệ chốt đơn** - Thực hiện phỏng vấn người mua thắng-thua theo góc nhìn độc lập và tổng hợp nguyên nhân gốc rễ về sản phẩm, giá cả, thực thi bán hàng và đối thủ để cải thiện tỷ lệ thắng.

---

## 1. Overview & Core Capabilities / Tổng quan & Chức năng

This bilingual SEO skill equips AI agents and practitioners with a complete, repeatable execution workflow for **Conducting Unbiased Win-Loss Buyer Interviews to Improve Win Rates** (**Phỏng vấn Win-Loss khách quan giúp nâng cao tỷ lệ chốt đơn**):
1. **Input Schema Enforcement / Kiểm tra đầu vào:** Validates 4 required input fields before execution begins.
2. **Structured 5-Step Workflow / Quy trình 5 bước chuẩn:** Guides execution from discovery and standards checks through final deliverable generation.
3. **Guardrails & Quality Gate / Kiểm soát chất lượng:** Enforces domain rules, highlights common failure modes, and provides a 4-item verification checklist.

## 2. When to Use & Sample Prompts / Khi nào sử dụng & Câu lệnh mẫu

- Investigating why win rates dropped, why 'No Decision' rates spiked, or why a key competitor is winning.
- Validating whether CRM Closed-Lost reason codes reflect real buyer motivations or rep assumptions.
- Gathering unfiltered buyer feedback after major competitive wins and losses each quarter.

**Sample Prompts (EN / VI):**
- *"Use `sal-win-loss-interview-analysis` to execute Conducting Unbiased Win-Loss Buyer Interviews to Improve Win Rates for my current project."*
- *"Áp dụng skill `sal-win-loss-interview-analysis` (Phỏng vấn Win-Loss khách quan giúp nâng cao tỷ lệ chốt đơn) cho dự án hiện tại và xuất checklist nghiệm thu."*
- *"Generate the required input template and verification checklist for Conducting Unbiased Win-Loss Buyer Interviews to Improve Win Rates."*

## 3. Core Principles & Standards / Nguyên tắc & Tiêu chuẩn

- Never let the deal-owning AE conduct the Win-Loss interview; buyers will be polite rather than candid.
- Interview both Closed-Won and Closed-Lost buyers (plus No-Decision deals) to avoid survivorship bias.
- Focus on the buyer's decision journey and criteria, not just asking 'why did we lose?'

## 4. Required Inputs / Dữ liệu đầu vào

| Input Field | Requirement & Format |
| :--- | :--- |
| **Sampled Deal Cohort** | 10-20 recent Closed-Won, Closed-Lost, and No-Decision deals (>= median ACV) from the last 60 days. |
| **Neutral Interviewer** | Product Marketing, RevOps, Enablement, or external analyst not tied to the deal commission. |
| **Interview Guide** | 20-minute structured question set covering trigger, evaluation, demo, pricing, and final decision. |
| **CRM Deal Records** | Rep-logged loss reasons, competitors listed, and deal cycle length for comparison. |

**Sample JSON Payload (`input.json`):**
```json
{
  "Sampled Deal Cohort": "<10-20 recent Closed-Won, Closed-Lost, and No-Dec>",
  "Neutral Interviewer": "<Product Marketing, RevOps, Enablement, or extern>",
  "Interview Guide": "<20-minute structured question set covering trigg>",
  "CRM Deal Records": "<Rep-logged loss reasons, competitors listed, and>"
}
```

## 5. Step-by-Step Workflow / Quy trình thực hiện từng bước

### Step 1: Select a Balanced Interview Sample
  - Pull 5-8 Closed-Won, 5-8 Closed-Lost, and 3-4 No-Decision deals closed within the past 30-60 days.
  - Target economic buyers or active evaluators rather than peripheral contacts.

### Step 2: Invite Buyers with Neutral Positioning
  - Send a short, non-salesy invitation from Product Marketing or Leadership promising zero sales pitching and 20 minutes max.
  - Offer an optional modest thank-you (e.g., charity donation or gift card where compliant).

### Step 3: Conduct Structured, Non-Defensive Interviews
  - Ask open-ended questions across: Buying Trigger, Shortlist Selection, Demo/Evaluation Experience, Pricing/ROI Perception, and Final Decision Driver.
  - Probe vague answers ('the price was high') to uncover whether value wasn't proved or packaging didn't fit.

### Step 4: Synthesize Patterns and Compare Against CRM Tags
  - Tag verbatim findings across Product Gap, Pricing/Packaging, Sales Execution, Competitive Strength, and Status Quo.
  - Compare buyer-stated reasons against what reps logged in CRM to expose blind spots.

### Step 5: Deliver Actionable Readout to GTM and Product
  - Present top 3-5 high-leverage fixes (e.g., battlecard update, demo flow change, packaging tweak) with anonymized buyer quotes.
  - Assign owners and track win-rate movement over the subsequent two quarters.

## 6. Rules, Formulas & Guardrails / Quy tắc & Định mức kiểm soát

- Neutrality Rule: The deal AE must not attend the Win-Loss interview; assure confidentiality of individual quotes if requested.
- Freshness Window: Conduct interviews within 14-60 days of deal close while evaluation details are fresh.
- Balanced Sample Rule: At least 35% of interviews must be Closed-Won or No-Decision, not just Competitive Losses.

## 7. Common Pitfalls & Verification Checklist / Lỗi thường gặp & Checklist nghiệm thu

### Common Pitfalls to Avoid
- [!] Trusting CRM 'Closed-Lost: Price' dropdowns, which reps select 60% of the time as a default catch-all.
- [!] Having the AE call the lost prospect, resulting in polite brush-offs instead of honest feedback.
- [!] Collecting interview transcripts without synthesizing concrete owner-assigned actions for Sales and Product.

### Verification Checklist
- [ ] 20-minute neutral Win-Loss interview guide.
- [ ] Balanced sample of 12-20 completed buyer interviews (Won, Lost, No Decision).
- [ ] CRM vs. Buyer-Reality gap analysis.
- [ ] Quarterly Win-Loss Executive Readout with assigned GTM and Product action items.

## 8. Installation & Repository Layout / Hướng dẫn Cài đặt & Cấu trúc Kho

### Quick Install / Cài đặt nhanh
```bash
git clone https://github.com/vbc-official/sal-win-loss-interview-analysis.git
```

- **Antigravity Plugin:** Copy this repository into `%USERPROFILE%\.gemini\config\plugins\sal-win-loss-interview-analysis` (Windows) or `~/.gemini/config/plugins/sal-win-loss-interview-analysis` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** Copy `skills/sal-win-loss-interview-analysis/` into `.agents/skills/sal-win-loss-interview-analysis` or `.claude/skills/sal-win-loss-interview-analysis`.

### Repository Layout / Cấu trúc tệp
```text
sal-win-loss-interview-analysis/
├── SKILL.md                              # Bilingual EN/VI agent instruction specification
├── skills/sal-win-loss-interview-analysis/SKILL.md         # Plugin-compatible skill path
├── plugin.json                           # Antigravity plugin manifest
├── README.md                             # Bilingual EN/VI user & SEO guide
└── assets/icon.svg
```

## License / Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
