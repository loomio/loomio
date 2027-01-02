<!-- translation-section: introduction -->

# Start threads by email

Each Loomio group has an email address you can send or forward emails to in order to start a new thread.

Open **Settings** on the group page and select **Start threads by email** (or visit `/<your-group-handle>/settings/email`) to view and copy the address.

![Location of Start threads by email under Settings on the group page](email_email_button.png)

When you send or forward an email to this address, Loomio creates a new discussion thread in the group. The email subject becomes the thread title, the body becomes the thread description, and attached files are included. Emailing this address always starts a discussion thread rather than a poll.

Loomio matches the email's "From" address to a group member and sets that member as the thread author.

To change or shorten the address, a group admin can edit the group's handle in [Group profile](/en/user_manual/groups/settings/profile#handle).

<!-- translation-section: preventing-unauthorized-emails -->

## Preventing unauthorized emails

To prevent non-members from starting threads, Loomio requires the "From" address of an incoming email to match a group member's email address or an approved alias for that group.

If someone sends an email from an unrecognized address, Loomio holds the email and notifies group admins. On the group's **Settings** → **Start threads by email** page, group admins see **Unreleased emails** and **Aliases and ignored addresses**. Select a held email and choose **Approve** to release it and add the sender's address as an alias for a group member, or select one or more emails and choose **Block address** to reject future emails from those addresses.

Once an alias is approved for a group, future emails from that address start threads immediately. Group admins can remove an alias or unblock an address at any time from **Aliases and ignored addresses** on the same page.

![Approve and Block address buttons in the action bar for a selected unrecognized email](email_unreleased_emails.png)
