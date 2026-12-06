# SendMultiple - متن و خط فرستنده جدا برای هر گیرنده.
#
# برای پیام‌های شخصی‌سازی‌شده که یک متن مشترک ندارند.
# این متد در sandbox ارائه نمی‌شود؛ فقط روی سرور عملیاتی در دسترس است.
#
# جز خود پاورشل به چیزی وابسته نیست. روی ویندوز پاورشل ۵.۱ و پاورشل ۷ هر دو
# کار می‌کند. این فایل با BOM ذخیره شده، وگرنه ۵.۱ متن فارسی را خراب می‌خواند.
#
#   $env:PAYAM_RESAN_API_KEY = '...'; $env:PAYAM_RESAN_SENDER = '...'
#   .\examples\v4\send-multiple.ps1

# docs:start
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

# عمق ۵ را نگه دارید تا آرایه‌های تو‌در‌تو به رشته تبدیل نشوند.
$payload = [ordered]@{
    apiKey     = $env:PAYAM_RESAN_API_KEY
    recipients = @(
        [ordered]@{
            sender      = [long]$env:PAYAM_RESAN_SENDER
            destination = 9121112222
            text        = 'آقای محمدی، سفارش شما ارسال شد.'
            userTraceId = '1001'
        },
        [ordered]@{
            sender      = [long]$env:PAYAM_RESAN_SENDER
            destination = 9121113333
            text        = 'خانم رضایی، سفارش شما ارسال شد.'
            userTraceId = '1002'
        }
    )
} | ConvertTo-Json -Depth 5

$response = Invoke-RestMethod `
    -Method Post `
    -Headers ([ordered]@{ 'source-app' = 'fsc-powershell' }) `
    -Uri 'https://www.payam-resan.com/uapi/v4/SendMultiple' `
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
}
# docs:end
