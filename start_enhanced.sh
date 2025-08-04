#!/bin/bash

# نظام نقطة البيع - سكريبت التشغيل المحسن
# POS System - Enhanced Start Script

# ألوان للنص
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
PURPLE='\033[0;35m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

# دالة لطباعة رسائل ملونة
print_colored() {
    echo -e "${2}${1}${NC}"
}

# دالة للتحقق من نجاح الأوامر
check_success() {
    if [ $? -eq 0 ]; then
        print_colored "✅ $1" $GREEN
    else
        print_colored "❌ فشل في $1" $RED
        exit 1
    fi
}

clear
print_colored "🚀 نظام نقطة البيع المتكامل" $CYAN
print_colored "=================================" $BLUE
print_colored "📅 $(date)" $YELLOW
echo

# التحقق من وجود Python
print_colored "🔍 التحقق من Python..." $BLUE
if command -v python3 &> /dev/null; then
    PYTHON_VERSION=$(python3 --version)
    print_colored "✅ تم العثور على $PYTHON_VERSION" $GREEN
else
    print_colored "❌ Python3 غير مثبت. يرجى تثبيت Python3 أولاً" $RED
    exit 1
fi

# التحقق من وجود pip
print_colored "🔍 التحقق من pip..." $BLUE
if command -v pip3 &> /dev/null; then
    print_colored "✅ pip3 متوفر" $GREEN
else
    print_colored "❌ pip3 غير مثبت. يرجى تثبيت pip3 أولاً" $RED
    exit 1
fi

# التحقق من المتطلبات
print_colored "📋 التحقق من المتطلبات..." $BLUE
if [ ! -f "requirements.txt" ]; then
    print_colored "❌ ملف requirements.txt غير موجود" $RED
    exit 1
fi

# تثبيت المتطلبات
print_colored "📥 تثبيت المتطلبات..." $BLUE
pip3 install -r requirements.txt > /dev/null 2>&1
check_success "تثبيت المتطلبات"

# التحقق من ملفات النظام
print_colored "🔍 التحقق من ملفات النظام..." $BLUE
required_files=("simple_pos.py" "run.py" "templates" "static")
for file in "${required_files[@]}"; do
    if [ -e "$file" ]; then
        print_colored "✅ $file موجود" $GREEN
    else
        print_colored "❌ $file غير موجود" $RED
        exit 1
    fi
done

# إنشاء قاعدة البيانات
print_colored "🗄️ إعداد قاعدة البيانات..." $BLUE
python3 -c "from simple_pos import init_db; init_db()" > /dev/null 2>&1
check_success "إعداد قاعدة البيانات"

echo
print_colored "🎉 تم إعداد النظام بنجاح!" $GREEN
print_colored "=================================" $BLUE
print_colored "📱 الرابط: http://localhost:5001" $CYAN
print_colored "🔐 بيانات الدخول:" $YELLOW
print_colored "   اسم المستخدم: admin" $YELLOW
print_colored "   كلمة المرور: 3110" $YELLOW
print_colored "=================================" $BLUE
print_colored "💡 للإيقاف: اضغط Ctrl+C" $PURPLE
echo

# تشغيل التطبيق
print_colored "🚀 تشغيل نظام نقطة البيع..." $GREEN
python3 run.py
