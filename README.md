<div align="center">

<a href="https://payam-resan.com">
  <img src=".github/assets/logo.svg" width="64" height="64" alt="پیام رسان">
</a>

<h1>نمونه‌کدهای PowerShell وب‌سرویس پیام رسان</h1>

اتصال به وب‌سرویس <a href="https://payam-resan.com"><b>پنل پیامکی پیام رسان</b></a> با PowerShell<br>
یک فایل قابل اجرا به‌ازای هر متد سرویس، بدون هیچ وابستگی

[![API](https://img.shields.io/badge/API-V4%20%26%20V3-0a7cbd)](https://payam-resan.com)
[![PowerShell](https://img.shields.io/badge/PowerShell-5.1%2B-5391fe)](https://learn.microsoft.com/powershell)
[![Dependencies](https://img.shields.io/badge/dependencies-none-2ea44f)](#شروع-سریع-نسخه-۴--پیشنهادی)
[![License](https://img.shields.io/badge/license-MIT-6e7781)](LICENSE)

<b>فارسی</b> · <a href="README.en.md">English</a>

</div>

<sub>دنبال زبان دیگری هستید؟ همین نمونه‌ها برای زبان‌های دیگر هم در
[github.com/Mojeshahr](https://github.com/Mojeshahr) هست.</sub>

---

## شروع سریع (نسخه ۴ — پیشنهادی)

نسخه ۴ برای اتصال‌های تازه پیشنهاد می‌شود. نمونه‌های نسخه ۳ برای سازگاری و
مراجعه در دسترس می‌مانند.

```powershell
git clone https://github.com/Mojeshahr/powershell-sms-webservice.git
cd powershell-sms-webservice

$env:PAYAM_RESAN_API_KEY = '123456-XXXXXXXXXXXXXXX'
$env:PAYAM_RESAN_SENDER  = '30004040'

.\examples\v4\get-account-info.ps1
```

با [get-account-info.ps1](examples/v4/get-account-info.ps1) شروع کنید: چیزی
ارسال نمی‌کند، اعتباری مصرف نمی‌کند و کلید و اتصال را بررسی می‌کند. پاسخ، اعتبار
به ریال و خطوط مجاز همین کلید را نشان می‌دهد.

**پیش‌نیاز:** ویندوز پاورشل ۵.۱ یا پاورشل ۷. نه ماژولی از گالری لازم است و نه
چیز دیگری؛ `Invoke-RestMethod` در خود پاورشل هست. نمونه‌ها متغیرهای محیطی را
می‌خوانند و فایل [.env.example](.env.example) یا `.env` را خودکار بارگذاری نمی‌کنند.

پیش از اجرای نمونه ارسال، شماره‌ها و مقدارهای نمونه را تغییر دهید. اجرای آن
با نشانی عملیاتی پیام واقعی می‌فرستد و اعتبار مصرف می‌کند:

```powershell
.\examples\v4\send-bulk.ps1
```

برای متدهای قالب، متغیر `PAYAM_RESAN_TEMPLATE_KEY` را با کلید قالب تأییدشده از
[GetToken](examples/v4/get-token.ps1) پر کنید. برای تغییر مخاطبان، مقدار
`PAYAM_RESAN_GROUP_ID` شناسه گروه موجود و برای نهایی‌سازی یا گزارش کمپین،
`PAYAM_RESAN_CAMPAIGN_ID` شناسه کمپین است. این شناسه‌ها را رشته نگه دارید.
تنظیمات در [.env.example](.env.example) آمده‌اند. عملیات دفترچه تلفن اطلاعات حساب
را تغییر می‌دهند؛ نهایی‌سازی و ثبت کمپین می‌توانند پیام بفرستند و اعتبار مصرف کنند.

همه درخواست‌ها هدر `source-app: fsc-powershell` را برای ثبت نام برنامه در گزارش
درخواست‌های API می‌فرستند. احراز هویت همچنان با کلید API انجام می‌شود.

---

## کدام متد نسخه ۴ را بردارم

<div dir="rtl">

| می‌خواهید… | متد |
|---|---|
| یک متن را برای چند نفر بفرستید و جداگانه پی‌گیری کنید | `SendBulk` یا `Send` با POST |
| متن جدا برای هر گیرنده بفرستید | `SendMultiple` |
| کد پیامکی ۴ تا ۸ رقمی بدون قالب اختصاصی بفرستید | `SendOtp` |
| کد را با تماس صوتی بخوانید | `SendVoiceOtp` |
| یک قالب تأییدشده به یک نفر بفرستید | `SendTokenSingle` |
| قالب با پارامترهای جداشده با نقطه‌ویرگول بفرستید | `SendTokenSingleConcatParam` |
| یک قالب با مقدارها و شناسه پی‌گیری جداگانه بفرستید | `SendTokenMulti` |
| گروه‌ها و مخاطبان دفترچه تلفن را مدیریت کنید | متدهای `phonebook/*` |
| پیش از ارسال، هزینه کمپین را بدانید | `campaign/draft` |

</div>

---

## متدهای نسخه ۴ (V4 — پیشنهادی)

این ۲۶ نمونه مستقل در [examples/v4/](examples/v4/) از نشانی پایه عملیاتی
`https://www.payam-resan.com/uapi/v4` و
[مشخصات نسخه ۴](https://github.com/Mojeshahr/sms-webservice-spec/tree/main/specs/v4)
استفاده می‌کنند.

<div dir="rtl">

| نمونه | روش HTTP و مسیر | کار |
|---|---|---|
| [get-account-info.ps1](examples/v4/get-account-info.ps1) | `POST /GetAccountInfo` | اعتبار و خطوط مجاز |
| [send.ps1](examples/v4/send.ps1) | `POST /Send` | یک متن به گیرندگان با شناسه پی‌گیری |
| [send-bulk.ps1](examples/v4/send-bulk.ps1) | `POST /SendBulk` | یک متن به چند گیرنده |
| [send-multiple.ps1](examples/v4/send-multiple.ps1) | `POST /SendMultiple` | متن متفاوت برای هر گیرنده |
| [send-otp.ps1](examples/v4/send-otp.ps1) | `POST /SendOtp` | کد پیامکی ۴ تا ۸ رقمی بدون قالب اختصاصی |
| [send-voice-otp.ps1](examples/v4/send-voice-otp.ps1) | `POST /SendVoiceOtp` | کد ۴ تا ۸ رقمی با تماس صوتی؛ شماره ثابت هم پذیرفته می‌شود |
| [send-token-multi.ps1](examples/v4/send-token-multi.ps1) | `POST /SendTokenMulti` | یک قالب تأییدشده برای چند گیرنده |
| [send-token-single.ps1](examples/v4/send-token-single.ps1) | `POST /SendTokenSingle` | قالب با پارامترهای جداگانه |
| [send-token-single-get.ps1](examples/v4/send-token-single-get.ps1) | `GET /SendTokenSingle` | همان، با پارامترهای نشانی |
| [send-token-single-concat-param.ps1](examples/v4/send-token-single-concat-param.ps1) | `POST /SendTokenSingleConcatParam` | قالب با پارامترهای جداشده با نقطه‌ویرگول |
| [send-token-single-concat-param-get.ps1](examples/v4/send-token-single-concat-param-get.ps1) | `GET /SendTokenSingleConcatParam` | همان، با پارامترهای نشانی |
| [get-token.ps1](examples/v4/get-token.ps1) | `POST /GetToken` | فهرست قالب‌ها و وضعیت تأیید؛ توکن ورود تولید نمی‌کند |
| [status-by-id.ps1](examples/v4/status-by-id.ps1) | `POST /StatusById` | وضعیت تحویل با شناسه پیام‌ها |
| [status-by-user-trace-id.ps1](examples/v4/status-by-user-trace-id.ps1) | `POST /StatusByUserTraceId` | وضعیت تحویل با شناسه‌های پی‌گیری شما |
| [get-inbox.ps1](examples/v4/get-inbox.ps1) | `POST /GetInbox` | پیام‌های خوانده‌نشده؛ پیام‌های برگشتی خوانده‌شده می‌شوند |
| [phonebook-groups.ps1](examples/v4/phonebook-groups.ps1) | `POST /phonebook/groups` | فهرست گروه‌های دفترچه تلفن |
| [phonebook-group.ps1](examples/v4/phonebook-group.ps1) | `POST /phonebook/group` | ساخت گروه |
| [phonebook-group-with-contacts.ps1](examples/v4/phonebook-group-with-contacts.ps1) | `POST /phonebook/group-with-contacts` | ساخت گروه همراه مخاطبان |
| [phonebook-contacts.ps1](examples/v4/phonebook-contacts.ps1) | `POST /phonebook/contacts` | افزودن یا ویرایش مخاطبان گروه |
| [phonebook-contacts-remove.ps1](examples/v4/phonebook-contacts-remove.ps1) | `POST /phonebook/contacts/remove` | حذف مخاطبان گروه |
| [campaign-draft.ps1](examples/v4/campaign-draft.ps1) | `POST /campaign/draft` | پیش‌نویس و برآورد هزینه بدون ارسال |
| [campaign-draft-finalize.ps1](examples/v4/campaign-draft-finalize.ps1) | `POST /campaign/draft/finalize` | نهایی‌سازی پیش‌نویس برای ارسال |
| [campaign-submit.ps1](examples/v4/campaign-submit.ps1) | `POST /campaign/submit` | ساخت و نهایی‌سازی کمپین در یک درخواست |
| [campaign-get.ps1](examples/v4/campaign-get.ps1) | `POST /campaign/get` | پیشرفت و هزینه کمپین |
| [campaign-search.ps1](examples/v4/campaign-search.ps1) | `POST /campaign/search` | جست‌وجوی صفحه‌به‌صفحه کمپین‌ها |
| [campaign-recipients.ps1](examples/v4/campaign-recipients.ps1) | `POST /campaign/recipients` | گیرندگان و وضعیت آن‌ها، صفحه‌به‌صفحه |

</div>

در نسخه ۴، هر دو متد `Send` و `SendBulk` از POST و اسکیمای درخواست
`SendBulkRequest` و پاسخ یکسان استفاده می‌کنند. هر دو چند گیرنده با شناسه
پی‌گیری جداگانه می‌پذیرند؛ مشخصات، جز مسیر متدها تفاوت رفتاری دیگری بیان نمی‌کند.
تفاوت GET و POST این دو متد در نسخه ۳ را به نسخه ۴ تعمیم ندهید.

مخاطبان دفترچه تلفن با `mobile` شناسایی می‌شوند. متد `phonebook/contacts`
اطلاعات شماره موجود را ویرایش یا شماره تازه را اضافه می‌کند؛ برای تغییر خود شماره،
مخاطب تازه را اضافه و شماره قدیمی را حذف کنید. پیش از حذف، موفقیت افزودن را
بررسی کنید. متد `phonebook/groups` فقط اطلاعات گروه و تعداد مخاطبان را برمی‌گرداند،
نه جزئیات مخاطبان؛ مشخصات، متدی برای دریافت فهرست مخاطبان ندارد.

**نام و نوع فیلدهای نسخه ۴ مهم است.** بدنه JSON در POST از `apiKey`،
`templateKey`، `destination`، فیلدهای `p1` تا `p10` یا `p` استفاده می‌کند؛ دو روش
ارسال با GET از `ApiKey`، `TemplateKey`، `Destination`، فیلدهای `P1` تا `P10` یا
`P` استفاده می‌کنند. برای نرفتن اطلاعات محرمانه در نشانی، POST را ترجیح بدهید.
`Invoke-RestMethod` پاسخ JSON را تبدیل می‌کند؛ پیش از خواندن `errorCode`،
`error`، `moreInfo` و `result`، نوع بولی `success` را بررسی کنید. دریافت HTTP `200` به‌تنهایی موفقیت
نیست؛ پاسخ HTTP `429` و دیگر خطاهای HTTP ممکن است این پاکت را نداشته باشند.
کد خطای API برابر `20` با نام `OtpApiLimitReached` یعنی سهمیه مجزای روزانه یا
شبانه OTP حساب تمام شده است؛ این خطا با محدودیت نرخ درخواست HTTP `429` تفاوت دارد.

شناسه پیام، پی‌گیری، گروه و کمپین را در تمام مسیر رشته نگه دارید؛ آرایه‌های
`ids` و `userTraceIds` در درخواست وضعیت هم رشته می‌گیرند. هرجا ورودی
`userTraceId` وجود دارد آن را بفرستید و پس از نتیجه نامعلوم، پیش از ارسال مجدد
با `StatusByUserTraceId` استعلام کنید. دو متد قالب تکی ورودی شناسه پی‌گیری ندارند؛
متد `SendTokenMulti` برای هر گیرنده آن را می‌پذیرد. مقدار `status` قالب:
`1` در انتظار، `2` تأییدشده، `3` ردشده و `4` رد قطعی است. فیلد فرستنده پیام
ورودی `from` است؛ نسخه ۳ از `Form` استفاده می‌کند. پیام‌های برگشتی را در کار
پس‌زمینه ذخیره کنید، چون `GetInbox` آن‌ها را خوانده‌شده می‌کند.

زمان‌های نسخه ۴ به وقت محلی تهران (`UTC+03:30`) و بدون `Z` یا offset هستند.
برای فیلدهای `date-time-local` از `YYYY-MM-DDTHH:mm:ss` با بخش اعشاری اختیاری
ثانیه استفاده کنید؛ قالب فیلد `time` پیام ورودی `yyyy-MM-dd HH:mm:ss` است.
مقدار `sendTime: null` در کمپین یعنی ارسال فوری. شکست نهایی‌سازی، پیش‌نویس را
نگه می‌دارد؛ شکست `campaign/submit` آن را حذف می‌کند. جست‌وجو و گیرندگان کمپین
از `page: 1` تا `totalPages` با فیلدهای `items` و `totalCount` صفحه‌بندی می‌شوند؛
اندازه صفحه را سرور تعیین می‌کند. دریافت گیرندگان را پس از `recipientsSeeded: true`
انجام دهید. وضعیت گیرنده کمپین جدول کد جداگانه‌ای از وضعیت تحویل پیام دارد.
مبلغ‌ها به ریال هستند؛ مقدار `reducedCredit` مبلغ کسرشده منهای مبلغ برگشتی است.
زمان `createdAt` کمپین، زمان ساخت است، نه زمان درخواستی `sendTime`.
خالی بودن `scheduledAt` پاسخ را به معنی ارسال فوری نگیرید؛ وضعیت کمپین را
بررسی کنید. پایان پردازش به معنی تحویل به همه گیرندگان نیست؛ وضعیت هر گیرنده را
ببینید. جست‌وجوی کمپین، کمپین‌های ساخته‌شده با API را فهرست می‌کند، نه لزوماً
همه کمپین‌های ساخته‌شده در پنل حساب.

### آزمون نسخه ۴ بدون ارسال عملیاتی

از نمونه دلخواه نسخه ۴ یک کپی بگیرید و پیشوند نشانی
`https://www.payam-resan.com/uapi/v4` را با
`https://www.payam-resan.com/uapi/v4/sandbox` جایگزین کنید؛ مسیر متد و پارامترهای
نشانی را نگه دارید. متغیرهای محیطی لازم را تنظیم و کپی را با پاورشل اجرا کنید.

محیط sandbox پیام واقعی نمی‌فرستد و اعتباری کم نمی‌کند. متد `SendMultiple`
در این محیط پشتیبانی نمی‌شود؛ دریافت HTTP `404` یا `405` موفقیت آزمون نیست.
دیگر پاسخ‌های ناموفق HTTP یا پاکت پاسخ نامعتبر یا خالی، شکست آزمون محسوب
می‌شوند. آزمون sandbox کلید، مجوز یا تحویل پیام در محیط عملیاتی را ثابت نمی‌کند.

---

## ویندوز پاورشل ۵.۱ یا پاورشل ۷

هر دو. ولی سه چیز در نمونه‌ها هست که فقط به‌خاطر ۵.۱ آنجاست، و اگر برشان
دارید روی ۷ همچنان کار می‌کند و روی ۵.۱ خراب می‌شود:

**فایل‌ها با BOM ذخیره شده‌اند.** ویندوز پاورشل ۵.۱ فایل بدون BOM را با
کدپیج ANSI سیستم می‌خواند، پس متن فارسی داخل اسکریپت خراب می‌شود و گاهی اصلاً
پارس نمی‌شود. پاورشل ۷ فرض را بر UTF-8 می‌گذارد و اهمیتی نمی‌دهد؛ همین باعث
می‌شود این ایراد به‌راحتی و بی‌سروصدا وارد شود. اسکریپت `check-encoding.sh`
نگهبانش است.

**بدنه به‌صورت بایت فرستاده می‌شود، نه رشته.** در ۵.۱ اگر رشته بدهید،
`Invoke-RestMethod` آن را با کدپیج پیش‌فرض می‌فرستد و پیامک فارسی به‌شکل
علامت سؤال به گوشی می‌رسد:

```powershell
-Body ([System.Text.Encoding]::UTF8.GetBytes($payload))
```

**پارامتر `-Depth` روی `ConvertTo-Json` حذف نشود.** عمق پیش‌فرض در ۵.۱ برابر
۲ است، پس `recipients` بی‌صدا به رشته‌ای مثل
`System.Collections.Hashtable` تبدیل می‌شود و سرویس خطای نامفهوم می‌دهد.

خط `Tls12` هم برای ویندوزهای قدیمی‌تر است که هنوز TLS 1.0 را پیش‌فرض
می‌گیرند و اتصال به سرویس را رد می‌کنند.

## اجرا از Task Scheduler

مخاطب اصلی این مخزن ادمین ویندوز سرور است، و آنجا اسکریپت معمولاً از
زمان‌بند اجرا می‌شود نه از کنسول. دو نکته:

کلید را در متغیر محیطی **سطح ماشین** بگذارید، نه در خود تسک و نه در کد:

```powershell
[Environment]::SetEnvironmentVariable('PAYAM_RESAN_API_KEY', '123456-XXX', 'Machine')
```

و سیاست اجرا را برای همان فراخوانی بدهید، نه به‌صورت دائمی روی سیستم:

```
powershell.exe -NoProfile -ExecutionPolicy Bypass -File C:\scripts\send-bulk.ps1
```

## استفاده از نمونه‌های نسخه ۴ در پروژه خودتان

نمونه‌ها به هیچ چیز این مخزن وابسته نیستند؛ کپی‌کردن فایل دلخواه داخل پروژه
کافی است. اگر چند متد را کنار هم لازم دارید، بدنه هر فایل را داخل یک `function`
بگذارید و کلید را پارامتر بگیرید. بدنه بایتی UTF-8، عمق JSON و تنظیم TLS را
هنگام کپی نگه دارید.

`Invoke-RestMethod` برای خطای HTTP یا قطع ارتباط استثنا می‌دهد. در برنامه‌ای
که باید به کار ادامه بدهد، آن را با `try`/`catch` مدیریت کنید. پس از timeout
ارسال، نتیجه نامعلوم است؛ اگر متد شناسه پی‌گیری می‌پذیرد، پیش از ارسال دوباره
`StatusByUserTraceId` را استعلام کنید. نمونه‌های مستقل در شکست API با کد خروج
`1` متوقف می‌شوند.

---

## نسخه ۳ برای سازگاری و مراجعه

اتصال‌های موجود می‌توانند از [examples/v3/](examples/v3/) با نشانی پایه
`https://www.payam-resan.com/api/V3` استفاده کنند. برای بررسی کلید و اتصال بدون
ارسال پیام:

```powershell
.\examples\v3\account-info.ps1
```

### متدهای نسخه ۳ (V3)

<div dir="rtl">

| نمونه | روش HTTP و مسیر | کار |
|---|---|---|
| [account-info.ps1](examples/v3/account-info.ps1) | `POST /AccountInfo` | اعتبار و خطوط فعال |
| [send.ps1](examples/v3/send.ps1) | `GET /Send` | یک متن به یک یا چند شماره، با GET |
| [send-bulk.ps1](examples/v3/send-bulk.ps1) | `POST /SendBulk` | یک متن به چند گیرنده، با شناسه پی‌گیری |
| [send-multiple.ps1](examples/v3/send-multiple.ps1) | `POST /SendMultiple` | متن متفاوت برای هر گیرنده |
| [send-token-single.ps1](examples/v3/send-token-single.ps1) | `POST /SendTokenSingle` | ارسال قالب به یک شماره |
| [send-token-single-get.ps1](examples/v3/send-token-single-get.ps1) | `GET /SendTokenSingle` | همان، با GET |
| [send-token-single-concat-param.ps1](examples/v3/send-token-single-concat-param.ps1) | `POST /SendTokenSingleConcatParam` | ارسال قالب با پارامترها در یک رشته |
| [send-token-single-concat-param-get.ps1](examples/v3/send-token-single-concat-param-get.ps1) | `GET /SendTokenSingleConcatParam` | همان، با GET |
| [send-token-multi.ps1](examples/v3/send-token-multi.ps1) | `POST /SendTokenMulti` | یک قالب، چند گیرنده |
| [token-list.ps1](examples/v3/token-list.ps1) | `POST /TokenList` | فهرست قالب‌ها و وضعیت تأییدشان |
| [status-by-id.ps1](examples/v3/status-by-id.ps1) | `POST /StatusById` | وضعیت با شناسه سامانه |
| [status-by-user-trace-id.ps1](examples/v3/status-by-user-trace-id.ps1) | `POST /StatusByUserTraceId` | وضعیت با شناسه خودتان |
| [get-inbox.ps1](examples/v3/get-inbox.ps1) | `POST /GetInbox` | پیامک‌های رسیده به خطوط شما |

</div>

نسخه ۳ از `ApiKey`، `Success`، `ErrorCode`، `Error` و `Result` استفاده می‌کند.
هر ۱۳ عملیات پاسخ‌های HTTP `200`، `429` و خطای پیش‌فرض را مستند کرده‌اند؛ خطای
HTTP ممکن است پاکت معمول را نداشته باشد. هر نمونه پیش از بررسی موفقیت، نوع
`Success` را اعتبارسنجی می‌کند. `ErrorCode` فقط در شکست معنا دارد.

برای ارسال عملیاتی نسخه ۳، `SendBulk` را به `Send` با GET ترجیح بدهید. شماره
گیرنده صفر ابتدایی ندارد: `9121112222` یا `989121112222`. سقف هر درخواست در
`SendBulk`، `SendMultiple` و `SendTokenMulti` برابر ۹۹ گیرنده است. هرجا ورودی
`UserTraceId` وجود دارد، شناسه عددی یکتا بفرستید. `SendTokenSingle` شناسه
پی‌گیری ورودی ندارد؛ برای پی‌گیری از `SendTokenMulti` با یک گیرنده استفاده کنید.
`SendTokenSingleConcatParam` هم ورودی شناسه پی‌گیری ندارد و فیلد پاسخ آن nullable است.

در `SendTokenSingleConcatParam` به‌جای `p1` تا `p10`، مقدارها به ترتیب جای‌گاه
در رشته `p` با جداکننده `;` فرستاده می‌شوند. نمونه‌ها برای قالب `postcode`،
مقدار `BARCODE-AAA;شیراز` را برای `{1}` و `{2}` می‌فرستند. در نمونه‌های GET،
`EscapeDataString` دقیقاً یک بار encode می‌کند؛ متن را پیش از آن encode نکنید.

کدهای تحویل `0`، `1`، `2`، `3` و `10` یعنی هنوز در راه است. هر چند دقیقه
استعلام کنید و روی `StatusCode` شرط بگذارید، نه متن فارسی `Status`. پس از نتیجه
نامعلوم، `StatusByUserTraceId` را بپرسید؛ کد `8` یعنی شناسه پیدا نشد.
**متد `GetInbox` نسخه ۳ همه پیام‌های برگشتی را برای همیشه حذف می‌کند.** در کار
زمان‌بندی‌شده، آن‌ها را در همان اجرا ذخیره کنید. نام فیلد فرستنده `Form` است.

برای آزمون نسخه ۳، در یک کپی از نمونه، `/api/V3/` را با `/api/V3SandBox/`
عوض کنید. sandbox پیام نمی‌فرستد و اعتبار کم نمی‌کند؛ هر کلیدی را می‌پذیرد و
اعتبار، خطوط و قالب‌های ساختگی برمی‌گرداند. `TokenList` در آن پیاده شده است.
موفقیت این محیط، کلید عملیاتی یا اطلاعات واقعی حساب را تأیید نمی‌کند.

---

## امنیت کلید

کلید یک راز است. در مخزن کد، در جاوااسکریپت مرورگر و در بسته اپلیکیشن موبایل
نباید قرار بگیرد. جای آن متغیر محیطی است، همان‌طور که همه نمونه‌ها می‌خوانندش.

اگر کلیدی لو رفت، از پنل یکی تازه بسازید. کلید حذف‌شده برنمی‌گردد.

## ساختار

<div dir="rtl">

| مسیر | چه چیزی دارد |
|---|---|
| [examples/v4/](examples/v4/) | ۲۶ نمونه مستقل نسخه ۴؛ پیشنهادی برای اتصال‌های تازه |
| [examples/v3/](examples/v3/) | ۱۳ نمونه مستقل نسخه ۳ برای سازگاری و مراجعه |
| [check-encoding.sh](check-encoding.sh) | بررسی BOM در اسکریپت‌های همه نسخه‌ها |
| [.env.example](.env.example) | نمونه متغیرهای محیطی |

</div>

پوشه‌های نسخه‌دار، نمونه‌های نسخه ۴ و ۳ را جدا نگه می‌دارند.

## مستندات و پشتیبانی

راهنمای کامل وب‌سرویس در [docs.payam-resan.com](https://docs.payam-resan.com)
است. توصیف ماشین‌خوان OpenAPI هم در
[sms-webservice-spec](https://github.com/Mojeshahr/sms-webservice-spec).

سؤال یا خطایی هست؟ [issue باز کنید](https://github.com/Mojeshahr/powershell-sms-webservice/issues)
یا با [پشتیبانی](https://payam-resan.com) تماس بگیرید.

## مجوز

منتشرشده با مجوز MIT. متن کامل در [`LICENSE`](LICENSE).

<br>
<div align="center">
  <sub>
    <img src=".github/assets/logo.svg" width="16" height="16" alt="" align="top">
    &nbsp;<b>پنل پیامکی پیام رسان - موج شهر</b>&nbsp;
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset=".github/assets/mojeshahr-dark.svg">
      <img src=".github/assets/mojeshahr-light.svg" width="16" height="16" alt="" align="top">
    </picture>
  </sub>
  <br>
  <sub>
    <a href="https://payam-resan.com">payam-resan.com</a>
    &nbsp;·&nbsp;
    <a href="https://mojeshahr.ir">mojeshahr.ir</a>
  </sub>
</div>
