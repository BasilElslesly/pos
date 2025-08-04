#!/bin/bash

# سكريپت تشغيل نظام نقطة البيع المتكامل
# POS System Startup Script

echo "🏪 نظام نقطة البيع المتكامل"
echo "Integrated POS System"
echo "=" * 50

# التحقق من وجود Python
if ! command -v python3 &> /dev/null; then
    echo "❌ Python 3 غير مثبت. يرجى تثبيت Python 3.8 أو أحدث"
    echo "❌ Python 3 is not installed. Please install Python 3.8 or newer"
    exit 1
fi

echo "✅ تم العثور على Python: $(python3 --version)"

# التحقق من وجود البيئة الافتراضية
if [ ! -d "pos_env" ]; then
    echo "🔧 إنشاء البيئة الافتراضية..."
    echo "🔧 Creating virtual environment..."
    python3 -m venv pos_env
    
    if [ $? -ne 0 ]; then
        echo "❌ فشل في إنشاء البيئة الافتراضية"
        echo "❌ Failed to create virtual environment"
        exit 1
    fi
fi

# تفعيل البيئة الافتراضية
echo "🔄 تفعيل البيئة الافتراضية..."
echo "🔄 Activating virtual environment..."
source pos_env/bin/activate

# تثبيت المتطلبات
echo "📦 تثبيت المتطلبات..."
echo "📦 Installing requirements..."
pip install -r requirements.txt

if [ $? -ne 0 ]; then
    echo "❌ فشل في تثبيت المتطلبات"
    echo "❌ Failed to install requirements"
    exit 1
fi

echo "✅ تم تثبيت جميع المتطلبات بنجاح"
echo "✅ All requirements installed successfully"

# تشغيل النظام
echo ""
echo "🚀 تشغيل نظام نقطة البيع..."
echo "🚀 Starting POS System..."
echo ""
echo "📱 الرابط: http://localhost:5001"
echo "📱 URL: http://localhost:5001"
echo ""
echo "🔐 بيانات الدخول:"
echo "🔐 Login credentials:"
echo "   اسم المستخدم / Username: admin"
echo "   كلمة المرور / Password: 3110"
echo ""
echo "💡 للإيقاف اضغط Ctrl+C"
echo "💡 To stop press Ctrl+C"
echo "=" * 50

python simple_pos.py
