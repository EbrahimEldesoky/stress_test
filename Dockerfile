FROM python:3.12-slim

WORKDIR /app

# تثبيت التبعيات وملفات النظام الضرورية
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# نقل السكريبت داخل الحاوية
COPY main.py .

# أمر التشغيل التلقائي عند بدء الحاوية
CMD ["python3", "main.py"]
