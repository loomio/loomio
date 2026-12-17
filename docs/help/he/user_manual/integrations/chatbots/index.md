---
title: אינטגרציות צ'אט
source_revision: d5292319e5aec268f9803c3573f75f68c894a0f5
source_file: docs/help/en/user_manual/integrations/chatbots/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-18'
sections:
  introduction: 46c095b75ad63f90
  what-it-looks-like-in-chat: 78614682ad80d1ef
  generate-a-webhook-url: ededdedfffbe6bcb
  set-up-a-chat-integration: 5ebbcc602e331061
  invite-to-poll: 611f636522ff3123
  automatic-notifications: f7f9d1423c621f05
generated:
  introduction: 4ecbf58245e20395
  what-it-looks-like-in-chat: b00b5e2753cf5024
  generate-a-webhook-url: 36b2bcbbf55c4c8c
  set-up-a-chat-integration: 03bd1ddd4a397819
  invite-to-poll: 9f6db6f46e5ee226
  automatic-notifications: bd1a0e3c6d217c04
title_source: 0eca19d30c6d7d3c
title_generated: 4ce5660f311c6e3c
---

<!-- translation-section: introduction -->

# אינטגרציות צ'אט

Loomio יכול לשלוח התראות לחדר הצ'אט.

כלי צ'אט ו־Loomio עובדים היטב יחד. ניתן להשתמש בצ'אט לשיחה מהירה ולעדכונים בזמן. כדאי להעביר נושאים חשובים ל־Loomio כשנדרש זמן להשתתפות, כשיש לקבל החלטה או כשהקבוצה זקוקה לתיעוד שיישמר לאורך זמן.

Loomio תומך ב־Slack, Discord, Microsoft Teams, Matrix ו־Mattermost.

ניתן לשלוח התראות לחדר הצ'אט באופן ידני בכל פעם שמזמינים אנשים לשרשור או לסקר. ניתן גם להגדיר התראות אוטומטיות לאירועים מסוימים, כגון פתיחת דיון.

<!-- translation-section: what-it-looks-like-in-chat -->

## כך זה נראה בצ'אט

![דוגמה להתראה מ־Loomio שפורסמה בתוך ערוץ Slack](chatbot_in_slack.png)

<!-- translation-section: generate-a-webhook-url -->

## חיבור שירות הצ'אט

יש לפעול לפי המדריך לשירות הצ'אט כדי לקבל כתובת Webhook (או, עבור Matrix, אסימון גישה לבוט ומזהה חדר):

- [Slack](../slack/)
- [Microsoft Teams](../microsoft_teams/)
- [Discord](../discord/)
- [Matrix](../matrix/)
- [Mattermost](../mattermost/)

ניתן לחבר גם שירותים אחרים שתומכים ב־Webhooks נכנסים בפורמט HTML או Markdown, כגון Zapier או Rocket.Chat. יש לבצע בחירה באינטגרציית הצ'אט **הכי חשוב** ב־Loomio ולהזין כתובת Webhook מותאמת אישית.

<!-- translation-section: set-up-a-chat-integration -->

## הגדרת אינטגרציית צ'אט

נדרשת הרשאה של מנהל קבוצה כדי להוסיף או לערוך אינטגרציות צ'אט.

1. לאחר הגדרת שירות הצ'אט (כמפורט למעלה), יש לפתוח את **הגדרות** בדף הקבוצה ב־Loomio ולבחור **אינטגרציות צ'אט**.
2. יש להוסיף אינטגרציית צ'אט חדשה לשירות שנבחר, להזין שם (למשל "All Hands Sailing Club chat") ולהדביק את כתובת ה־Webhook.

   ![טופס אינטגרציית הצ'אט המציג את השם, כתובת ה־Webhook ותיבות הסימון להתראות אוטומטיות](loomio-chatbot-form.png)

3. יש לבחור את האירועים שעבורם יישלחו התראות אוטומטיות, או להשאיר אותם לא מסומנים אם נדרשת רק שליחה ידנית של התראות, ולאחר מכן לשמור. ניתן לשנות הגדרות אלה בכל עת.

<!-- translation-section: invite-to-poll -->

### שליחת התראה באופן ידני

כדי לשלוח לחדר הצ'אט התראה על סקר או דיון, יש לפתוח את הפריט ולבחור **הזמן** (או פעולת התראה אחרת כגון **לשתף מסקנה**, **תזכיר להצביע** או **הסקר נערך**). יש לבחור את אינטגרציית הצ'אט מרשימת הנמענים ולשלוח את ההתראה.

![חלון ניהול המצביעים עם אינטגרציית צ'אט שנבחרה כנמען והודעת התראה מוכנה לשליחה](invite_to_vote_2.png)

<!-- translation-section: automatic-notifications -->

### התראות אוטומטיות

כדי לשלוח התראה בכל פעם שמתרחש אירוע מסוים, יש לערוך את אינטגרציית הצ'אט ולבחור את האירוע הרצוי.
