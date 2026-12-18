# Dedicated Direct space in the sidebar and separate direct thread form

Direct threads and direct polls now have their own **Direct** space in the sidebar, separate from **All groups**, with a dedicated private composer so direct messages cannot be accidentally posted to a group.

- **Direct in the sidebar and group switcher:** Open **Direct** directly from the sidebar (or from the header switcher when the sidebar is closed). It has its own **Threads** and **Polls** tabs and its own unread and pending-vote counts. Direct items no longer appear in **All groups**, and existing `/dashboard/direct_discussions` and `/dashboard?direct=1` links redirect to `/direct`.
- **Separate direct and group forms:** Starting a direct thread opens a dedicated **Start a direct thread** form with **Invite** at the top, a clear privacy notice, and no **Group** selector. Group thread and poll forms no longer include **None (direct discussion)** in the **Group** selector.
- **Direct templates and tags:** Clicking **New direct thread** skips the template picker when none of your groups have templates configured for direct threads. When direct-thread templates exist, only **Blank template** and those direct templates appear in the direct picker (never regular group templates). Direct templates also remain available in their group's template list and launch the direct thread form with the group's tag vocabulary and colors. Tag chips on direct threads link to filtered views in **Direct**.

See [Direct discussions](/en/user_manual/discussions/direct_discussions) and [Quick tour](/en/user_manual/overview/orientation).
