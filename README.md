# إنجاز ERP — دليل التشغيل الكامل

## هيكل المشروع
```
engaz-erp/
├── index.html
├── vite.config.js
├── package.json           ← Frontend
├── src/
│   ├── main.jsx
│   ├── index.css
│   ├── App.jsx
│   ├── pages/
│   │   ├── Login.jsx
│   │   ├── Dashboard.jsx
│   │   ├── Sales.jsx
│   │   ├── Purchases.jsx
│   │   ├── Inventory.jsx
│   │   ├── Contacts.jsx
│   │   ├── Treasury.jsx
│   │   ├── Reports.jsx
│   │   └── Settings.jsx
│   └── components/
│       └── InvoiceBuilder.jsx
├── server/
│   ├── server.js
│   └── package.json       ← Backend
└── electron/
    └── main.js
```

---

## ① تشغيل النسخة الأونلاين (Web)

### تثبيت Backend:
```bash
cd server
npm install
node server.js
# السيرفر شغال على http://localhost:5000
```

### تشغيل Frontend (تطوير):
```bash
# في مجلد engaz-erp الرئيسي
npm install
npm run dev
# افتح http://localhost:5173
```

### Build للإنتاج:
```bash
npm run build
# الملفات في مجلد dist/
# السيرفر يقدمها تلقائياً من /dist
```

---

## ② تشغيل النسخة الـ Desktop (Electron)

### تثبيت Electron:
```bash
# في المجلد الرئيسي
npm install electron --save-dev
```

### تشغيل في وضع التطوير:
```bash
# في terminal 1: شغّل السيرفر
cd server && npm install && node server.js

# في terminal 2: شغّل Vite
npm run dev

# في terminal 3: شغّل Electron
NODE_ENV=development npx electron electron/main.js
```

### Build تطبيق Desktop:
```bash
npm install electron-builder --save-dev
npm run build
npx electron-builder --win
```

---

## ③ المتغيرات البيئية

### Frontend (.env):
```
VITE_API_URL=http://localhost:5000
```

### Backend (.env أو متغيرات النظام:
```
PORT=5000
DB_PATH=./engaz.db
JWT_SECRET=your-secret-key
```

---

## ④ أول تشغيل

1. ادخل على التطبيق
2. اضغط "شركة جديدة"
3. أدخل اسم الشركة + اسم المستخدم + كلمة المرور
4. **احفظ الكود المكون من 4 أرقام** — هتحتاجه في كل تسجيل دخول
5. ادخل وابدأ الاستخدام!

---

## ⑤ للنشر على سيرفر (Online)

```bash
# مثال على Render.com أو Railway
# 1. ارفع الكود على GitHub
# 2. اعمل Web Service جديد
# 3. Build Command: cd server && npm install
# 4. Start Command: node server/server.js
# 5. أضف متغير: JWT_SECRET=your-secret
# 6. اعمل Static Site للـ Frontend بعد npm run build
```

---

الدعم: info@engaz-erp.site
