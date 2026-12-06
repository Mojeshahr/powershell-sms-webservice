# campaign/draft - ساخت پیش‌نویس و برآورد هزینه.
#
# این متد چیزی ارسال نمی‌کند؛ برای ارسال باید پیش‌نویس را نهایی کنید.
# canAfford و readyToSubmit و issues را پیش از نهایی‌سازی بررسی کنید.
#
# جز خود پاورشل به چیزی وابسته نیست. روی ویندوز پاورشل ۵.۱ و پاورشل ۷ هر دو
# کار می‌کند. این فایل با BOM ذخیره شده، وگرنه ۵.۱ متن فارسی را خراب می‌خواند.
#
#   $env:PAYAM_RESAN_API_KEY = '...'; $env:PAYAM_RESAN_SENDER = '...'
#   .\examples\v4\campaign-draft.ps1

# docs:start
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

# عمق ۵ را نگه دارید تا آرایه‌های تو‌در‌تو به رشته تبدیل نشوند.
$payload = [ordered]@{
    apiKey            = $env:PAYAM_RESAN_API_KEY
    title             = 'کمپین نمونه'
    note              = 'نمونه اتصال PowerShell'
    sender            = [long]$env:PAYAM_RESAN_SENDER
    text              = 'سفارش شما ثبت شد.'
    # وقت محلی تهران، بدون Z یا offset؛ null یعنی ارسال فوری.
    sendTime          = $null
    recipients        = @(9121112222)
    # شناسه گروه‌ها را به‌صورت رشته در این آرایه قرار دهید.
    phoneBookGroupIds = @()
} | ConvertTo-Json -Depth 5

$response = Invoke-RestMethod `
    -Method Post `
    -Headers ([ordered]@{ 'source-app' = 'fsc-powershell' }) `
    -Uri 'https://www.payam-resan.com/uapi/v4/campaign/draft' `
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

Write-Output "کمپین: $($response.result.campaignId)"
Write-Output "گیرندگان: $($response.result.totalRecipients)، حذف‌شده: $($response.result.excludedCount)"
Write-Output "اعتبار لازم: $($response.result.requiredCredit)، اعتبار فعلی: $($response.result.currentCredit) ریال"
$canAfford = if ($response.result.canAfford) { 'بله' } else { 'خیر' }
$ready = if ($response.result.readyToSubmit) { 'بله' } else { 'خیر' }
Write-Output "اعتبار کافی: $canAfford"
Write-Output "آماده ثبت: $ready"
foreach ($issue in $response.result.issues) {
    Write-Output "نیاز به بررسی: $issue"
}
# docs:end
