<!-- translation-section: introduction -->

# Group calendar

The **Calendar** tab brings together your group’s upcoming Events, voting deadlines, outcome review dates, and any external calendars your group admins connect. Open any Loomio entry to jump straight to that poll or outcome.

![Group calendar in Month view](group_calendar.png)

Calendar is off by default so groups that do not need it keep a simpler interface. Group admins can turn it on at any time under **Settings → Features** (see [Group settings](/en/user_manual/groups/settings#group-features)).

<!-- translation-section: views -->

## Calendar views and creating events

Switch between **Month**, **Week**, **Day**, **Year**, and **Upcoming** views from the toolbar.

- **Month, Week, and Day** show timed and all-day entries in your personal time zone.
- **Year** shows all 12 months at once with colored dots on days that have entries; select any month or day to zoom in.
- **Upcoming** lists upcoming entries chronologically.

![Group calendar in Year view](group_calendar_year.png)

Members who can start polls can choose **Create event** right from the calendar toolbar to schedule a new [Event](/en/user_manual/polls/events).

<!-- translation-section: dashboard-calendar -->

## Dashboard calendar

If you belong to at least one group with Calendar enabled, a **Calendar** tab also appears on your **Dashboard**. It combines Events, voting deadlines, outcome review dates, and connected external calendars across all of your enabled groups in one view, labeled by group name.

![Dashboard calendar across groups](dashboard_calendar.png)

<!-- translation-section: subscribe -->

## Subscribe in your calendar app

Choose **Subscribe** on the group calendar, then copy your personal calendar link to add it as a live subscription in your calendar app:

![Subscribe to group calendar](group_calendar_subscribe.png)

- **Google Calendar:** On the website, choose **Other calendars → From URL** and paste the link.
- **Outlook:** Choose **Add calendar → Subscribe from web** and paste the link.
- **Apple Calendar:** Choose **File → New Calendar Subscription** and paste the link.

Subscribe using the link so future changes sync automatically. Importing a downloaded `.ics` file creates a one-time snapshot that will not receive updates.

The subscription feed is read-only. Its entries link back to Loomio, where you can participate in discussions and decisions. To confirm attendance at an Event, respond to its calendar invitation or [vote in the Event poll](/en/user_manual/polls/events#confirm-attendance-and-calendar-rsvp).

<!-- translation-section: external-calendars -->

## External calendars

Group admins can display events from external calendars (such as a shared Google Calendar, community hall bookings, or public holiday feeds) alongside Loomio work in the group and dashboard calendars.

Choose **External calendars** from the calendar toolbar, give the feed a name and color, and paste an `https://` or `webcal://` `.ics` link.

![Manage external calendars](group_calendar_external.png)

- External calendars refresh automatically in the background every 30 minutes, and admins can trigger a manual refresh at any time.
- Feed URLs often contain private tokens, so they are visible only to group admins. Ordinary members see the calendar name and its events.
- External calendar events are read-only in Loomio’s calendar UI and are never re-exported in your group’s outbound `.ics` subscription feed.

<!-- translation-section: privacy-and-updates -->

## Privacy and updates

Keep your personal calendar subscription link private: anyone with the link can read the calendar details it exports, including your calendar provider. The feed contains only work you can currently access in that group and omits participant email addresses, votes, and discussion bodies.

You can reset your link at any time from the **Subscribe** dialog. The old link stops working immediately, and you will need to subscribe again with the new one. Leaving the group, losing access, or turning off Calendar stops future feed retrieval; copies already cached by your calendar app can remain there until removed.

Your calendar app controls how often it refreshes subscribed feeds, so changes can take time to appear. Continue to rely on Event invitations and Loomio notifications for time-sensitive updates.
