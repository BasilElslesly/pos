# 🚀 دليل التثبيت والتشغيل
## Installation and Setup Guide

### 📋 المتطلبات الأساسية | Prerequisites

#### 🐍 Python
- Python 3.8 أو أحدث
- pip3 (مدير حزم Python)

#### 💻 نظام التشغيل
- Windows 10/11
- macOS 10.15+
- Linux (Ubuntu 18.04+, CentOS 7+)

### 🔧 طرق التثبيت | Installation Methods

#### 1️⃣ التشغيل السريع (موصى به)
```bash
# تحميل المشروع
git clone <repository-url>
cd pos

# تشغيل السكريبت المحسن
chmod +x start_enhanced.sh
./start_enhanced.sh
```

#### 2️⃣ التثبيت اليدوي
```bash
# تثبيت المتطلبات
pip3 install -r requirements.txt

# إعداد قاعدة البيانات
python3 -c "from simple_pos import init_db; init_db()"

# تشغيل النظام
python3 run.py
```

#### 3️⃣ استخدام البيئة الافتراضية
```bash
# إنشاء البيئة الافتراضية
python3 -m venv pos_env

# تفعيل البيئة (Linux/Mac)
source pos_env/bin/activate

# تفعيل البيئة (Windows)
pos_env\Scripts\activate

# تثبيت المتطلبات
pip install -r requirements.txt

# تشغيل النظام
python run.py
```

### 🌐 الوصول للنظام | System Access

بعد التشغيل الناجح:
1. افتح المتصفح
2. انتقل إلى: `http://localhost:5001`
3. استخدم بيانات الدخول:
   - **اسم المستخدم:** admin
   - **كلمة المرور:** 3110

### ✅ اختبار النظام | System Testing

#### 🧪 اختبار سريع
1. **تسجيل الدخول:** تأكد من إمكانية تسجيل الدخول
2. **إضافة منتج:** اذهب إلى المنتجات وأضف منتج جديد
3. **إضافة عميل:** اذهب إلى العملاء وأضف عميل جديد
4. **إجراء مبيعة:** استخدم نقطة البيع لإجراء عملية بيع
5. **طباعة فاتورة:** اختبر طباعة الفاتورة
6. **دفع جزئي:** اختبر الدفع الجزئي من المدفوعات

#### 🔍 اختبار APIs
```bash
# اختبار تسجيل الدخول
curl -X POST http://localhost:5001/login \
  -H "Content-Type: application/json" \
  -d '{"username":"admin","password":"3110"}' \
  -c cookies.txt

# اختبار جلب المنتجات
curl -X GET http://localhost:5001/api/products -b cookies.txt

# اختبار جلب العملاء
curl -X GET http://localhost:5001/api/customers -b cookies.txt
```

### 🛠️ استكشاف الأخطاء | Troubleshooting

#### ❌ مشاكل شائعة

**1. خطأ في تثبيت المتطلبات**
```bash
# تحديث pip
pip3 install --upgrade pip

# إعادة تثبيت المتطلبات
pip3 install -r requirements.txt --force-reinstall
```

**2. خطأ في قاعدة البيانات**
```bash
# حذف قاعدة البيانات القديمة
rm pos_system.db

# إعادة إنشاء قاعدة البيانات
python3 -c "from simple_pos import init_db; init_db()"
```

**3. خطأ في المنفذ**
```bash
# التحقق من المنافذ المستخدمة
netstat -tulpn | grep :5001

# قتل العملية إذا كانت تعمل
pkill -f "python.*simple_pos"
```

**4. مشاكل الأذونات (Linux/Mac)**
```bash
# إعطاء أذونات التنفيذ
chmod +x start_enhanced.sh
chmod +x start.sh

# تشغيل بصلاحيات المستخدم
./start_enhanced.sh
```

### 🔒 الأمان | Security

#### 🛡️ إعدادات الأمان الموصى بها
1. **تغيير كلمة المرور الافتراضية**
2. **استخدام HTTPS في الإنتاج**
3. **تحديث النظام بانتظام**
4. **عمل نسخ احتياطية من قاعدة البيانات**

#### 💾 النسخ الاحتياطي
```bash
# نسخ احتياطي لقاعدة البيانات
cp pos_system.db backup_$(date +%Y%m%d_%H%M%S).db

# استعادة النسخة الاحتياطية
cp backup_YYYYMMDD_HHMMSS.db pos_system.db
```

### 📞 الدعم | Support

#### 🆘 في حالة المشاكل
1. تحقق من ملف السجلات
2. راجع قسم استكشاف الأخطاء
3. تأكد من تثبيت جميع المتطلبات
4. تواصل مع فريق الدعم

#### 📧 معلومات الاتصال
- **البريد الإلكتروني:** support@pos-system.com
- **الهاتف:** +966-XX-XXX-XXXX
- **الموقع:** www.pos-system.com

---

**تم إعداد هذا الدليل لضمان تشغيل سلس وآمن للنظام** 🔧
