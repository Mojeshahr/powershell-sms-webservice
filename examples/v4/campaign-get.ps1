# campaign/get - پیشرفت و هزینه خالص کمپین.
#
# reducedCredit مبلغ کسرشده منهای مبلغ برگشتی و به ریال است.
# فهرست گیرندگان فقط پس از recipientsSeeded برابر true آماده دریافت است.
#
# جز خود پاورشل به چیزی وابسته نیست. روی ویندوز پاورشل ۵.۱ و پاورشل ۷ هر دو
# کار می‌کند. این فایل با BOM ذخیره شده، وگرنه ۵.۱ متن فارسی را خراب می‌خواند.
#
#   $env:PAYAM_RESAN_API_KEY = '...'
#   .\examples\v4\campaign-get.ps1

# docs:start
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

# عمق ۵ را نگه دارید تا آرایه‌های تو‌در‌تو به رشته تبدیل نشوند.
$payload = [ordered]@{
    apiKey     = $env:PAYAM_RESAN_API_KEY
    campaignId = [string]$env:PAYAM_RESAN_CAMPAIGN_ID
} | ConvertTo-Json -Depth 5

$response = Invoke-RestMethod `
    -Method Post `
    -Headers ([ordered]@{ 'source-app' = 'fsc-powershell' }) `
    -Uri 'https://www.payam-resan.com/uapi/v4/campaign/get' `
    -ContentType 'application/json; charset=utf-8' `
    -Body ([System.Text.Encoding]::UTF8.GetBytes($payload)) `
    -TimeoutSec 30

if ($response.success -isnot [bool]) {
    Write-Error 'ساختار پاسخ وب‌سرویس معتبر نیست.'
    exit 1
}

if (-not $response.success) {
    if ($response.moreInfo) {
        Write-Output "جزئیات: $($response.moreInfo)"
    }
    Write-Error "ناموفق. کد $($response.errorCode): $($response.error)"
    exit 1
}

if ($response.result -isnot [pscustomobject]) {
    Write-Error 'ساختار نتیجه وب‌سرویس معتبر نیست.'
    exit 1
}

Write-Output "کمپین: $($response.result.campaignId)، $($response.result.title)"
Write-Output "وضعیت: $($response.result.status) — $($response.result.statusTitle)"
Write-Output "پیشرفت: $($response.result.processed) از $($response.result.total) ($($response.result.percent)٪)"
Write-Output "هزینه خالص: $($response.result.reducedCredit) ریال"
$seeded = if ($response.result.recipientsSeeded) { 'بله' } else { 'خیر' }
Write-Output "گیرندگان آماده‌اند: $seeded"
foreach ($count in $response.result.statusCounts) {
    # این status از جدول گیرندگان کمپین است، نه جدول StatusById.
    Write-Output "$($count.status): $($count.title) — $($count.count)"
}
# docs:end
