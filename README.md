# pricing-master

نسخة خاصة من تطبيق قائمة الأسعار، مبنية على واجهة `lastlat.html` المرفقة، مع تجهيزها للانتقال إلى نظام متعدد الفروع على Supabase.

## الأدوار المخططة

- `app_admin`: مدير التطبيق العام.
- `branch_manager`: مدير فرع بصلاحيات إدارة فرعه فقط.
- `viewer`: مستخدم قراءة فقط.

## ما تم تجهيزه في هذه النسخة

- نقل الواجهة إلى `index.html`.
- الحفاظ على البحث، الفئات، الفواتير، التسعير، الوضع الليلي، والعمل المحلي.
- إزالة رابط ومفتاح Supabase القديمين من الكود.
- إضافة `supabase-config.example.js` كقالب إعداد.
- إضافة مخطط قاعدة البيانات الكامل وسياسات RLS في `SUPABASE_SCHEMA.sql`.
- إضافة برومبت عربي مفصل في `SUPABASE_AI_PROMPT.md` لتنفيذ قاعدة البيانات واختبار عزل الفروع.
- إضافة `.gitignore` لمنع رفع مفاتيح الخدمة والملفات السرية.

## الخطوة المطلوبة بعد إنشاء مشروع Supabase

1. أنشئ مشروع Supabase جديداً.
2. شغّل `SUPABASE_SCHEMA.sql` في SQL Editor.
3. أنشئ مستخدم مدير التطبيق من Authentication.
4. عدّل profile الخاص به إلى `app_admin` كما هو موضح في SQL والبرومبت.
5. انسخ `supabase-config.example.js` إلى `supabase-config.js` وضع Project URL وAnon Key.
6. أضف هذا السطر داخل `index.html` قبل كود التطبيق الرئيسي:

```html
<script src="supabase-config.js"></script>
```

7. استخدم `SUPABASE_AI_PROMPT.md` مع نموذج متصل بـSupabase لإكمال تهيئة البيانات والمستخدمين واختبارات RLS.

## تنبيه مهم

GitHub Pages لا ينفذ Backend. ملف Supabase config يحتوي على Anon Key عام فقط، والحماية تعتمد على RLS داخل Supabase. لا تضع `service_role` key في هذا المستودع أو في `index.html`.

النسخة الحالية محفوظة كواجهة وتجهيز اتصال. بعد تنفيذ مخطط Supabase يجب إكمال ربط واجهة تسجيل الدخول بملف `profiles` لإظهار كل دور على واجهته المناسبة، ثم اختبار الحالات الثلاث: مدير التطبيق، مدير الفرع، ومستخدم القراءة.
