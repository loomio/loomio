# frozen_string_literal: true

module LoomioHotCell
  class UnprocessableUpload < StandardError; end
  class ConversionTemporarilyUnavailable < StandardError; end
end

HotCell.root  = ENV["HOTCELL_ROOT"]  # unset disables Hot Cell routing
HotCell.group = ENV["HOTCELL_GROUP"] # shared gid between app and cell

HotCell.register "active_storage",
  permanent: LoomioHotCell::UnprocessableUpload,
  transient: LoomioHotCell::ConversionTemporarilyUnavailable

# Rails main removed PopplerPDFPreviewer.pdf?(content_type) and MuPDFPreviewer.pdf?(content_type)
# in favor of ActiveStorage::Blob#pdf?, while activestorage-hotcell-client 1.2.0 still calls
# `pdf? blob.content_type` from `accept?`.
[
  ActiveStorage::HotCell::Client::Previewers::Pdf::Poppler,
  ActiveStorage::HotCell::Client::Previewers::Pdf::Mutool
].each do |previewer|
  next if previewer.respond_to?(:pdf?)

  previewer.define_singleton_method(:accept?) do |blob|
    blob.pdf?
  end
end

if ENV["HOTCELL_ROOT"].present?
  Rails.application.config.after_initialize { HotCell.describe_cells }
end
