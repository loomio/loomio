PgSearch.multisearch_options = {
  using: {
    tsearch: {
      prefix: true,
      negation: true,
      tsvector_column: 'ts_content',
      highlight: {
        StartSel: "\uE000",
        StopSel: "\uE001",
      }
    },
  }
}