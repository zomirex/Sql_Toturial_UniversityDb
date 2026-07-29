# 🎓 SQL Server University Database

تمرین جامع SQL Server برای طراحی، پیاده‌سازی و مدیریت یک پایگاه داده دانشگاهی. این پروژه تمامی مباحث اصلی SQL Server از طراحی دیتابیس تا مباحث پیشرفته مانند **Stored Procedure، Function، Trigger، CTE، Transaction و Index** را پوشش می‌دهد(مباحث پایه و ابتدایی گفته نشده).

---

## 📚 سرفصل‌ها

* طراحی پایگاه داده (Database Design)
* درج اطلاعات (Data Seeding)
* Queryهای پایه و پیشرفته
* انواع JOIN
* View
* Stored Procedure
* Function
* CTE
* Trigger
* Index
* Transaction
* سوالات تحلیلی SQL Server

---

# 🗄️ بخش اول - طراحی پایگاه داده

پایگاه داده‌ای با نام **UniversityDB** ایجاد نمایید.

## 📌 Tables

### Students

| Column       | Type                       |
| ------------ | -------------------------- |
| StudentId    | INT IDENTITY PRIMARY KEY   |
| FirstName    | NVARCHAR(100)              |
| LastName     | NVARCHAR(100)              |
| BirthDate    | DATE                       |
| Email        | NVARCHAR(200) UNIQUE       |
| RegisterDate | DATETIME DEFAULT GETDATE() |
| DepartmentId | INT                        |

---

### Departments

| Column         | Type                     |
| -------------- | ------------------------ |
| DepartmentId   | INT IDENTITY PRIMARY KEY |
| DepartmentName | NVARCHAR(100)            |

---

### Professors

| Column       | Type                     |
| ------------ | ------------------------ |
| ProfessorId  | INT IDENTITY PRIMARY KEY |
| FirstName    | NVARCHAR(100)            |
| LastName     | NVARCHAR(100)            |
| DepartmentId | INT                      |

---

### Courses

| Column       | Type                              |
| ------------ | --------------------------------- |
| CourseId     | INT IDENTITY PRIMARY KEY          |
| CourseName   | NVARCHAR(100)                     |
| Units        | INT CHECK (Units BETWEEN 1 AND 4) |
| DepartmentId | INT                               |
| ProfessorId  | INT                               |

---

### Enrollments

| Column       | Type                     |
| ------------ | ------------------------ |
| EnrollmentId | INT IDENTITY PRIMARY KEY |
| StudentId    | INT                      |
| CourseId     | INT                      |
| EnrollDate   | DATE                     |
| Grade        | DECIMAL(4,2)             |

---

# 📝 بخش دوم - درج اطلاعات

حداقل داده‌های زیر را وارد نمایید:

* ✅ 5 Department
* ✅ 8 Professor
* ✅ 20 Student
* ✅ 10 Course
* ✅ 50 Enrollment

---

# 🔍 بخش سوم - Query

1. نمایش تمام دانشجویان
2. نمایش دانشجویان متولد بعد از سال 2000
3. نمایش دانشجویانی که ایمیل ندارند
4. تعداد دانشجویان هر رشته
5. میانگین نمرات هر دانشجو
6. بیشترین نمره هر درس
7. دانشجویانی که بیش از یک درس انتخاب کرده‌اند
8. سه دانشجوی برتر هر رشته (ROW_NUMBER)
9. معدل دانشجویان بالاتر از 15 (HAVING)
10. استادانی که بیش از دو درس تدریس می‌کنند
11. تعداد دانشجویان هر درس
12. دانشجویانی که هیچ درسی انتخاب نکرده‌اند
13. درس‌هایی که هیچ دانشجویی ندارند
14. به‌روزرسانی نمره دانشجو
15. حذف ثبت‌نام‌های دارای نمره کمتر از 10

---

# 🔗 بخش چهارم - JOIN

پیاده‌سازی انواع Join:

* Inner Join
* Left Join
* Right Join
* Full Join

نمایش اطلاعات:

* دانشجو
* درس
* استاد
* رشته

---

# 👁️ بخش پنجم - View

### View 1

دانشجویان رشته علوم کامپیوتر

### View 2

میانگین نمرات دانشجویان

---

# ⚙️ بخش ششم - Stored Procedure

### SP 1

ثبت‌نام دانشجو در یک درس

ورودی:

* StudentId
* CourseId

در صورت ثبت‌نام تکراری باید خطا نمایش داده شود.

---

### SP 2

ثبت نمره دانشجو

ورودی:

* StudentId
* CourseId
* Grade

---

### SP 3

نمایش کارنامه دانشجو

ورودی:

StudentId

خروجی:

* نام درس
* نمره
* استاد
* تعداد واحد

---

### SP 4 (Advanced)

انتقال دانشجو به رشته دیگر

شرایط:

* استفاده از Transaction
* استفاده از TRY...CATCH
* Rollback در صورت بروز خطا

---

# 🧩 بخش هفتم - Function

## Scalar Function

تابعی که معدل یک دانشجو را برگرداند.

## Table Valued Function

تابعی که لیست دروس یک دانشجو را نمایش دهد.

---

# 📊 بخش هشتم - CTE

### سوال اول

رتبه‌بندی دانشجویان هر رشته براساس معدل

استفاده از:

* CTE
* ROW_NUMBER()

---

### سوال دوم

نمایش دانشجویانی که معدلشان از میانگین رشته خود بیشتر است.

---

### سوال سوم

سه درس با بیشترین تعداد ثبت‌نام.

---

# ⚡ بخش نهم - Trigger

### Trigger 1

در صورت حذف دانشجو، تمامی ثبت‌نام‌های او نیز حذف شوند.

---

### Trigger 2

پس از ثبت یا تغییر نمره، اطلاعات زیر در جدول **LogGrades** ذخیره گردد:

* StudentId
* Grade
* تاریخ تغییر
* کاربر ثبت‌کننده

---

# 🚀 بخش دهم - Index

برای ستون‌های زیر Index ایجاد نمایید:

* Email
* StudentId
* CourseId

سپس زمان اجرای Query قبل و بعد از ایجاد Index را مقایسه کنید.

---

# 🔄 بخش یازدهم - Transaction

انتخاب واحد دانشجو را داخل یک Transaction انجام دهید.

اگر مجموع واحدها از **20** بیشتر شد:

* عملیات Rollback شود.
* هیچ داده‌ای ثبت نگردد.

---

# 📖 بخش دوازدهم - سوالات تحلیلی

1. تفاوت DELETE و TRUNCATE چیست؟
2. تفاوت VIEW و TABLE چیست؟
3. تفاوت Stored Procedure و Function چیست؟
4. تفاوت Clustered Index و NonClustered Index چیست؟
5. تفاوت CTE و Temporary Table چیست؟
6. تفاوت UNION و UNION ALL چیست؟
7. تفاوت INNER JOIN و LEFT JOIN چیست؟
8. مزیت استفاده از Transaction چیست؟

---

# 🎯 اهداف پروژه

در پایان این پروژه انتظار می‌رود بتوانید:

* طراحی اصولی پایگاه داده
* تعریف کلیدهای اصلی و خارجی
* نوشتن Queryهای حرفه‌ای
* استفاده از انواع JOIN
* ایجاد View و Function
* طراحی Stored Procedure
* استفاده از Transaction
* کار با Trigger
* بهینه‌سازی با Index
* پیاده‌سازی CTE و Window Functions
* تحلیل و بهینه‌سازی عملکرد SQL Server

---

## 🛠️ Technologies

* Microsoft SQL Server
* T-SQL
* SQL Server Management Studio (SSMS)

---

## 📄 License

This project is created for educational purposes and university SQL practice.
