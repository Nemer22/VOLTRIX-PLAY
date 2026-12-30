# VOLTRIX PLAY

واجهة Telegram Mini App أولية قابلة للنشر كملفات ثابتة.

## الملفات
- `index.html`: هيكل الواجهة.
- `styles.css`: التصميم المتجاوب.
- `app.js`: اللغة والألعاب الأولية.
- `manifest.json`: إعدادات PWA.

## رفع الملفات
ارفع الملفات الأربعة إلى جذر مستودع `VOLTRIX-PLAY` على GitHub، ثم فعّل GitHub Pages من Settings → Pages → Deploy from a branch → `main` → `/ (root)`.

## ربط البوت
بعد نشر GitHub Pages، انسخ رابط HTTPS الناتج وضعه في متغير `APP_URL` داخل إعدادات بوت Telebot Creator.

## تنبيه تقني مهم
هذه نسخة واجهة أولية تعمل محليًا في المتصفح. لا تمنح VLT أو XP حقيقية، ولا تتحقق من Telegram `initData` على الخادم. لا تضف مكافآت أو إعلانات مدفوعة قبل إنشاء Backend موثوق يتحقق من `initData` ويعالج النتائج والمكافآت على الخادم مع منع إعادة الاستخدام. GitHub Pages يستضيف ملفات ثابتة فقط.
