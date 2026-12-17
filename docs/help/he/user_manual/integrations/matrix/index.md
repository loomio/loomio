---
title: Matrix
source_revision: d5292319e5aec268f9803c3573f75f68c894a0f5
source_file: docs/help/en/user_manual/integrations/matrix/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-18'
sections:
  introduction: 05db94a7441846a1
generated:
  introduction: a332fc5523fb498a
title_source: 76a2171c057b730f
title_generated: 76a2171c057b730f
---

<!-- translation-section: introduction -->

# שילוב עם Matrix

Loomio יכולה לשלוח התראות לחדר ב-Matrix כאשר נוצרים דיונים, סקרים, תגובות, הצבעות ומסקנות. הוספת שילוב צ׳אט מחייבת הרשאת מנהל קבוצה.

בשונה משילובי הצ׳אט האחרים של Loomio, השילוב עם Matrix אינו משתמש ב-webhook. Loomio מתחברת באמצעות חשבון משתמש ב-Matrix שפועל כבוט ומפרסם הודעות מעוצבות בחדר.

במדריך זה נעשה שימוש בלקוח Element.

---

1. יש ליצור חשבון משתמש ב-Matrix עבור Loomio, להתחבר אליו ב-Element ולהזמין אותו לחדר ב-Matrix שבו יוצגו ההתראות. יש להשאיר את החשבון מחובר — התנתקות מבטלת את תוקף אסימון הגישה.

2. בקבוצה ב-Loomio, יש לפתוח את **הגדרות**, לבחור **אינטגרציות צ'אט** ולהוסיף שילוב צ׳אט מסוג **מַטרִיצָה**.

   ![טופס שילוב הצ׳אט של Matrix המציג את השדות שם, כתובת שרת הבית, אסימון גישה ומזהה חדר](loomio-matrix-bot-form.png)

3. ב-Element, יש לפתוח את תפריט חשבון הבוט ולבחור **כל ההגדרות**.

   ![תפריט ההגדרות של Matrix](matrix-settings-menu.png)

4. יש לפתוח את **עזרה ואודות** ולגלול לסעיף **מתקדם**.

   ![הגדרות Matrix](matrix-settings.png)

5. יש להעתיק את **אסימון גישה** ולהדביק אותו בטופס ב-Loomio.

   ![אסימון הגישה של Matrix](matrix-access-token.png)

6. יש לפתוח את תפריט **הגדרות** של החדר ולעבור אל **מתקדם**.

   ![הגדרות החדר ב-Matrix](matrix-room-settings.png)

7. יש להעתיק את **מזהה החדר הפנימי**, להדביק אותו בטופס ב-Loomio ולשמור את השילוב.

   ![מזהה החדר ב-Matrix](matrix-room-id.png)
