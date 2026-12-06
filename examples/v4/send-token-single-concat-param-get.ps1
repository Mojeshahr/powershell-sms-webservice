# SendTokenSingleConcatParam - پارامترهای قالب در نشانی.
#
# نام رشته در query برابر P است و مقدارها با ; جدا می‌شوند.
# POST ترجیح دارد؛ کلید و پارامترها در GET داخل نشانی و لاگ ثبت می‌شوند.
#
# جز خود پاورشل به چیزی وابسته نیست. روی ویندوز پاورشل ۵.۱ و پاورشل ۷ هر دو
# کار می‌کند. این فایل با BOM ذخیره شده، وگرنه ۵.۱ متن فارسی را خراب می‌خواند.
#
#   $env:PAYAM_RESAN_API_KEY = '...'
#   .\examples\v4\send-token-single-concat-param-get.ps1

# docs:start
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

$templateKey = if ($env:PAYAM_RESAN_TEMPLATE_KEY) { $env:PAYAM_RESAN_TEMPLATE_KEY } else { 'verifycode' }

# پارامترهای نشانی را دقیقاً یک بار encode کنید.
$query = 'ApiKey=' + [uri]::EscapeDataString($env:PAYAM_RESAN_API_KEY) +
         '&TemplateKey=' + [uri]::EscapeDataString($templateKey) +
         '&Destination=' + [uri]::EscapeDataString('9121112222') +
         '&P=' + [uri]::EscapeDataString('123456')

$response = Invoke-RestMethod `
    -Method Get `
    -Headers ([ordered]@{ 'source-app' = 'fsc-powershell' }) `
    -Uri "https://www.payam-resan.com/uapi/v4/SendTokenSingleConcatParam?$query" `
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
