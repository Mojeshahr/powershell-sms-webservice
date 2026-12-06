# SendVoiceOtp - خواندن کد با تماس صوتی.
#
# شماره ثابت هم پذیرفته می‌شود. repeat برابر true کد را دوباره می‌خواند
# و هزینه تماس بیشتر می‌شود؛ parts در پاسخ تعداد پالس قابل پرداخت است.
#
# جز خود پاورشل به چیزی وابسته نیست. روی ویندوز پاورشل ۵.۱ و پاورشل ۷ هر دو
# کار می‌کند. این فایل با BOM ذخیره شده، وگرنه ۵.۱ متن فارسی را خراب می‌خواند.
#
#   $env:PAYAM_RESAN_API_KEY = '...'
#   .\examples\v4\send-voice-otp.ps1

# docs:start
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

# عمق ۵ را نگه دارید تا آرایه‌های تو‌در‌تو به رشته تبدیل نشوند.
$payload = [ordered]@{
    apiKey      = $env:PAYAM_RESAN_API_KEY
    destination = 9121112222
    code        = '123456'
    userTraceId = '1001'
    repeat      = $false
} | ConvertTo-Json -Depth 5

$response = Invoke-RestMethod `
    -Method Post `
    -Headers ([ordered]@{ 'source-app' = 'fsc-powershell' }) `
    -Uri 'https://www.payam-resan.com/uapi/v4/SendVoiceOtp' `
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
