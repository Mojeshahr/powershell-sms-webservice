# campaign/recipients - گیرندگان و وضعیت هر کدام.
#
# پس از recipientsSeeded برابر true در campaign/get این متد را اجرا کنید.
# وضعیت گیرنده کمپین با StatusById فرق دارد؛ null یعنی هنوز ارسال نشده است.
#
# جز خود پاورشل به چیزی وابسته نیست. روی ویندوز پاورشل ۵.۱ و پاورشل ۷ هر دو
# کار می‌کند. این فایل با BOM ذخیره شده، وگرنه ۵.۱ متن فارسی را خراب می‌خواند.
#
#   $env:PAYAM_RESAN_API_KEY = '...'
#   .\examples\v4\campaign-recipients.ps1

# docs:start
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

# عمق ۵ را نگه دارید تا آرایه‌های تو‌در‌تو به رشته تبدیل نشوند.
$payload = [ordered]@{
    apiKey     = $env:PAYAM_RESAN_API_KEY
    campaignId = [string]$env:PAYAM_RESAN_CAMPAIGN_ID
    page       = 1
} | ConvertTo-Json -Depth 5

$response = Invoke-RestMethod `
    -Method Post `
    -Headers ([ordered]@{ 'source-app' = 'fsc-powershell' }) `
    -Uri 'https://www.payam-resan.com/uapi/v4/campaign/recipients' `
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
foreach ($recipient in $response.result.items) {
    $status = if ($null -eq $recipient.status) { 'هنوز ارسال نشده' } else { $recipient.status }
    $sentAt = if ($null -eq $recipient.sentAt) { 'ثبت نشده' } else { $recipient.sentAt }
    Write-Output "$($recipient.mobile): $status — $($recipient.statusTitle)، $($recipient.reducedCredit) ریال"
    Write-Output "زمان ارسال: $sentAt"
}
# برای صفحه بعد page را زیاد کنید؛ از totalPages جلوتر نروید.
# docs:end
