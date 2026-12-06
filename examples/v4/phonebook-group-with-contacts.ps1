# phonebook/group-with-contacts - ساخت گروه همراه مخاطبان.
#
# شماره نامعتبر کل درخواست را رد می‌کند و شماره تکراری یک بار ذخیره می‌شود.
# تعداد ردیف‌ها، تعداد درج‌شده و خطاهای ردیف‌ها را هم بررسی کنید.
#
# جز خود پاورشل به چیزی وابسته نیست. روی ویندوز پاورشل ۵.۱ و پاورشل ۷ هر دو
# کار می‌کند. این فایل با BOM ذخیره شده، وگرنه ۵.۱ متن فارسی را خراب می‌خواند.
#
#   $env:PAYAM_RESAN_API_KEY = '...'
#   .\examples\v4\phonebook-group-with-contacts.ps1

# docs:start
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

# عمق ۵ را نگه دارید تا آرایه‌های تو‌در‌تو به رشته تبدیل نشوند.
$payload = [ordered]@{
    apiKey   = $env:PAYAM_RESAN_API_KEY
    name     = 'مشتریان نمونه'
    contacts = @(
        [ordered]@{
            mobile    = 9121112222
            firstName = 'کاربر'
            lastName  = 'نمونه'
        }
    )
} | ConvertTo-Json -Depth 5

$response = Invoke-RestMethod `
    -Method Post `
    -Headers ([ordered]@{ 'source-app' = 'fsc-powershell' }) `
    -Uri 'https://www.payam-resan.com/uapi/v4/phonebook/group-with-contacts' `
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

Write-Output "شناسه گروه: $($response.result.groupId)"
Write-Output "ردیف‌ها: $($response.result.totalRows)، درج‌شده: $($response.result.inserted)"
foreach ($row in $response.result.errors) {
    Write-Output "ردیف $($row.index): $($row.title) — $($row.problems -join '، ')"
}
if (@($response.result.errors).Count -gt 0) {
    exit 1
}
# docs:end
