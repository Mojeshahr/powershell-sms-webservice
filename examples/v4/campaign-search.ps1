# campaign/search - جست‌وجوی کمپین‌های API.
#
# از جدید به قدیم، با فیلتر عنوان، یادداشت، وضعیت یا زمان ایجاد جست‌وجو کنید.
# صفحه‌بندی از ۱ شروع می‌شود؛ اندازه صفحه را سرور تعیین می‌کند.
#
# جز خود پاورشل به چیزی وابسته نیست. روی ویندوز پاورشل ۵.۱ و پاورشل ۷ هر دو
# کار می‌کند. این فایل با BOM ذخیره شده، وگرنه ۵.۱ متن فارسی را خراب می‌خواند.
#
#   $env:PAYAM_RESAN_API_KEY = '...'
#   .\examples\v4\campaign-search.ps1

# docs:start
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

# عمق ۵ را نگه دارید تا آرایه‌های تو‌در‌تو به رشته تبدیل نشوند.
$payload = [ordered]@{
    apiKey        = $env:PAYAM_RESAN_API_KEY
    titleContains = $null
    noteContains  = $null
    state         = $null
    # وقت تهران با قالب YYYY-MM-DDTHH:mm:ss، بدون Z یا offset.
    createdFrom   = $null
    createdTo     = $null
    page          = 1
} | ConvertTo-Json -Depth 5

$response = Invoke-RestMethod `
    -Method Post `
    -Headers ([ordered]@{ 'source-app' = 'fsc-powershell' }) `
    -Uri 'https://www.payam-resan.com/uapi/v4/campaign/search' `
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

Write-Output "صفحه $($response.result.page) از $($response.result.totalPages)، کل: $($response.result.totalCount)"
foreach ($campaign in $response.result.items) {
    Write-Output "$($campaign.campaignId): $($campaign.title) — $($campaign.statusTitle)"
}
# برای صفحه بعد page را زیاد کنید؛ از totalPages جلوتر نروید.
# docs:end
