# -*- coding: utf-8 -*-
"""
Generate a beautifully formatted, colorful, RTL PDF report
listing all remaining curriculum materials to be provided for Rafiq AI.
"""

import os
import subprocess

html_content = """<!DOCTYPE html>
<html lang="ar" dir="rtl">
<head>
<meta charset="UTF-8">
<title>قائمة المواد والكتب المتبقية لمنصة رفيق AI</title>
<style>
  @page {
    size: A4 portrait;
    margin: 8mm 9mm 10mm 9mm;
  }

  * {
    box-sizing: border-box;
    margin: 0;
    padding: 0;
    -webkit-print-color-adjust: exact !important;
    print-color-adjust: exact !important;
  }

  body {
    font-family: 'Segoe UI', Tahoma, 'Cairo', Arial, sans-serif;
    background-color: #ffffff;
    color: #1e293b;
    line-height: 1.45;
    font-size: 9pt;
    direction: rtl;
    text-align: right;
  }

  .container {
    max-width: 100%;
    margin: 0 auto;
    padding: 2px 4px;
  }

  /* Header Section */
  .header {
    background: linear-gradient(135deg, #0f2b48 0%, #1a4971 50%, #2563eb 100%);
    color: #ffffff;
    border-radius: 10px;
    padding: 16px 20px;
    margin-bottom: 12px;
    display: flex;
    justify-content: space-between;
    align-items: center;
    box-shadow: 0 4px 10px rgba(15, 43, 72, 0.12);
  }

  .header-titles h1 {
    font-size: 16pt;
    font-weight: 800;
    margin-bottom: 3px;
    color: #ffffff;
  }

  .header-titles p {
    font-size: 9.5pt;
    color: #cbd5e1;
    font-weight: 500;
  }

  .header-badge {
    background: rgba(255, 255, 255, 0.15);
    border: 1px solid rgba(255, 255, 255, 0.25);
    border-radius: 8px;
    padding: 6px 12px;
    text-align: center;
    min-width: 125px;
  }

  .header-badge .badge-label {
    font-size: 7.5pt;
    color: #facc15;
    font-weight: 700;
  }

  .header-badge .badge-val {
    font-size: 10pt;
    font-weight: 800;
    color: #ffffff;
    margin-top: 2px;
  }

  /* Stats Grid */
  .stats-grid {
    display: grid;
    grid-template-columns: repeat(4, 1fr);
    gap: 8px;
    margin-bottom: 12px;
  }

  .stat-card {
    background: #f8fafc;
    border: 1px solid #e2e8f0;
    border-radius: 6px;
    padding: 8px 10px;
    text-align: center;
    border-top: 3px solid #2563eb;
  }

  .stat-card.emerald { border-top-color: #10b981; }
  .stat-card.amber { border-top-color: #f59e0b; }
  .stat-card.indigo { border-top-color: #6366f1; }

  .stat-num {
    font-size: 13.5pt;
    font-weight: 800;
    color: #0f2b48;
  }

  .stat-label {
    font-size: 7.8pt;
    color: #475569;
    font-weight: 600;
    margin-top: 1px;
  }

  /* Section Styling */
  .section-title {
    font-size: 11.5pt;
    font-weight: 800;
    color: #0f2b48;
    margin: 12px 0 8px 0;
    padding-bottom: 4px;
    border-bottom: 2px solid #e2e8f0;
    display: flex;
    align-items: center;
    gap: 6px;
  }

  .section-title span.indicator {
    display: inline-block;
    width: 6px;
    height: 16px;
    background: #2563eb;
    border-radius: 2px;
  }

  .section-title.urgent span.indicator { background: #dc2626; }
  .section-title.high span.indicator { background: #f59e0b; }
  .section-title.complete span.indicator { background: #10b981; }

  /* Notice Box */
  .notice-box {
    background: #eff6ff;
    border-right: 4px solid #2563eb;
    border-radius: 6px;
    padding: 8px 12px;
    margin-bottom: 10px;
    font-size: 8.8pt;
    color: #1e40af;
  }

  /* Table Styling */
  table.custom-table {
    width: 100%;
    border-collapse: collapse;
    margin-bottom: 12px;
    font-size: 8.5pt;
    page-break-inside: avoid;
    border-radius: 6px;
    overflow: hidden;
  }

  table.custom-table thead tr {
    background: #0f2b48;
    color: #ffffff;
    font-weight: 700;
  }

  table.custom-table th, table.custom-table td {
    padding: 6px 8px;
    text-align: right;
    border: 1px solid #cbd5e1;
  }

  table.custom-table tbody tr:nth-child(even) {
    background-color: #f8fafc;
  }

  /* Priority Badges */
  .badge {
    display: inline-block;
    padding: 2px 6px;
    border-radius: 4px;
    font-size: 7.2pt;
    font-weight: 700;
    white-space: nowrap;
  }

  .badge-p1 {
    background-color: #fee2e2;
    color: #b91c1c;
    border: 1px solid #fca5a5;
  }

  .badge-p2 {
    background-color: #fef3c7;
    color: #b45309;
    border: 1px solid #fcd34d;
  }

  .badge-p3 {
    background-color: #e0e7ff;
    color: #4338ca;
    border: 1px solid #c7d2fe;
  }

  .badge-done {
    background-color: #dcfce7;
    color: #15803d;
    border: 1px solid #86efac;
  }

  .page-break {
    page-break-before: always;
  }

  /* Footer Section */
  .footer {
    margin-top: 14px;
    padding-top: 8px;
    border-top: 1px solid #cbd5e1;
    display: flex;
    justify-content: space-between;
    font-size: 8pt;
    color: #64748b;
  }
</style>
</head>
<body>

<div class="container">

  <!-- Header -->
  <div class="header">
    <div class="header-titles">
      <h1>منصة رفيق AI للطالب اليمني</h1>
      <p>قائمة وحصر المواد والكتب المتبقي توفيرها لاستكمال المنهج المدرسي المعتمد</p>
    </div>
    <div class="header-badge">
      <div class="badge-label">نطاق الاستهداف</div>
      <div class="badge-val">الصف 9 إلى 12 (علمي)</div>
    </div>
  </div>

  <!-- Summary Cards -->
  <div class="stats-grid">
    <div class="stat-card emerald">
      <div class="stat-num">30 كتاباً</div>
      <div class="stat-label">تم رفعها واعتمادها بالكامل</div>
    </div>
    <div class="stat-card">
      <div class="stat-num">118 درساً</div>
      <div class="stat-label">مفهرسة في قاعدة البيانات</div>
    </div>
    <div class="stat-card indigo">
      <div class="stat-num">122 تمريناً</div>
      <div class="stat-label">تدريبات تفاعلية وأمثلة محلولة</div>
    </div>
    <div class="stat-card amber">
      <div class="stat-num">القسم العلمي</div>
      <div class="stat-label">المستهدف في 2 ثانوي و 3 ثانوي</div>
    </div>
  </div>

  <div class="notice-box">
    <strong>توجيه معتمد:</strong> بناءً على توجيهاتكم الكريمة، يستهدف المشروع في الصفين الثاني الثانوي والثالث الثانوي <strong>«القسم العلمي فقط»</strong>، وقد تم إدراج المواد المشتركة واللغوية والشرعية المتاحة فعلياً وربطها بنجاح في قاعدة البيانات دون أي تكرار.
  </div>

  <!-- 1. Third Secondary (Urgent) -->
  <div class="section-title urgent">
    <span class="indicator"></span>
    <span>1. الصف الثالث الثانوي - الشهادة العامة (القسم العلمي) — [أولوية قصوى P1]</span>
  </div>
  <p style="font-size: 8.5pt; color: #475569; margin-bottom: 6px;">
    تعد هذه المواد هي الأهم والأكثر طلباً لطلاب الثانوية العامة في الجمهورية اليمنية وتعتبر العصب التخصصي للقسم العلمي:
  </p>

  <table class="custom-table">
    <thead>
      <tr>
        <th style="width: 5%;">م</th>
        <th style="width: 25%;">المادة الدراسية المطلوبة</th>
        <th style="width: 25%;">الأجزاء / الكتب التفصيلية</th>
        <th style="width: 32%;">ملاحظات المحتوى</th>
        <th style="width: 13%;">مستوى الأولوية</th>
      </tr>
    </thead>
    <tbody>
      <tr>
        <td>1</td>
        <td><strong>الرياضيات (علمي)</strong></td>
        <td>الجزء الأول والجزء الثاني</td>
        <td>التفاضل والتكامل، الجبر والهندسة الفراغية، مبادئ الإحصاء والاحتمالات</td>
        <td><span class="badge badge-p1">أولوية قصوى P1</span></td>
      </tr>
      <tr>
        <td>2</td>
        <td><strong>الفيزياء</strong></td>
        <td>كتاب الفيزياء للثالث الثانوي</td>
        <td>الفيزياء الذرية والنووية، الديناميكا، والتيار المتردد، والإلكترونيات</td>
        <td><span class="badge badge-p1">أولوية قصوى P1</span></td>
      </tr>
      <tr>
        <td>3</td>
        <td><strong>الكيمياء</strong></td>
        <td>كتاب الكيمياء للثالث الثانوي</td>
        <td>الكيمياء الحرارية، الحركية الكيميائية، الكيمياء العضوية، والصناعية</td>
        <td><span class="badge badge-p1">أولوية قصوى P1</span></td>
      </tr>
      <tr>
        <td>4</td>
        <td><strong>الأحياء</strong></td>
        <td>كتاب الأحياء للثالث الثانوي</td>
        <td>الوراثة الجزيئية، التنسيق العصبي والهرموني، والمناعة في الكائنات</td>
        <td><span class="badge badge-p1">أولوية قصوى P1</span></td>
      </tr>
      <tr>
        <td>5</td>
        <td><strong>اللغة العربية (النحو والصرف)</strong></td>
        <td>كتاب النحو والصرف 3 ثانوي</td>
        <td>(المتوفر حالياً فقط الأدب والنصوص والقراءة، وينقص كتاب النحو)</td>
        <td><span class="badge badge-p2">أولوية عالية P2</span></td>
      </tr>
    </tbody>
  </table>

  <!-- Page Break -->
  <div class="page-break"></div>

  <!-- 2. First Secondary -->
  <div class="section-title high">
    <span class="indicator"></span>
    <span>2. الصف الأول الثانوي (الصف المشترك) — [أولوية عالية P2]</span>
  </div>
  <p style="font-size: 8.5pt; color: #475569; margin-bottom: 6px;">
    تم رفع وتضمين المواد الإسلامية الأربعة (القرآن، الإيمان، الحديث، السيرة)، والمتبقي المواد العلمية واللغوية والاجتماعية:
  </p>

  <table class="custom-table">
    <thead>
      <tr>
        <th style="width: 5%;">م</th>
        <th style="width: 25%;">المادة الدراسية المطلوبة</th>
        <th style="width: 25%;">الأجزاء / الكتب التفصيلية</th>
        <th style="width: 32%;">ملاحظات المحتوى</th>
        <th style="width: 13%;">مستوى الأولوية</th>
      </tr>
    </thead>
    <tbody>
      <tr>
        <td>1</td>
        <td><strong>الرياضيات</strong></td>
        <td>الجزء الأول والجزء الثاني</td>
        <td>المجموعات والمنطق، العلاقات والتطبيقات، الجبر وحساب المثلثات والهندسة</td>
        <td><span class="badge badge-p1">أولوية قصوى P1</span></td>
      </tr>
      <tr>
        <td>2</td>
        <td><strong>الفيزياء</strong></td>
        <td>كتاب الفيزياء - الأول الثانوي</td>
        <td>القياس، الحركة والقوة، الحرارة، وخواص المادة</td>
        <td><span class="badge badge-p2">أولوية عالية P2</span></td>
      </tr>
      <tr>
        <td>3</td>
        <td><strong>الكيمياء</strong></td>
        <td>كتاب الكيمياء - الأول الثانوي</td>
        <td>التركيب الذري، الجدول الدوري، والروابط والتفاعلات الكيميائية</td>
        <td><span class="badge badge-p2">أولوية عالية P2</span></td>
      </tr>
      <tr>
        <td>4</td>
        <td><strong>الأحياء</strong></td>
        <td>كتاب الأحياء - الأول الثانوي</td>
        <td>الخلية وتركيبها، الأنسجة، وتصنيف الكائنات الحية والبيئة</td>
        <td><span class="badge badge-p2">أولوية عالية P2</span></td>
      </tr>
      <tr>
        <td>5</td>
        <td><strong>اللغة العربية</strong></td>
        <td>النحو، الأدب والنصوص، القراءة</td>
        <td>كتب اللغة العربية المقررة للصف الأول الثانوي</td>
        <td><span class="badge badge-p2">أولوية عالية P2</span></td>
      </tr>
      <tr>
        <td>6</td>
        <td><strong>اللغة الإنجليزية (Crescent 4)</strong></td>
        <td>كتاب التلميذ + كتاب الأنشطة</td>
        <td>Pupil's Book & Workbook للصف العاشر</td>
        <td><span class="badge badge-p2">أولوية عالية P2</span></td>
      </tr>
      <tr>
        <td>7</td>
        <td><strong>الدراسات الاجتماعية</strong></td>
        <td>التاريخ، الجغرافيا، التربية الوطنية</td>
        <td>كتب الاجتماعيات المقررة للأول الثانوي</td>
        <td><span class="badge badge-p3">أولوية عادية P3</span></td>
      </tr>
    </tbody>
  </table>

  <!-- 3. Second Secondary (Scientific) -->
  <div class="section-title high" style="margin-top: 16px;">
    <span class="indicator"></span>
    <span>3. الصف الثاني الثانوي (القسم العلمي فقط) — [أولوية عالية P2]</span>
  </div>
  <p style="font-size: 8.5pt; color: #475569; margin-bottom: 6px;">
    تم رفع وتضمين المواد اللغوية والإسلامية المتاحة (القرآن، الإيمان، الحديث، السيرة، النحو، الأدب، الإنجليزي)، والمتبقي:
  </p>

  <table class="custom-table">
    <thead>
      <tr>
        <th style="width: 5%;">م</th>
        <th style="width: 25%;">المادة الدراسية المطلوبة</th>
        <th style="width: 25%;">الأجزاء / الكتب التفصيلية</th>
        <th style="width: 32%;">ملاحظات المحتوى</th>
        <th style="width: 13%;">مستوى الأولوية</th>
      </tr>
    </thead>
    <tbody>
      <tr>
        <td>1</td>
        <td><strong>الرياضيات (علمي)</strong></td>
        <td>الجزء الأول والجزء الثاني</td>
        <td>الجبر، المصفوفات والمحددات، حساب المثلثات، مبادئ التفاضل والتكامل</td>
        <td><span class="badge badge-p1">أولوية قصوى P1</span></td>
      </tr>
      <tr>
        <td>2</td>
        <td><strong>الفيزياء</strong></td>
        <td>الجزء الأول والجزء الثاني</td>
        <td>الميكانيكا والمقذوفات، الحركة الدائرية، الموائع المتحركة، والكهرباء</td>
        <td><span class="badge badge-p2">أولوية عالية P2</span></td>
      </tr>
      <tr>
        <td>3</td>
        <td><strong>الكيمياء</strong></td>
        <td>الجزء الأول والجزء الثاني</td>
        <td>الحسابات الكيميائية، المحاليل، الاتزان الكيميائي، وكيمياء العناصر</td>
        <td><span class="badge badge-p2">أولوية عالية P2</span></td>
      </tr>
      <tr>
        <td>4</td>
        <td><strong>الأحياء</strong></td>
        <td>الجزء الأول والجزء الثاني</td>
        <td>التغذية والهضم، التنفس، النقل والدوران، والإحساس في الكائنات</td>
        <td><span class="badge badge-p2">أولوية عالية P2</span></td>
      </tr>
      <tr>
        <td>5</td>
        <td><strong>اللغة العربية (القراءة والمطالعة)</strong></td>
        <td>كتاب القراءة والمطالعة</td>
        <td>كتاب القراءة المقرر للصف الثاني الثانوي</td>
        <td><span class="badge badge-p3">أولوية عادية P3</span></td>
      </tr>
      <tr>
        <td>6</td>
        <td><strong>الأجزاء الثانية للمواد الشرعية والعربية</strong></td>
        <td>القرآن (ج2)، الحديث (ج2)، السيرة (ج2)، النحو (ج2)، الأدب (ج2)</td>
        <td>(في حال وُجدت أجزاء ثانية منفصلة للفصل الدراسي الثاني)</td>
        <td><span class="badge badge-p3">أولوية تكميلية P3</span></td>
      </tr>
    </tbody>
  </table>

  <!-- Page Break -->
  <div class="page-break"></div>

  <!-- 4. Grade 9 (Almost Complete) -->
  <div class="section-title complete">
    <span class="indicator"></span>
    <span>4. الصف التاسع الأساسي — [حالة الاكتمال: شبه مكتمل بنسبة 98%]</span>
  </div>
  <p style="font-size: 8.5pt; color: #475569; margin-bottom: 6px;">
    يعتبر الصف التاسع مكتملاً بالكامل في كافة مواده الأساسية، والناقص فقط جزء واحد تكميلي:
  </p>

  <table class="custom-table">
    <thead>
      <tr>
        <th style="width: 5%;">م</th>
        <th style="width: 25%;">المادة الدراسية</th>
        <th style="width: 25%;">حالة المادة الحالية</th>
        <th style="width: 32%;">المتبقي المطلوب</th>
        <th style="width: 13%;">الحالة</th>
      </tr>
    </thead>
    <tbody>
      <tr>
        <td>1</td>
        <td><strong>التربية الإسلامية</strong></td>
        <td>تم رفع الجزء الأول (137 صفحة)</td>
        <td>الجزء الثاني (إذا كان هناك جزء ثانٍ مستقل للفصل الثاني)</td>
        <td><span class="badge badge-p3">متبقي جزء 2 فقط</span></td>
      </tr>
      <tr>
        <td>2</td>
        <td><strong>الرياضيات</strong></td>
        <td>الجزء الأول + الجزء الثاني</td>
        <td>لا يوجد نواقص — مكتمل 100% (7 وحدات و 18 درساً)</td>
        <td><span class="badge badge-done">مكتمل بالكامل ✓</span></td>
      </tr>
      <tr>
        <td>3</td>
        <td><strong>العلوم</strong></td>
        <td>الجزء الأول + الجزء الثاني</td>
        <td>لا يوجد نواقص — مكتمل 100% (16 وحدة و 53 درساً)</td>
        <td><span class="badge badge-done">مكتمل بالكامل ✓</span></td>
      </tr>
      <tr>
        <td>4</td>
        <td><strong>اللغة العربية</strong></td>
        <td>الجزء الأول + الجزء الثاني</td>
        <td>لا يوجد نواقص — مكتمل 100% (7 وحدات و 14 درساً)</td>
        <td><span class="badge badge-done">مكتمل بالكامل ✓</span></td>
      </tr>
      <tr>
        <td>5</td>
        <td><strong>اللغة الإنجليزية (Crescent 3)</strong></td>
        <td>كتاب التلميذ + كتاب الأنشطة</td>
        <td>لا يوجد نواقص — مكتمل 100%</td>
        <td><span class="badge badge-done">مكتمل بالكامل ✓</span></td>
      </tr>
      <tr>
        <td>6</td>
        <td><strong>القرآن الكريم وعلومه</strong></td>
        <td>كتاب كامل للفصلين</td>
        <td>لا يوجد نواقص — مكتمل 100%</td>
        <td><span class="badge badge-done">مكتمل بالكامل ✓</span></td>
      </tr>
      <tr>
        <td>7</td>
        <td><strong>التاريخ والجغرافيا والوطنية</strong></td>
        <td>3 كتب كاملة للفصلين</td>
        <td>لا يوجد نواقص — مكتمل 100%</td>
        <td><span class="badge badge-done">مكتمل بالكامل ✓</span></td>
      </tr>
    </tbody>
  </table>

  <!-- Recommendations -->
  <div class="notice-box" style="background: #f0fdf4; border-right-color: #10b981; color: #166534; margin-top: 14px;">
    <strong style="font-size: 9.5pt;">المواصفات الفنية المستحسنة للكتب المطلوب إرسالها:</strong><br>
    • <strong>صيغة الملفات:</strong> PDF واضحة، يُفضل أن تكون بنص رقمي قابل للبحث أو مسح ضوئي عالي الدقة (300 DPI فأعلى).<br>
    • <strong>التسمية المعيارية:</strong> يُفضل تسمية الملف باسم المادة والصف والجزء لتسريع فهرستها، مثل: <code>math_12_scientific_part1.pdf</code> أو <code>فيزياء_ثالث_ثانوي.pdf</code>.<br>
    • <strong>الفهرسة الذكية:</strong> سيتم تضمين كل كتاب فور استلامه وبناء وحداته ودروسه وأسئلته التفاعلية ومقاطع الـ RAG الخاصة بمساعد الذكاء الاصطناعي "رفيق" تلقائياً.
  </div>

  <!-- Footer -->
  <div class="footer">
    <div>مشروع «رفيق AI للطالب اليمني» — نظام إدارة وتضمين المناهج التعليمية الذكية</div>
    <div>تاريخ إعداد التقرير: 21 نوفمبر 2026م</div>
  </div>

</div>

</body>
</html>
"""

html_path = os.path.abspath("قائمة_المواد_المتبقية_رفيق_AI.html")
pdf_path = os.path.abspath("قائمة_المواد_المتبقية_رفيق_AI.pdf")

with open(html_path, "w", encoding="utf-8") as f:
    f.write(html_content)

print(f"HTML written to: {html_path}")

chrome_path = r"C:\Program Files\Google\Chrome\Application\chrome.exe"
args = [
    chrome_path,
    "--headless=new",
    "--disable-gpu",
    f"--print-to-pdf={pdf_path}",
    "--no-pdf-header-footer",
    html_path
]

res = subprocess.run(args, capture_output=True, text=True)
if os.path.exists(pdf_path) and os.path.getsize(pdf_path) > 1000:
    print(f"SUCCESS! PDF created at: {pdf_path} (Size: {os.path.getsize(pdf_path)} bytes)")
else:
    print(f"Error compiling PDF: {res.stderr}")
