# خدمت‌جو — نسخه نمایشی اندروید

این پروژه فقط نمونه رابط کاربری Flutter است و هیچ اتصال پرداختی، زرین‌پال یا سرور عملیاتی ندارد.

## قابلیت‌های نمایشی
- صفحه اصلی خدمت‌جو
- انتخاب شهر
- دسته‌بندی خدمات
- فرم نمونه ثبت درخواست
- دکمه ثبت رایگان کسب‌وکار (نمایشی)

## ساخت APK با GitHub Actions
1. این ZIP را استخراج کنید.
2. تمام محتویات پوشه را در یک مخزن جدید GitHub بارگذاری کنید.
3. از زبانه Actions، workflow با نام `Build Khedmatjoo Demo APK` را اجرا کنید.
4. پس از اتمام موفق اجرا، فایل `khedmatjoo-demo-apk` را در بخش Artifacts دریافت کنید.
5. فایل ZIP دانلودشده را باز کنید؛ `app-release.apk` داخل آن است.

## ساخت محلی
در رایانه‌ای که Flutter و Android SDK نصب دارد:
```bash
cd mobile
flutter create --platforms=android --org ir.khedmatjoo .
flutter pub get
flutter build apk --release
```

خروجی: `mobile/build/app/outputs/flutter-apk/app-release.apk`

این نسخه برای ارزیابی ظاهر و جریان اولیه اپ است؛ داده‌ها ذخیره یا به سرور ارسال نمی‌شوند.


آخرین به‌روزرسانی: فایل‌های نسخه نمایشی در مخزن بارگذاری شدند.
