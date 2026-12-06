# phonebook/groups - گروه‌های دفترچه تلفن.
#
# شناسه هر گروه برای افزودن و حذف مخاطب یا ارسال کمپین به کار می‌رود.
# کلید باید مجوز Phonebook داشته باشد.
#
# جز خود پاورشل به چیزی وابسته نیست. روی ویندوز پاورشل ۵.۱ و پاورشل ۷ هر دو
# کار می‌کند. این فایل با BOM ذخیره شده، وگرنه ۵.۱ متن فارسی را خراب می‌خواند.
#
#   $env:PAYAM_RESAN_API_KEY = '...'
#   .\examples\v4\phonebook-groups.ps1

# docs:start
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

# عمق ۵ را نگه دارید تا آرایه‌های تو‌در‌تو به رشته تبدیل نشوند.
$payload = [ordered]@{
    apiKey = $env:PAYAM_RESAN_API_KEY
} | ConvertTo-Json -Depth 5

$response = Invoke-RestMethod `
    -Method Post `
    -Headers ([ordered]@{ 'source-app' = 'fsc-powershell' }) `
    -Uri 'https://www.payam-resan.com/uapi/v4/phonebook/groups' `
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

foreach ($group in $response.result) {
    $count = if ($null -eq $group.contactCount) { 'نامشخص' } else { $group.contactCount }
    Write-Output "$($group.id): $($group.name)، تعداد: $count"
}
# docs:end
