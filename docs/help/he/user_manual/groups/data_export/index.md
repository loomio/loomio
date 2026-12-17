---
title: ייצוא נתונים
source_revision: 333612a2c91a2016b447ce7f64aa59f11b4bf00f
source_file: docs/help/en/user_manual/groups/data_export/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-17'
sections:
  introduction: 073cd0dcd48cfc5f
  export-data: a0995b894c3738ff
  export-group-data-as-csv: 4a803b2e44f0007b
  export-group-data-as-html: 03bbf2a09c22367a
  export-group-data-as-json: a08f1e1a5edff744
  print-thread-to-pdf: 1a1d0598f4277ba1
  import-your-group-data-on-another-loomio-server: 33d49c6c25be163b
  export-members-as-csv: b1e513c5000db570
  export-polls-as-csv: 2932610806bf37f7
  export-group-data-as-xlsx: '092b5c47c4f66482'
  what-group-exports-exclude: d63c9e2cd2a4d129
  export-individual-poll: c56bc28372511dab
generated:
  introduction: 84e2cbd81b2c0fea
  export-data: 776dcd2d8f1fb10b
  export-group-data-as-csv: 41d6364939dd71ca
  export-group-data-as-html: 7317e170e9e53113
  export-group-data-as-json: edd0f84661119af5
  print-thread-to-pdf: 5042322f5b32a98c
  import-your-group-data-on-another-loomio-server: fd21c288c0671154
  export-members-as-csv: edff5fffccf9e295
  export-polls-as-csv: 77892a5f5c3623c8
  export-group-data-as-xlsx: f6eb13924fbaca9e
  what-group-exports-exclude: 041dda3b07a38ad3
  export-individual-poll: b9ea1c6b4622018c
title_source: 29049648f87b87f5
title_generated: 5a4d0da747307b8b
---

<!-- translation-section: introduction -->

# גיבוי או ייצוא של נתוני הקבוצה

<!-- seo-description: ייצוא חברי קבוצה ב-Loomio, סקרים, ארכיוני XLSX ו-CSV מלאים, ארכיוני HTML, גיבויי JSON ותוצאות של סקרים בודדים. -->

באמצעות ייצוא נתוני הקבוצה ניתן:

- לבדוק את רשימת חברי הקבוצה, התפקידים, הכותרות, סטטוס הנציגות ומשקלי ההצבעה בגיליון אלקטרוני.
- לייצא יומן החלטות של כל הסקרים והמסקנות בקבוצה ובתת־הקבוצות שלה.
- לשמור בארכיון או לנתח את השרשורים, התגובות, הסקרים וההצבעות של הקבוצה כחוברת עבודה בפורמט XLSX, כטבלאות CSV נפרדות או כארכיון HTML.
- לייצא תוצאות של סקר בודד בפורמט XLSX, CSV או BLT.
- [להדפיס שרשור או סקר או לשמור אותם כקובצי PDF לצורכי תיעוד.](#print-thread-to-pdf)
- להעביר את הקבוצה, כולל המשתמשים, השרשורים, הסקרים והקבצים שלה, לשרת Loomio אחר.

ניתן להשתמש בתכונה זו כדי לעבור משירות האירוח של Loomio ל[שרת באירוח עצמי](https://github.com/loomio/loomio). למעבר משרת עצמאי לאירוח המנוהל של Loomio בארצות הברית, באיחוד האירופי או באוסטרליה, ניתן [ליצור איתנו קשר](/contact).

ניתן [ליצור איתנו קשר](/contact) כדי להעביר קבוצה מ־loomio.com לשירות אזורי (loomio.eu לאירופה או loomio.nz לאוסטרליה ולניו זילנד).

<!-- translation-section: export-data -->

## ייצוא נתוני הקבוצה

לייצוא נתוני הקבוצה נדרשות הרשאות מנהל בקבוצה. יש לפתוח את **הגדרות** בעמוד הקבוצה ולבחור **יצוא נתונים מהקבוצה**.

![פעולת ייצוא נתונים מהקבוצה בעמוד ההגדרות של קואופרטיב Oatmilk](group_export_group_data.png)

Loomio מכינה את ייצוא נתוני הקבוצה ברקע ושולחת בדוא״ל קישור להורדה כשהקובץ מוכן. הקישורים נשארים פעילים למשך שבוע.

| פורמט | פלט | שימוש מומלץ |
| --- | --- | --- |
| **חברים (CSV)** | קובץ `.csv` יחיד | בדיקת חברים, תפקידים, כותרות, נציגים ומשקלי הצבעה לפני הצבעה או אסיפה כללית |
| **סקרים (CSV)** | קובץ `.csv` יחיד | סקירת יומן החלטות של סקרים, נתוני השתתפות, הגדרות ומסקנות |
| **כל נתוני הקבוצה (XLSX)** | חוברת עבודה יחידה בפורמט `.xlsx` (7 לשוניות) | פתיחת כל טבלאות הקבוצה ב־LibreOffice, Google Sheets, Numbers או Excel ללא חילוץ קבצים |
| **כל נתוני הקבוצה (CSV zip)** | קובץ `.zip` הכולל קובץ `.csv` אחד לכל טבלה | ניתוח ההיסטוריה המלאה של הקבוצה בסקריפטים או בגיליונות אלקטרוניים ללא מגבלת אורך תא |
| **HTML** | קובץ `.html` יחיד | שמירת ארכיון קריא לדפדפן של הדיונים והסקרים של הקבוצה |
| **JSON** | קובץ `.json` יחיד | העברת הקבוצה לשרת Loomio באירוח עצמי או יצירת גיבוי מלא |

<!-- translation-section: export-members-as-csv -->

### ייצוא חברים כ-CSV

יש לבחור **ייצוא חברים כ-CSV** כדי ליצור קובץ `.csv` יחיד המפרט כל חברות פעילה בקבוצה ובכל תת־קבוצה הכלולה בייצוא, עם שורה אחת לכל חבר בכל קבוצה. כשהקובץ מוכן, Loomio שולחת בדוא״ל קישור להורדה התקף למשך שבוע.

עמודות כלולות:

- `Group ID` ו־`Group name`
- `User ID`, `User name` ו־`User email`
- `Admin` ו־`Moderator`
- `Title`
- `Delegate`
- `Vote weight`
- `Created at` ו־`Accepted at`

אפשרות זו שימושית בעת הכנה לבחירות או ל[הצבעה משוקללת](/en/user_manual/polls/weighted_voting), כאשר יש צורך לאמת את סטטוס הנציגות, התפקיד ומשקל ההצבעה של כל חבר בגיליון אלקטרוני לפני פתיחת הסקר.

<!-- translation-section: export-polls-as-csv -->

### ייצוא סקרים כ-CSV

יש לבחור **ייצוא סקרים כ-CSV** כדי ליצור יומן החלטות בקובץ `.csv` יחיד המכסה כל סקר הניתן לייצוא בקבוצה ובכל תת־קבוצה הכלולה בייצוא. כשהקובץ מוכן, Loomio שולחת בדוא״ל קישור להורדה התקף למשך שבוע.

עמודות כלולות:

- `ID`, `Key`, `Group ID`, `Group name` ו־`Topic ID`
- `Title`, `Poll type`, `Author ID` ו־`Author name`
- `Opened at`, `Closing at` ו־`Closed at`
- `Vote count cast` ו־`Vote count eligible`
- `Weighted voting`, `Anonymous` ו־`Hide results`
- `Outcome statement` ו־`Poll URL`

אם סקר מוגדר להסתיר תוצאות עד לסגירת ההצבעה והוא עדיין פתוח, השדה `Outcome statement` יישאר ריק עד לסגירת הסקר. סקרים אנונימיים פתוחים אינם נכללים עד שייסגרו.

<!-- translation-section: export-group-data-as-xlsx -->

### ייצוא כל נתוני הקבוצה כ-XLSX

יש לבחור **ייצוא כל נתוני הקבוצה כ-XLSX** כדי ליצור ברקע חוברת עבודה יחידה בפורמט `.xlsx`. כשהקובץ מוכן, Loomio שולחת בדוא״ל קישור להורדה התקף למשך שבוע.

חוברת העבודה כוללת שבע לשוניות (`Groups`, `Memberships`, `Discussions`, `Comments`, `Polls`, `Stances` ו־`Outcomes`) עם אותן עמודות כמו בייצוא CSV zip, שורות כותרת מודגשות ומוקפאות ותאי טקסט שנכתבים בצורה בטוחה כך שטקסט של משתמשים לעולם לא יפוענח כנוסחה. מאחר שפורמט XLSX מגביל כל תא ל־32,767 תווים, פרסומים ארוכים במיוחד נחתכים בקובץ `.xlsx`; כאשר נדרש הטקסט המלא ללא קיצור, יש להשתמש בייצוא CSV zip או JSON.

<!-- translation-section: export-group-data-as-csv -->

### ייצוא כל נתוני הקבוצה כ-CSV (zip)

יש לבחור **ייצוא כל נתוני הקבוצה כ-CSV (zip)** כדי להכין ייצוא ברקע. עם סיום ההכנה, Loomio שולחת בדוא״ל קישור (התקף למשך שבוע) להורדת ארכיון `.zip` הכולל קובץ `.csv` נפרד לכל טבלה:

- `groups.csv` — הקבוצה ותת־הקבוצות הכלולות בייצוא (`ID`, `Key`, `Name`, `Description`, `Created at`)
- `memberships.csv` — חברויות פעילות בקבוצות הכלולות בייצוא, עם אותן עמודות כמו ב**ייצוא חברים כ-CSV**
- `discussions.csv` — שרשורי דיון שמורים (`ID`, `Group ID`, `Group name`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Description`, `Created at`); סקרים עצמאיים מופיעים ב־`polls.csv` ולא כאן
- `comments.csv` — תגובות שמורות (`ID`, `Group ID`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Body`, `Created at`)
- `polls.csv` — סקרים הניתנים לייצוא (`ID`, `Key`, `Group ID`, `Group name`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Details`, `Poll type`, `Weighted voting`, `Anonymous`, `Hide results`, `Vote count cast`, `Vote count eligible`, `Opened at`, `Closing at`, `Closed at`, `Created at`)
- `stances.csv` — הצבעות בודדות (`ID`, `Poll ID`, `Participant ID`, `Author name`, `Weight`, `Reason`, `Latest`, `Cast at`, `Created at`, `Updated at`)
- `outcomes.csv` — מסקנות מתועדות של סקרים (`ID`, `Poll ID`, `Author ID`, `Statement`, `Created at`, `Updated at`)

`Topic ID` מקשר בין שורות השייכות לאותו שרשור בקבצים `discussions.csv`, `polls.csv` ו־`comments.csv`. מאחר שכל טבלה נמצאת בקובץ CSV משלה עם שורת כותרת אחת, ניתן לפתוח כל קובץ ישירות ב־LibreOffice, Google Sheets, Numbers, Excel או בסקריפט נתונים ולמיין או לסנן אותו ללא ניקוי ידני.

<!-- translation-section: export-group-data-as-html -->

### ייצוא נתוני קבוצה כ-HTML

יש לבחור **ייצוא נתוני קבוצה כ-HTML** כדי ליצור ברקע ארכיון HTML קריא יחיד. כשהקובץ מוכן, Loomio שולחת בדוא״ל קישור להורדה התקף למשך שבוע. ניתן לפתוח את הקובץ במצב לא מקוון בכל דפדפן אינטרנט.

<!-- translation-section: export-group-data-as-json -->

### ייצוא נתוני הקבוצה כקובץ JSON

ניתן להשתמש ב־JSON כדי ליצור גיבוי מלא או להעביר את נתוני הקבוצה לשרת Loomio באירוח עצמי. Loomio מכינה את הייצוא ברקע ושולחת בדוא״ל קישור להורדה התקף למשך שבוע.

ייצוא ה־JSON כולל:

- את הקבוצה, את חבריה ואת בקשות ההצטרפות
- שרשורים, תגובות, תגובות אימוג׳י, תגיות, תבניות, התראות ורשומות קשורות מהקבוצות הכלולות בייצוא
- סקרים, אפשרויות, הצבעות ומסקנות; סקר אנונימי נכלל רק לאחר שנסגר
- תת־קבוצות שבהן קיימת חברות של החשבון המבצע את הייצוא
- תת־קבוצות פתוחות, סגורות וגלויות לקבוצת האם בעת ייצוא קבוצת האם עם הרשאות מנהל בקבוצת האם, גם ללא חברות באותן תת־קבוצות
- הפניות לקבצים ולתמונות המצורפים לתוכן הכלול בייצוא

<!-- translation-section: what-group-exports-exclude -->

### מה לא נכלל בייצוא נתוני הקבוצה

כדי להגן על פרטיות החברים ועל תקינות ההצבעה, ייצוא נתוני הקבוצה (CSV, XLSX, HTML ו־JSON) אינו כולל:

- תת־קבוצות סודיות שבהן אין חברות של החשבון המבצע את הייצוא, כולל נתוני החברות והתוכן שלהן
- תת־קבוצות או רשומות שנמחקו או ממתינות למחיקה
- סקרים אנונימיים שטרם נסגרו
- הצבעות או מסקנות מסקרים פתוחים המוגדרים להסתיר תוצאות עד לסגירת ההצבעה (בייצוא CSV, XLSX ו־HTML)
- נימוקי הצבעה שהוסתרו (צונזרו)
- שרשורים ישירים וסקרים שאינם שייכים לקבוצה

<!-- translation-section: export-individual-poll -->

## ייצוא סקר בודד

כדי לייצא תוצאות מפורטות וכל הצבעה עבור סקר בודד, יש לפתוח את תפריט הפעולות של הסקר (`...`) ולבחור **ייצוא תוצאות (XLSX)** או **ייצוא תוצאות (CSV)**. כל מי שרשאי לצפות בסקר יכול לייצא אותו ברגע שתוצאותיו זמינות; סקרים המוגדרים להסתיר תוצאות עד לסגירת ההצבעה ניתנים לייצוא רק לאחר הסגירה.

**ייצוא תוצאות (XLSX)** מוריד מיד חוברת עבודה יחידה בפורמט `.xlsx` עם שלוש לשוניות מסודרות:

- `Poll` — סיכום מפתח־ערך של מטא־נתוני הסקר, נתוני השתתפות, הקשר הקבוצה והשרשור, המסקנה וכתובת ה־URL
- `Options` — הדירוג של כל אפשרות, מספר ההצבעות, הניקוד הלא משוקלל, הניקוד המשוקלל, האחוזים והממוצע
- `Votes` — שורה לכל מצביע עם `voter_id`, `voter_name`, `member_title`, `delegate`, `vote_weight`, `created_at`, `updated_at`, `cast_at`, `none_of_the_above`, `reason`, `reason_format` ועמודה אחת לכל אפשרות בסקר (`cast_at` נשאר ריק עבור מי שהוזמנו להצביע אך לא הצביעו; חותמות זמן מזהות ומשקלי הצבעה מושמטים בסקרים אנונימיים)

**ייצוא תוצאות (CSV)** מוריד את אותם שלושה חלקים (`poll`, `poll_options`, `votes`) בקובץ `.csv` יחיד.

עבור בחירות בשיטת הקול הנייד היחיד (STV), ניתן גם לבחור **ייצוא פתקי הצבעה (BLT)** מתפריט הפעולות של הסקר כדי להוריד את דפוסי פתקי ההצבעה בפורמט OpenSTV `.blt` לצורך אימות בלתי תלוי.

<!-- translation-section: print-thread-to-pdf -->

## הדפסת שרשור ל־PDF

כדי לשמור שרשור יחיד לצורכי תיעוד, יש לפתוח את תפריט הפעולות שלו ולבחור **הדפס**. Loomio יוצרת דף HTML הכולל את התגובות, הסקרים, ההצבעות, המסקנות והעיצוב של השרשור. ניתן להשתמש בכלי ההדפסה של הדפדפן כדי להדפיס את הדף או לשמור אותו כ־PDF, או להעתיק את התוכן למסמך אחר.

![פעולת הדפסה בדיון על בקבוקים להחזרה](discussion_print_discussion.png#width-90)

<!-- translation-section: import-your-group-data-on-another-loomio-server -->

## ייבוא נתוני הקבוצה לשרת Loomio אחר

סעיף זה מיועד לניהול שרת Loomio באירוח עצמי. להוראות התקנה, ניתן לעיין ב[מאגר הקוד של Loomio](https://github.com/loomio/loomio).

1. יש להעתיק את קובץ ה־`.json` לתיקיית `import` של הקונטיינר:

```sh
scp your-group-data.json username@some-domain.org:loomio-deploy/import
```

2. יש לפתוח את מסוף Rails בקונטיינר הפעיל:

```sh
docker exec -ti loomio-app rails console
```

3. יש להפעיל את שירות הייבוא:

```ruby
GroupExportService.import('/import/your-group-data.json')
```
