# SendTokenMulti - یک قالب، چند گیرنده.
#
# پارامترها به ترتیب شماره جای‌گاه {1} و {2} و ... قرار می‌گیرند.
# این متد حتی برای یک گیرنده هم userTraceId می‌پذیرد؛ مجوز OTP لازم است.
#
# جز خود پاورشل به چیزی وابسته نیست. روی ویندوز پاورشل ۵.۱ و پاورشل ۷ هر دو
# کار می‌کند. این فایل با BOM ذخیره شده، وگرنه ۵.۱ متن فارسی را خراب می‌خواند.
#
#   $env:PAYAM_RESAN_API_KEY = '...'
#   .\examples\v4\send-token-multi.ps1

# docs:start
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

$templateKey = if ($env:PAYAM_RESAN_TEMPLATE_KEY) { $env:PAYAM_RESAN_TEMPLATE_KEY } else { 'verifycode' }

# عمق ۵ را نگه دارید تا آرایه‌های تو‌در‌تو به رشته تبدیل نشوند.
$payload = [ordered]@{
    apiKey      = $env:PAYAM_RESAN_API_KEY
    templateKey = $templateKey
    recipients  = @(
        [ordered]@{
            destination = 9121112222
            userTraceId = '1001'
            parameters  = @('123456')
        },
        [ordered]@{
            destination = 9121113333
            userTraceId = '1002'
            parameters  = @('654321')
        }
    )
} | ConvertTo-Json -Depth 5

$response = Invoke-RestMethod `
    -Method Post `
    -Headers ([ordered]@{ 'source-app' = 'fsc-powershell' }) `
    -Uri 'https://www.payam-resan.com/uapi/v4/SendTokenMulti' `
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

# شناسه‌های پیام و پی‌گیری رشته‌اند؛ آن‌ها را به عدد تبدیل نکنید.
foreach ($message in $response.result) {
    Write-Output "$($message.userTraceId) => شناسه $($message.id)"
    Write-Output "پارت: $($message.parts)، هزینه: $($message.credit) ریال"
    Write-Output "خط: $($message.sender)، متن نهایی: $($message.finalText)"
}
# docs:end
