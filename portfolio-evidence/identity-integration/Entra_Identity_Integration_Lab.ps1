# Offline synthetic IAM work sample. No Microsoft tenant, credentials or live API calls.
param([string]$OutputDirectory = "$PSScriptRoot/evidence-identity")
$ErrorActionPreference = 'Stop'
New-Item -ItemType Directory -Path $OutputDirectory -Force | Out-Null
$apps = @(
 [pscustomobject]@{App='HR portal';Protocol='SAML';Owner='HR';Group='HR-Users';Mfa=$true;ConditionalAccess=$true;Scim=$true;CertificateDays=120;TestLogin=$true},
 [pscustomobject]@{App='Expense portal';Protocol='OIDC';Owner='Finance';Group='Finance-Users';Mfa=$true;ConditionalAccess=$true;Scim=$false;CertificateDays=180;TestLogin=$true},
 [pscustomobject]@{App='Legacy inventory';Protocol='SAML';Owner='Operations';Group='All-Employees';Mfa=$false;ConditionalAccess=$false;Scim=$false;CertificateDays=14;TestLogin=$false}
)
$results = foreach($app in $apps) {
 $findings = @()
 if (-not $app.Mfa) {$findings+='MFA missing'}
 if (-not $app.ConditionalAccess) {$findings+='CA assignment missing'}
 if (-not $app.TestLogin) {$findings+='test sign-in failed'}
 if ($app.CertificateDays -lt 30) {$findings+='certificate renewal due'}
 if ($app.Group -eq 'All-Employees') {$findings+='overbroad access group'}
 [pscustomobject]@{Application=$app.App;Protocol=$app.Protocol;Owner=$app.Owner;AssignedGroup=$app.Group;Provisioning=if($app.Scim){'SCIM'}else{'Manual review'};Result=if($findings.Count -eq 0){'PASS'}else{'HOLD'};Findings=($findings -join '; ')}
}
$results | Export-Csv "$OutputDirectory/application-validation.csv" -NoTypeInformation
if (@($results | Where-Object Result -eq 'PASS').Count -ne 2) {throw 'Expected two pass records.'}
if (@($results | Where-Object Result -eq 'HOLD').Count -ne 1) {throw 'Expected one hold record.'}
$hold = $results | Where-Object Result -eq 'HOLD'
if ($hold.Application -ne 'Legacy inventory' -or $hold.Findings -notmatch 'MFA missing' -or $hold.Findings -notmatch 'certificate renewal') {throw 'Unexpected risk disposition.'}
$summary = [pscustomobject]@{Scope='Synthetic offline fixture';Tests='PASS';Applications=$results.Count;Passed=2;Held=1;LiveTenant=$false;LiveSsoOrScim=$false}
$summary | ConvertTo-Json | Set-Content "$OutputDirectory/test-summary.json" -Encoding utf8
$summary | Format-List