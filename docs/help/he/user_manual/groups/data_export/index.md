---
title: ייצוא נתונים
source_revision: 5e8f23aec8033885137faf1f5e07a260b1dacce4
source_file: docs/help/en/user_manual/groups/data_export/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-22'
sections:
  introduction: 994b7a3a487231a6
  export-data: 1e1795ba0dc9676c
  export-group-data-as-csv: 4a803b2e44f0007b
  export-group-data-as-html: e3a2df469f63c1ca
  export-group-data-as-json: a08f1e1a5edff744
  import-your-group-data-on-another-loomio-server: 33d49c6c25be163b
  export-members-as-csv: b1e513c5000db570
  export-polls-as-csv: 2932610806bf37f7
  export-group-data-as-xlsx: '092b5c47c4f66482'
  what-group-exports-exclude: d63c9e2cd2a4d129
  export-individual-poll: 5d4a0c8236b802b9
generated:
  introduction: 8e647495e44bcafd
  export-data: d7389d69211f4ab9
  export-group-data-as-csv: 2f913b82e3681c77
  export-group-data-as-html: 678ebd2667d71a77
  export-group-data-as-json: d18c62cca58ca872
  import-your-group-data-on-another-loomio-server: fd21c288c0671154
  export-members-as-csv: 36dd698d6a983e26
  export-polls-as-csv: e50e04cca400506c
  export-group-data-as-xlsx: 9d45853081e1f955
  what-group-exports-exclude: f678d7f89928a5b5
  export-individual-poll: 7cb319881bd078db
title_source: 29049648f87b87f5
title_generated: 5a4d0da747307b8b
---

<!-- translation-section: introduction -->

# גיבוי או ייצוא של נתוני הקבוצה

<!-- seo-description: ייצוא חברי קבוצה ב־Loomio, סקרים, ארכיוני XLSX ו־CSV מלאים, ארכיוני HTML, גיבויי JSON ותוצאות של סקרים בודדים. -->

באמצעות ייצוא נתוני הקבוצה ניתן:

- לבדוק בגיליון אלקטרוני את רשימת חברי הקבוצה, התפקידים, התארים, סטטוס הנציגות ומשקלי ההצבעה.
- לייצא יומן החלטות של כל הסקרים והמסקנות בקבוצה ובתת־הקבוצות.
- לשמור בארכיון או לנתח את השרשורים, התגובות, הסקרים וההצבעות של הקבוצה כחוברת עבודה של XLSX, כטבלאות CSV נפרדות או כארכיון HTML.
- לייצא תוצאות של סקר בודד בפורמט XLSX, CSV או BLT.
- [להדפיס שרשור או לשמור אותו כ־PDF או כ־Markdown](/en/user_manual/discussions/using_discussions#print) לצורכי תיעוד.
- להעביר את הקבוצה, כולל המשתמשים, השרשורים, הסקרים והקבצים שלה, לשרת Loomio אחר.

ניתן להשתמש בתכונה זו כדי לעבור משירות האירוח של Loomio ל[שרת באירוח עצמי](https://github.com/loomio/loomio). למעבר משרת עצמאי לאירוח המנוהל של Loomio בארצות הברית, באיחוד האירופי או באוסטרליה, ניתן [ליצור איתנו קשר](/contact).

ניתן [ליצור איתנו קשר](/contact) כדי להעביר קבוצה מ־loomio.com לשירות אזורי (loomio.eu לאירופה או loomio.nz לאוסטרליה ולניו זילנד).

<!-- translation-section: export-data -->

## ייצוא נתוני הקבוצה

לייצוא נתוני הקבוצה נדרשות הרשאות מנהל בקבוצה. יש לפתוח את **הגדרות** בעמוד הקבוצה ולבחור **יצוא נתונים מהקבוצה**.

![עמוד יצוא נתונים מהקבוצה המציג אפשרויות הורדה בפורמט CSV, XLSX, HTML ו־JSON](group_export_group_data.png)

Loomio מכינה את ייצוא הנתונים ברקע ושולחת בדוא״ל קישור להורדה כשהקובץ מוכן. הקישורים נשארים פעילים למשך שבוע אחד.

| פורמט | פלט | מתאים במיוחד עבור |
| --- | --- | --- |
| **חברים (CSV)** | קובץ `.csv` יחיד | בדיקת חברים, תפקידים, תארים, נציגים ומשקלי הצבעה לפני הצבעה או אסיפה כללית שנתית |
| **סקרים (CSV)** | קובץ `.csv` יחיד | סקירת יומן החלטות של סקרים, מספרי משתתפים, הגדרות ומסקנות |
| **כל נתוני הקבוצה (XLSX)** | חוברת עבודה יחידה של `.xlsx` (7 לשוניות) | פתיחת כל טבלאות הקבוצה ב־LibreOffice, Google Sheets, Numbers או Excel ללא חילוץ קבצים |
| **כל נתוני הקבוצה (CSV zip)** | קובץ `.zip` הכולל קובץ `.csv` אחד לכל טבלה | ניתוח ההיסטוריה המלאה של הקבוצה בסקריפטים או בגיליונות אלקטרוניים ללא מגבלת אורך תא |
| **HTML (zip)** | קובץ `.zip` של דפי `.html` מקושרים | עיון בקבוצה, בתת־הקבוצות, בשרשורים, בסקרים ובחברים במצב לא מקוון בדפדפן אינטרנט או הדפסת דפים |
| **JSON** | קובץ `.json` יחיד | העברת הקבוצה לשרת Loomio באירוח עצמי או יצירת גיבוי מלא |

<!-- translation-section: export-members-as-csv -->

### ייצוא חברים כ-CSV

יש לבחור **ייצוא חברים כ-CSV** כדי ליצור קובץ `.csv` יחיד המפרט כל חברות פעילה בקבוצה ובכל תת־קבוצה הכלולה בייצוא, עם שורת חבר אחת לכל קבוצה. כשהקובץ מוכן, Loomio שולחת בדוא״ל קישור להורדה התקף למשך שבוע אחד.

העמודות הכלולות:

- `Group ID` ו־`Group name`
- `User ID`, `User name` ו־`User email`
- `Admin` ו־`Moderator`
- `Title`
- `Delegate`
- `Vote weight`
- `Created at` ו־`Accepted at`

אפשרות זו שימושית בעת הכנה לבחירות או ל[הצבעה משוקללת](/en/user_manual/polls/weighted_voting), כאשר יש צורך לוודא בגיליון אלקטרוני את סטטוס הנציגות, התפקיד ומשקל ההצבעה של כל חבר לפני פתיחת הסקר.

<!-- translation-section: export-polls-as-csv -->

### ייצוא סקרים כ-CSV

יש לבחור **ייצוא סקרים כ-CSV** כדי ליצור יומן החלטות בקובץ `.csv` יחיד המכסה כל סקר הניתן לייצוא בקבוצה ובכל תת־קבוצה הכלולה בייצוא. כשהקובץ מוכן, Loomio שולחת בדוא״ל קישור להורדה התקף למשך שבוע אחד.

העמודות הכלולות:

- `ID`, `Key`, `Group ID`, `Group name` ו־`Topic ID`
- `Title`, `Poll type`, `Author ID` ו־`Author name`
- `Opened at`, `Closing at` ו־`Closed at`
- `Vote count cast` ו־`Vote count eligible`
- `Weighted voting`, `Anonymous` ו־`Hide results`
- `Outcome statement` ו־`Poll URL`

אם סקר מסתיר תוצאות עד לסגירת ההצבעה ועדיין פתוח, העמודה `Outcome statement` נשארת ריקה עד לסגירת הסקר. סקרים אנונימיים פתוחים אינם נכללים עד לסגירתם.

<!-- translation-section: export-group-data-as-xlsx -->

### ייצוא כל נתוני הקבוצה כ-XLSX

יש לבחור **ייצוא כל נתוני הקבוצה כ-XLSX** כדי ליצור ברקע חוברת עבודה יחידה של `.xlsx`. כשהקובץ מוכן, Loomio שולחת בדוא״ל קישור להורדה התקף למשך שבוע אחד.

חוברת העבודה כוללת שבע לשוניות (`Groups`, `Memberships`, `Discussions`, `Comments`, `Polls`, `Stances` ו־`Outcomes`) עם אותן עמודות כמו בייצוא ה־CSV הדחוס (zip), שורות כותרת מודגשות ומוקפאות, ותאי טקסט הנכתבים באופן בטוח כך שטקסט של משתמשים לעולם אינו מחושב כנוסחה. מאחר שפורמט XLSX מגביל תאים בודדים ל־32,767 תווים, פרסומים ארוכים מאוד נחתכים בקובץ `.xlsx`; יש להשתמש בייצוא CSV zip או JSON כאשר נדרש הטקסט המלא ללא קיצוץ.

<!-- translation-section: export-group-data-as-csv -->

### ייצוא כל נתוני הקבוצה כ-CSV (zip)

יש לבחור **ייצוא כל נתוני הקבוצה כ-CSV (zip)** כדי להכין ייצוא ברקע. בסיום ההכנה, Loomio שולחת בדוא״ל קישור (התקף למשך שבוע אחד) להורדת ארכיון `.zip` המכיל קובץ `.csv` נפרד לכל טבלה:

- `groups.csv` — הקבוצה ותת־הקבוצות הכלולות (`ID`, `Key`, `Name`, `Description`, `Created at`)
- `memberships.csv` — חברויות פעילות בקבוצות הכלולות, עם אותן עמודות כמו ב־**ייצוא חברים כ-CSV**
- `discussions.csv` — שרשורי דיון שנשמרו (`ID`, `Group ID`, `Group name`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Description`, `Created at`); סקרים עצמאיים מופיעים ב־`polls.csv` ולא כאן
- `comments.csv` — תגובות שנשמרו (`ID`, `Group ID`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Body`, `Created at`)
- `polls.csv` — סקרים הניתנים לייצוא (`ID`, `Key`, `Group ID`, `Group name`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Details`, `Poll type`, `Weighted voting`, `Anonymous`, `Hide results`, `Vote count cast`, `Vote count eligible`, `Opened at`, `Closing at`, `Closed at`, `Created at`)
- `stances.csv` — הצבעות בודדות (`ID`, `Poll ID`, `Participant ID`, `Author name`, `Weight`, `Reason`, `Latest`, `Cast at`, `Created at`, `Updated at`)
- `outcomes.csv` — מסקנות סקרים שתועדו (`ID`, `Poll ID`, `Author ID`, `Statement`, `Created at`, `Updated at`)

העמודה `Topic ID` מקשרת בין שורות השייכות לאותו שרשור בקבצים `discussions.csv`, `polls.csv` ו־`comments.csv`. מאחר שכל טבלה נמצאת בקובץ CSV משלה עם שורת כותרת אחת, ניתן לפתוח כל קובץ ישירות ב־LibreOffice, Google Sheets, Numbers, Excel או בסקריפט נתונים ולמיין או לסנן אותו ללא עיבוד ידני מקדים.

<!-- translation-section: export-group-data-as-html -->

### ייצוא ארכיון הקבוצה כ־HTML (zip)

יש לבחור **ייצוא נתוני קבוצה כ-HTML** כדי ליצור ברקע ארכיון HTML לא מקוון של הקבוצה הניתן לעיון. כשהקובץ מוכן, Loomio שולחת בדוא״ל קישור להורדה התקף למשך שבוע אחד.

יש לחלץ את הקובץ שהורד ולפתוח את `index.html` בכל דפדפן אינטרנט. הארכיון משקף את פריסת הקבוצה עם דפים מקושרים עבור:

- הקבוצה הראשית וכל תת־קבוצה הכלולה בייצוא, עם לשוניות וסינון חי עבור **שרשורים**, **סקרים**, **חברים** ו**תת-קבוצות**
- כל שרשור דיון שנשמר (`threads/`), כולל רצף הפעילות המלא שלו ללא חלוקה לעמודים, תגובות, תוצאות סקרים מוטמעות וקישורים לכל סקר
- כל סקר הניתן לייצוא (`polls/`), המציג כללי הצבעה, תוצאות, מסקנות, הצבעות בודדות ונימוקים (בסקרים שאינם אנונימיים), ותגובות בסקרים עצמאיים

הדפים בארכיון משתמשים באותה פריסה מוכנה להדפסה המתקבלת בבחירת **הדפס** בשרשור או בסקר ב־Loomio. כתובות הדוא״ל של החברים מושמטות ממדריך החברים.

<!-- translation-section: export-group-data-as-json -->

### ייצוא נתוני הקבוצה כ-JSON

ניתן להשתמש ב־JSON כדי ליצור גיבוי מלא או להעביר את נתוני הקבוצה לשרת Loomio באירוח עצמי. Loomio בונה את הייצוא ברקע ושולחת בדוא״ל קישור להורדה התקף למשך שבוע אחד.

ייצוא ה־JSON כולל:

- את הקבוצה, את חבריה ואת בקשות ההצטרפות
- שרשורים, תגובות, תגובות אימוג׳י, תגיות, תבניות, התראות ורשומות קשורות מהקבוצות הכלולות בייצוא
- סקרים, אפשרויות, הצבעות ומסקנות; סקר אנונימי נכלל רק לאחר שנסגר
- תת־קבוצות שבהן קיימת חברות של החשבון המבצע את הייצוא
- תת־קבוצות פתוחות, סגורות וגלויות לקבוצת האם בעת ייצוא קבוצת האם עם הרשאות מנהל בקבוצת האם, גם ללא חברות באותן תת־קבוצות
- הפניות לקבצים ולתמונות המצורפים לתוכן הכלול בייצוא

<!-- translation-section: what-group-exports-exclude -->

### מה אינו נכלל בייצוא נתוני הקבוצה

כדי להגן על פרטיות החברים ועל תקינות ההצבעה, ייצוא נתוני הקבוצה (CSV, XLSX, HTML ו־JSON) אינו כולל:

- תת־קבוצות סודיות שבהן אין חברות של החשבון המבצע את הייצוא, כולל נתוני החברות והתוכן שלהן
- תת־קבוצות או רשומות שנמחקו או ממתינות למחיקה
- סקרים אנונימיים שטרם נסגרו
- הצבעות או מסקנות מתוך סקרים פתוחים המוגדרים להסתיר תוצאות עד לסגירת ההצבעה (בייצוא CSV, XLSX ו־HTML)
- נימוקי הצבעה שצונזרו
- שרשורים ישירים וסקרים שאינם שייכים לקבוצה

<!-- translation-section: export-individual-poll -->

## ייצוא סקר בודד

כדי לייצא תוצאות מפורטות ואת כל ההצבעות של סקר יחיד, יש לפתוח את תפריט הפעולות של הסקר (`...`) ולבחור **הדפס**, **ייצוא תוצאות (XLSX)** או **ייצוא תוצאות (CSV)**. כל מי שיכולים לצפות בסקר יכולים להדפיס אותו, וכל מי שיכולים לצפות בו יכולים לייצא ל־XLSX או ל־CSV ברגע שהתוצאות שלו זמינות; סקרים המוגדרים להסתיר תוצאות עד לסגירת ההצבעה מסתירים תוצאות והצבעות עד לסגירה.

**ייצוא תוצאות (XLSX)** מוריד מיד חוברת עבודה יחידה של `.xlsx` הכוללת שלוש לשוניות מסודרות:

- `Poll` — סיכום מפתח־ערך של מטא־נתוני הסקר, מספרי המשתתפים, הקשר הקבוצה והשרשור, המסקנה וכתובת ה־URL
- `Options` — הדירוג של כל אפשרות, מספר הקולות, הציון הלא משוקלל, הציון המשוקלל, האחוזים והממוצע
- `Votes` — שורה לכל מצביע הכוללת `voter_id`, `voter_name`, `member_title`, `delegate`, `vote_weight`, `created_at`, `updated_at`, `cast_at`, `none_of_the_above`, `reason`, `reason_format`, ועמודה אחת לכל אפשרות בסקר (`cast_at` נשארת ריקה עבור מי שהוזמנו להצביע אך טרם הצביעו; חותמות זמן מזהות ומשקלי הצבעה מושמטים בסקרים אנונימיים)

**ייצוא תוצאות (CSV)** מוריד את אותם שלושה חלקים (`poll`, `poll_options`, `votes`) בקובץ `.csv` יחיד.

בבחירות בשיטת הקול היחיד הנייד (STV), ניתן לבחור מתפריט הפעולות של הסקר גם **ייצוא פתקי הצבעה (BLT)** כדי להוריד את דפוסי פתקי ההצבעה בפורמט `.blt` של OpenSTV לצורך אימות בלתי תלוי.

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
