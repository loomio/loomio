import GroupsPage from './components/groups/page.vue';
import DirectPage from './components/direct/page.vue';
import GroupPage from './components/group/page.vue';
import HomePage from './components/home/page.vue';
import TopicPage from './components/topic/page';

const GroupsPeoplePage = () => import('./components/groups/people_page.vue');
const NotificationsPage = () => import('./components/notifications/page');
const ExplorePage = () => import('./components/explore/page');
const ProfilePage = () => import('./components/profile/page');
const SettingsPage = () => import('./components/settings/page.vue');
const PasskeysPage = () => import('./components/settings/passkeys_page.vue');
const PollVotesPage = () => import('./components/poll/votes_page');
const PollFormPage = () => import('./components/poll/form_page');
const PollTemplateFormPage = () => import('./components/poll_template/form_page');
const PollTemplateBrowsePage = () => import('./components/poll_template/browse_page');
const TasksPage = () => import('./components/tasks/page');
const BookmarksPage = () => import('./components/bookmarks/page');
const ThreadsPanel = () => import('./components/panels/threads_panel.vue');
const PollsPanel = () => import('./components/panels/polls_panel.vue');
const CalendarPanel = () => import('./components/panels/calendar_panel.vue');
const GroupEmailsPanel = () => import('./components/group/emails_panel');
const MembersPanel = () => import('./components/group/members_panel');
const GroupTagsPanel = () => import('./components/group/tags_panel');
const FilesPanel = () => import('./components/panels/files_panel.vue');
const GroupSettingsPanel = () => import('./components/group/settings_panel.vue');
const GroupSettingsProfilePage = () => import('./components/group/settings/profile_page.vue');
const GroupSettingsPrivacyPage = () => import('./components/group/settings/privacy_page.vue');
const GroupSettingsPermissionsPage = () => import('./components/group/settings/permissions_page.vue');
const GroupSettingsFeaturesPage = () => import('./components/group/settings/features_page.vue');
const GroupSettingsTagsPage = () => import('./components/group/settings/tags_page.vue');
const GroupSettingsIntegrationsPage = () => import('./components/group/settings/integrations_page.vue');
const GroupSettingsExportPage = () => import('./components/group/settings/export_page.vue');
const MembershipRequestsPanel = () => import('./components/group/requests_panel');
const StartGroupPage = () => import('./components/start_group/page');
const ContactPage = () => import('./components/contact/page');
const HelpPage = () => import('./components/help/page.vue');
const EmailSettingsPage = () => import('./components/email_settings/page');
const DiscussionFormPage = () => import('./components/discussion/form_page');
const DiscussionTemplateFormPage = () => import('./components/discussion_template/form_page');
const DiscussionTemplateIndexPage = () => import('./components/discussion_template/index_page');
const DiscussionTemplateBrowsePage = () => import('./components/discussion_template/browse_page');
const UserPage = () => import('./components/user/page');
const StartTrialPage = () => import('./components/start_trial/page.vue');
const ReportPage = () => import('./components/report/page.vue');

// import './config/catch_navigation_duplicated.js';

import { createRouter, createWebHistory } from 'vue-router'

const groupPageChildren = [
  {path: 'tags/:tag?', component: GroupTagsPanel, meta: {noScroll: true} },
  {path: 'emails', redirect: to => ({ path: to.path.replace(/\/emails\/?$/, '/settings/email'), query: to.query })},
  {path: 'polls', component: PollsPanel, meta: {noScroll: true}},
  {path: 'calendar', component: CalendarPanel, meta: {noScroll: true}},
  {
    path: 'members/weights',
    redirect: to => ({ path: to.path.replace(/\/weights$/, ''), query: { ...to.query, mode: 'weights' } })
  },
  {path: 'members', component: MembersPanel, meta: {noScroll: true}},
  {path: 'membership_requests', component: MembershipRequestsPanel, meta: {noScroll: true}},
  {path: 'files', component: FilesPanel, meta: {noScroll: true}},
  {path: 'tasks', component: TasksPage, props: { embedded: true }, meta: {noScroll: true}},
  {path: 'bookmarks', component: BookmarksPage, props: { embedded: true }, meta: {noScroll: true}},
  {path: 'settings/profile', component: GroupSettingsProfilePage, meta: {noScroll: true}},
  {path: 'settings/privacy', component: GroupSettingsPrivacyPage, meta: {noScroll: true}},
  {path: 'settings/permissions', component: GroupSettingsPermissionsPage, meta: {noScroll: true}},
  {path: 'settings/features', component: GroupSettingsFeaturesPage, meta: {noScroll: true}},
  {path: 'settings/tags', component: GroupSettingsTagsPage, meta: {noScroll: true}},
  {path: 'settings/integrations', component: GroupSettingsIntegrationsPage, meta: {noScroll: true}},
  {path: 'settings/export', component: GroupSettingsExportPage, meta: {noScroll: true}},
  {path: 'settings/email', component: GroupEmailsPanel, meta: {noScroll: true}},
  {path: 'settings', component: GroupSettingsPanel, meta: {noScroll: true}},
  {path: ':stub?', component: ThreadsPanel, meta: {noScroll: true}}
];

const router = createRouter({
  history: createWebHistory(import.meta.env.BASE_URL),

  //   scrollBehavior(to, from, savedPosition) {
  //     if (savedPosition) {
  //       return savedPosition;
  //     } else if (to.meta.noScroll && from.meta.noScroll) {
  //       return window.scrollHeight;
  //     } else {
  //       return { x: 0, y: 0 };
  //     }
  //   },

  routes: [
    {path: '/demo', redirect: '/try'},
    {path: '/try', component: StartTrialPage},
    {path: '/users/sign_in', redirect: '/groups' },
    {path: '/users/sign_up', redirect: '/groups' },
    {path: '/tasks', component: TasksPage},
    {path: '/bookmarks', component: BookmarksPage},
    {path: '/report', component: ReportPage},
    {path: '/home', component: HomePage},
    {
      path: '/groups',
      component: GroupsPage,
      children: [
        { path: '', component: ThreadsPanel, props: { scope: 'all_groups' } },
        { path: 'polls', component: PollsPanel, props: { scope: 'all_groups' } },
        { path: 'polls_to_vote_on', component: PollsPanel, props: { scope: 'all_groups', defaultStatus: 'vote' } },
        { path: 'members', alias: 'people', component: GroupsPeoplePage, props: { embedded: true } },
        { path: 'files', component: FilesPanel, props: { scope: 'all_groups' } },
        { path: 'calendar', component: CalendarPanel, props: { scope: 'all_groups' } },
        { path: 'tasks', component: TasksPage, props: { embedded: true } },
        { path: 'bookmarks', component: BookmarksPage, props: { embedded: true } }
      ]
    },
    { path: '/dashboard/direct_discussions', redirect: '/direct' },
    { path: '/dashboard', redirect: to => ({ path: '/groups', query: to.query }) },
    { path: '/dashboard/:section', redirect: to => ({ path: `/groups/${to.params.section}`, query: to.query }) },
    {
      path: '/direct',
      component: DirectPage,
      children: [
        { path: '', component: ThreadsPanel, props: { scope: 'direct' } },
        { path: 'polls', component: PollsPanel, props: { scope: 'direct' } },
        { path: 'people', component: GroupsPeoplePage, props: { embedded: true, scope: 'direct' } },
        { path: 'calendar', component: CalendarPanel, props: { scope: 'direct' } },
        { path: 'tasks', component: TasksPage, props: { embedded: true, scope: 'direct' } }
      ]
    },
    {path: '/notifications', component: NotificationsPage},
    {path: '/inbox', redirect: to => ({ path: '/groups', query: { ...to.query, unread: '1' } })},
    {path: '/explore', component: ExplorePage},
    {path: '/profile', redirect: '/settings/profile'},
    {path: '/settings', component: SettingsPage},
    {path: '/settings/profile', component: ProfilePage},
    {path: '/settings/notifications', component: EmailSettingsPage},
    {path: '/settings/passkeys', component: PasskeysPage},
    {path: '/contact', component: ContactPage},
    {path: '/help', component: HelpPage},
    {path: '/email_preferences', redirect: to => ({ path: '/settings/notifications', query: to.query })},
    {path: '/p/:key/edit', component: PollFormPage },
    {path: '/p/:key/votes', component: PollVotesPage },
    {path: '/p/new', component: PollFormPage },
    {path: '/p/:key', component: TopicPage},
    {path: '/p/:key/comment/:comment_id', component: TopicPage},
    {path: '/p/:key/:stub', component: TopicPage},
    {path: '/p/:key/:stub/:sequence_id', component: TopicPage},
    {path: '/poll_templates/browse', component: PollTemplateBrowsePage},
    {path: '/poll_templates/new', component: PollTemplateFormPage},
    {path: '/poll_templates/:id/edit', component: PollTemplateFormPage},
    {path: '/u/:key/:stub?', component: UserPage },
    {path: '/d/new', component: DiscussionFormPage },
    {path: '/d/:key/edit', component: DiscussionFormPage },
    {path: '/discussion_templates/browse', component: DiscussionTemplateBrowsePage },
    {path: '/discussion_templates/new', component: DiscussionTemplateFormPage },
    {path: '/discussion_templates/:id', component: DiscussionTemplateFormPage },
    {path: '/discussion_templates', component: DiscussionTemplateIndexPage },
    {
      path: '/d/:key',
      component: TopicPage,
    },
    {
      path: '/d/:key/comment/:comment_id',
      component: TopicPage,
    },
    {
      path: '/d/:key/:stub',
      component: TopicPage,
    },
    {
      path: '/d/:key/:stub/:sequence_id',
      component: TopicPage,
    },
    {path: '/g/new', component: StartGroupPage},
    {path: '/g/:key', component: GroupPage, children: groupPageChildren, name: 'groupKey'},
    {path: '/:key', component: GroupPage, children: groupPageChildren},
    {path: '/', redirect: '/groups' }
  ]});

export default router;
