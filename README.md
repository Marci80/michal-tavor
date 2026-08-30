# תיק העבודות של מיכל תבור

אתר Astro סטטי, בנוי לשלושה עמודים: בית, לקוחות, צרו קשר. עברית מימין לשמאל, עם כפתור מעבר לאנגלית.

## העלאה ל-GitHub Pages

1. צרי מאגר חדש בגיטהאב בשם `michal-tavor` (ציבורי).
2. העלי אליו את כל תוכן התיקייה הזאת (כולל התיקייה המוסתרת `.github`).
3. במאגר: **Settings → Pages → Build and deployment → Source** ובחרי **GitHub Actions**.
4. כל דחיפה לענף `main` מפעילה בנייה אוטומטית. אחרי כדקה האתר עולה לכתובת:
   `https://<שם המשתמש שלך>.github.io/michal-tavor/`

שם מאגר אחר: עדכני שתי שורות בקובץ `astro.config.mjs` — `site` לכתובת המשתמש שלך ו-`base` לשם המאגר, למשל `base: '/portfolio/'`.

## עבודה מקומית

```bash
npm install
npm run dev      # תצוגה חיה בכתובת http://localhost:4321/michal-tavor/
npm run build    # בונה את התיקייה dist
```

## מבנה הקבצים

- `src/pages/index.astro` — עמוד הבית: כותרת, פס הווידאו, טקסט האודות, חמש קטגוריות.
- `src/pages/clients.astro` — לוגואים של הלקוחות.
- `src/pages/contact.astro` — תמונה ופרטי קשר.
- `src/layouts/Base.astro` — תפריט, פוטר, וסקריפט המעבר לאנגלית.
- `src/styles/global.css` — כל העיצוב, כולל התאמות לנייד.
- `public/assets/` — תמונות, לוגואים וסרטון הבאנר.

## עדכונים שוטפים

טקסט מופיע פעמיים בכל אלמנט: `data-he` לעברית, `data-en` לאנגלית, והטקסט הגלוי בין התגיות. שינוי טקסט עברי דורש עדכון גם ב-`data-he` וגם בין התגיות.

הוספת קטגוריה: העתיקי בלוק `<article class="card">` בקובץ `index.astro`, החליפי כותרת, תיאור, שני קישורים ותמונה מתוך `public/assets/`.

הוספת לוגו: הוסיפי קובץ ל-`public/assets/` ואז שורת `<div class="tile">` בקובץ `clients.astro`.
