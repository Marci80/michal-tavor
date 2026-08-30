#!/usr/bin/env bash
# העלאת תיק העבודות ל-GitHub Pages
# הרצה: פותחים טרמינל בתוך תיקיית site ומקישים   bash deploy-to-github.sh

set -e

USERNAME="Marci80"
REPO="michal-tavor"

# בדיקה שאנחנו בתיקייה הנכונה
if [ ! -f "astro.config.mjs" ]; then
  echo "יש להריץ את הסקריפט מתוך תיקיית site (זו שמכילה את astro.config.mjs)"
  exit 1
fi

# בדיקה שכלי השורה של GitHub מותקן
if ! command -v gh >/dev/null 2>&1; then
  echo "כלי GitHub CLI דרוש כאן. להתקנה: https://cli.github.com"
  exit 1
fi

# התחברות לחשבון — נפתח חלון דפדפן, ההתחברות נעשית על ידך
if ! gh auth status >/dev/null 2>&1; then
  echo "נפתחת התחברות לחשבון GitHub בדפדפן..."
  gh auth login
fi

# הרשאה לדחיפת קובץ הבנייה האוטומטית שבתיקייה .github
if ! gh auth status 2>&1 | grep -q "workflow"; then
  echo "מוסיפים הרשאה לקבצי Actions — יפתח שוב הדפדפן לאישור..."
  gh auth refresh -h github.com -s workflow
fi

# זהות לרישום הקומיטים, במידה שעדיין אין
if ! git config --get user.email >/dev/null 2>&1; then
  git config --global user.email "marcitavor@gmail.com"
fi
if ! git config --get user.name >/dev/null 2>&1; then
  git config --global user.name "$USERNAME"
fi

# יצירת מאגר מקומי והעלאה ראשונה
git init -b main
git add -A
git commit -m "תיק עבודות - גרסה ראשונה"

# יצירת המאגר בגיטהאב ודחיפת הקבצים אליו
if gh repo view "$USERNAME/$REPO" >/dev/null 2>&1; then
  echo "המאגר $REPO כבר קיים בחשבון — דוחפים אליו את הקבצים."
  git remote add origin "https://github.com/$USERNAME/$REPO.git" 2>/dev/null || true
  git push -u origin main --force
else
  gh repo create "$REPO" --public --source=. --remote=origin --push
fi

# הפעלת GitHub Pages במצב בנייה אוטומטית
sleep 5
gh api -X POST "repos/$USERNAME/$REPO/pages" -f build_type=workflow \
  || gh api -X PUT "repos/$USERNAME/$REPO/pages" -f build_type=workflow

echo ""
echo "הכול הועלה. הבנייה רצה עכשיו בלשונית Actions."
echo "בעוד כדקה האתר יהיה חי בכתובת:"
echo "https://$USERNAME.github.io/$REPO/"
