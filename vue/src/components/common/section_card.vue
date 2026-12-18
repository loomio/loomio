<script setup lang="js">
import { computed, inject, useAttrs } from 'vue';

defineOptions({ inheritAttrs: false });

const {
  title,
  icon,
  to,
  active = false,
  badge = null,
  collapse = 'xs'
} = defineProps({
  title: { type: String, required: true },
  icon: { type: String, required: true },
  to: { type: [String, Object], required: true },
  active: { type: Boolean, default: false },
  badge: { type: Number, default: null },
  collapse: {
    type: String,
    default: 'xs',
    validator: value => ['always', 'lg', 'md', 'sm', 'xs'].includes(value)
  }
});

const attrs = useAttrs();
const context = inject(Symbol.for('loomio.sectionCards'), null);

const isResponsive = computed(() => Boolean(context?.responsive?.value));
const hasBadge = computed(() => badge !== null && badge !== undefined);

const collapsed = computed(() => {
  if (!isResponsive.value) { return false; }
  const width = context.containerWidth.value;
  if (width <= 380) { return true; }
  if (active) { return false; }
  if (collapse === 'always') { return true; }
  if (collapse === 'lg') { return width < 900; }
  if (collapse === 'md') { return width <= 680; }
  if (collapse === 'sm') { return width <= 500; }
  return false;
});

const cardClasses = computed(() => [
  `section-card--collapse-${collapse}`,
  { 'section-card--active': active }
]);

const extraAttrs = computed(() => {
  const { class: _class, ...rest } = attrs;
  return rest;
});
</script>

<template lang="pug">
v-tooltip(location="bottom" :text="title" :disabled="!collapsed")
  template(#activator="{ props: activatorProps }")
    v-card.section-card(
      v-bind="{ ...extraAttrs, ...activatorProps }"
      :class="[attrs.class, cardClasses]"
      variant="tonal"
      :color="active ? 'primary' : undefined"
      :active="false"
      :to="to"
      :aria-label="title"
    )
      .section-card__inner
        v-badge.section-card__badge(
          v-if="hasBadge"
          :model-value="badge > 0"
          :content="badge"
        )
          common-icon(:name="icon")
        common-icon(v-else :name="icon")
        .section-card__label
          .text-title-small.text-truncate {{ title }}
          .text-body-small.text-medium-emphasis.text-truncate(v-if="$slots.subtitle")
            slot(name="subtitle")
</template>

<style scoped>
.section-card {
  flex: 1 1 0;
  min-width: 0;
  min-height: 58px;
  display: flex;
  align-items: center;
}

.section-card__inner {
  display: flex;
  align-items: center;
  gap: 12px;
  padding: 10px 12px;
  width: 100%;
  min-width: 0;
}

.section-card__label {
  min-width: 0;
  flex: 1 1 auto;
}

/* Badges only show when a card is collapsed to a tile */
.section-card__badge :deep(.v-badge__badge) {
  display: none;
  background-color: rgb(var(--v-theme-surface));
  color: rgba(var(--v-theme-on-surface), 0.72);
  border: 1px solid rgba(var(--v-theme-on-surface), 0.22);
}

/* Secondary sections start as compact icon+badge tiles */
.section-card--collapse-always {
  flex: 0 0 58px;
}
.section-card--collapse-always .section-card__inner {
  justify-content: center;
  padding: 0;
}
.section-card--collapse-always .section-card__label {
  display: none;
}
.section-card--collapse-always .section-card__badge :deep(.v-badge__badge) {
  display: inline-flex;
}

/* Collapse lg cards (Calendar) to tile below 900px */
@container section-cards (max-width: 899px) {
  .section-card--collapse-lg {
    flex: 0 0 58px;
  }
  .section-card--collapse-lg .section-card__inner {
    justify-content: center;
    padding: 0;
  }
  .section-card--collapse-lg .section-card__label {
    display: none;
  }
  .section-card--collapse-lg .section-card__badge :deep(.v-badge__badge) {
    display: inline-flex;
  }
}

/* Collapse md cards (Members / People) to tile below 680px */
@container section-cards (max-width: 680px) {
  .section-card--collapse-md {
    flex: 0 0 58px;
  }
  .section-card--collapse-md .section-card__inner {
    justify-content: center;
    padding: 0;
  }
  .section-card--collapse-md .section-card__label {
    display: none;
  }
  .section-card--collapse-md .section-card__badge :deep(.v-badge__badge) {
    display: inline-flex;
  }
}

/* Collapse sm cards (Polls) to tile and tighten tile width below 500px */
@container section-cards (max-width: 500px) {
  .section-card--collapse-sm,
  .section-card--collapse-md,
  .section-card--collapse-lg,
  .section-card--collapse-always {
    flex: 0 0 48px;
  }
  .section-card--collapse-sm .section-card__inner {
    justify-content: center;
    padding: 0;
  }
  .section-card--collapse-sm .section-card__label {
    display: none;
  }
  .section-card--collapse-sm .section-card__badge :deep(.v-badge__badge) {
    display: inline-flex;
  }
}

/* Active tab always expands to full card view */
@container section-cards (min-width: 381px) {
  .section-card.section-card--active {
    flex: 1 1 0;
  }
  .section-card.section-card--active .section-card__inner {
    justify-content: flex-start;
    padding: 10px 12px;
  }
  .section-card.section-card--active .section-card__label {
    display: block;
  }
  .section-card.section-card--active .section-card__badge :deep(.v-badge__badge) {
    display: none;
  }
}

/* Below 380px: all equal icon+badge tiles in one row */
@container section-cards (max-width: 380px) {
  .section-card {
    flex: 1 1 0;
  }
  .section-card .section-card__inner {
    justify-content: center;
    padding: 0;
  }
  .section-card .section-card__label {
    display: none;
  }
  .section-card__badge :deep(.v-badge__badge) {
    display: inline-flex;
  }
}
</style>
