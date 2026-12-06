# StatusByUserTraceId - گزارش تحویل با شناسه خودتان.
#
# پس از timeout، پیش از ارسال دوباره، ثبت شدن پیام را اینجا بررسی کنید.
# کد ۸ یعنی شناسه یافت نشد؛ ۰، ۱، ۲، ۳ و ۱۰ را بعداً دوباره استعلام کنید.
#
# جز خود پاورشل به چیزی وابسته نیست. روی ویندوز پاورشل ۵.۱ و پاورشل ۷ هر دو
# کار می‌کند. این فایل با BOM ذخیره شده، وگرنه ۵.۱ متن فارسی را خراب می‌خواند.
#
#   $env:PAYAM_RESAN_API_KEY = '...'
#   .\examples\v4\status-by-user-trace-id.ps1

# docs:start
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

# عمق ۵ را نگه دارید تا آرایه‌های تو‌در‌تو به رشته تبدیل نشوند.
$payload = [ordered]@{
    apiKey       = $env:PAYAM_RESAN_API_KEY
    userTraceIds = @('1001', '1002')
} | ConvertTo-Json -Depth 5

$response = Invoke-RestMethod `
    -Method Post `
    -Headers ([ordered]@{ 'source-app' = 'fsc-powershell' }) `
    -Uri 'https://www.payam-resan.com/uapi/v4/StatusByUserTraceId' `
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

if ($response.result -isnot [array]) {
    Write-Error 'ساختار نتیجه وب‌سرویس معتبر نیست.'
    exit 1
}

$pending = @(0, 1, 2, 3, 10)

foreach ($message in $response.result) {
    if ($message.statusCode -eq 8) {
        Write-Output "$($message.userTraceId): ثبت نشده"
        continue
    }

    $again = if ($pending -contains $message.statusCode) { ' (بعداً دوباره بپرسید)' } else { '' }
    Write-Output "$($message.userTraceId): $($message.status)$again"
    if ($null -ne $message.rejectionReason) {
        Write-Output "دلیل رد: $($message.rejectionReason)"
    }
}
# docs:end
