<#
.SYNOPSIS
PowerShell runner for standalone skill repository sal-win-loss-interview-analysis.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/sal-win-loss-interview-analysis'
)

$ErrorActionPreference = 'Stop'
$SkillId = '374'
$SkillSlug = 'sal-win-loss-interview-analysis'
$RepoUrl = 'https://github.com/vbc-official/sal-win-loss-interview-analysis.git'

$RequiredInputs = @(
    @{ Field = 'Sampled Deal Cohort'; Detail = '10-20 recent Closed-Won, Closed-Lost, and No-Decision deals (>= median ACV) from the last 60 days.' },
    @{ Field = 'Neutral Interviewer'; Detail = 'Product Marketing, RevOps, Enablement, or external analyst not tied to the deal commission.' },
    @{ Field = 'Interview Guide'; Detail = '20-minute structured question set covering trigger, evaluation, demo, pricing, and final decision.' },
    @{ Field = 'CRM Deal Records'; Detail = 'Rep-logged loss reasons, competitors listed, and deal cycle length for comparison.' }
)
$Checklist = @(
    '20-minute neutral Win-Loss interview guide.',
    'Balanced sample of 12-20 completed buyer interviews (Won, Lost, No Decision).',
    'CRM vs. Buyer-Reality gap analysis.',
    'Quarterly Win-Loss Executive Readout with assigned GTM and Product action items.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Conducting Unbiased Win-Loss Buyer Interviews to Improve Win Rates'
            Category = 'Sales, CRM & Customer Success'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
