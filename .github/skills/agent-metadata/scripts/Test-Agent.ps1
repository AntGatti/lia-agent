#requires -Version 7.0
[CmdletBinding()]
param(
    [string]$InstructionsPath = (Join-Path $PSScriptRoot '..\..\..\..\agents\<agent-name>\<agent-name>.instructions.md'),
    [string]$AgentPath = (Join-Path $PSScriptRoot '..\..\..\..\agents\<agent-name>\agent.json')
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

if (-not (Test-Path -LiteralPath $InstructionsPath -PathType Leaf)) {
    throw "Agent instructions are missing: $InstructionsPath. Define approved agent behavior before synchronizing metadata or committing."
}

$instructions = [System.IO.File]::ReadAllText((Resolve-Path -LiteralPath $InstructionsPath).Path)
if ([string]::IsNullOrWhiteSpace($instructions)) {
    throw 'Agent instructions are empty. Define approved agent behavior before synchronizing metadata or committing.'
}
if ($instructions.Length -gt 7900) {
    throw "Agent instructions contain $($instructions.Length) characters; maximum is 7900 including spaces and line breaks."
}

if (-not (Test-Path -LiteralPath $AgentPath -PathType Leaf)) {
    throw "Agent metadata is missing: $AgentPath."
}

$agent = Get-Content -LiteralPath $AgentPath -Raw -Encoding utf8 | ConvertFrom-Json -AsHashtable -ErrorAction Stop
if ($agent -isnot [System.Collections.IDictionary]) {
    throw 'Agent metadata must be a JSON object.'
}
if ($agent.Count -ne 3 -or -not $agent.Contains('name') -or -not $agent.Contains('description') -or -not $agent.Contains('prompts')) {
    throw 'Agent metadata must contain exactly name, description, and prompts.'
}
foreach ($field in @('name', 'description')) {
    if ($agent[$field] -isnot [string] -or [string]::IsNullOrWhiteSpace($agent[$field])) {
        throw "Agent metadata $field must be a nonempty string."
    }
}
if ($agent.description.Length -gt 200) {
    throw "Agent description contains $($agent.description.Length) characters; maximum is 200 including spaces."
}
if ($agent.prompts -isnot [array] -or $agent.prompts.Count -lt 6) {
    throw 'Agent metadata must contain an array of at least six proposed prompts grounded in the approved instructions.'
}

$titles = [System.Collections.Generic.HashSet[string]]::new([System.StringComparer]::OrdinalIgnoreCase)
$prompts = [System.Collections.Generic.HashSet[string]]::new([System.StringComparer]::OrdinalIgnoreCase)
foreach ($item in $agent.prompts) {
    if ($item -isnot [System.Collections.IDictionary] -or $item.Count -ne 2 -or -not $item.Contains('title') -or -not $item.Contains('prompt')) {
        throw 'Each agent proposed prompt must contain exactly title and prompt.'
    }
    foreach ($field in @('title', 'prompt')) {
        if ($item[$field] -isnot [string] -or [string]::IsNullOrWhiteSpace($item[$field])) {
            throw "Each agent proposed prompt $field must be a nonempty string."
        }
    }
    $title = [regex]::Replace($item.title.Trim(), '\s+', ' ')
    $prompt = [regex]::Replace($item.prompt.Trim(), '\s+', ' ')
    if (-not $titles.Add($title) -or -not $prompts.Add($prompt)) {
        throw 'Agent proposed prompt titles and texts must be distinct, ignoring case and whitespace differences.'
    }
}

[pscustomobject]@{
    InstructionsPath = (Resolve-Path -LiteralPath $InstructionsPath).Path
    InstructionCharacters = $instructions.Length
    DescriptionCharacters = $agent.description.Length
    PromptCount = $agent.prompts.Count
    SemanticReview = 'Required: verify every proposed prompt against approved agent capabilities.'
}
