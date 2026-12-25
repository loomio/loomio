require "test_helper"

class HotCellInitializerTest < ActiveSupport::TestCase
  test "Hot Cell PDF previewers accept PDF blobs and reject non-PDF blobs on Rails main" do
    pdf_blob = ActiveStorage::Blob.new(filename: "minutes.pdf", content_type: "application/pdf")
    png_blob = ActiveStorage::Blob.new(filename: "avatar.png", content_type: "image/png")
    nil_blob = ActiveStorage::Blob.new(filename: "unknown", content_type: nil)

    [
      ActiveStorage::HotCell::Client::Previewers::Pdf::Poppler,
      ActiveStorage::HotCell::Client::Previewers::Pdf::Mutool
    ].each do |previewer|
      assert previewer.accept?(pdf_blob), "#{previewer} should accept application/pdf"
      refute previewer.accept?(png_blob), "#{previewer} should reject image/png"
      refute previewer.accept?(nil_blob), "#{previewer} should reject nil content_type"
    end
  end

  test "Hot Cell analyzers and video previewer accept matching blobs without error" do
    png_blob = ActiveStorage::Blob.new(filename: "avatar.png", content_type: "image/png")
    mp4_blob = ActiveStorage::Blob.new(filename: "clip.mp4", content_type: "video/mp4")
    mp3_blob = ActiveStorage::Blob.new(filename: "note.mp3", content_type: "audio/mpeg")

    assert ActiveStorage::HotCell::Client::Previewers::Video::FFmpeg.accept?(mp4_blob)
    refute ActiveStorage::HotCell::Client::Previewers::Video::FFmpeg.accept?(png_blob)

    assert ActiveStorage::HotCell::Client::Analyzers::Image::Vips.accept?(png_blob)
    refute ActiveStorage::HotCell::Client::Analyzers::Image::Vips.accept?(mp4_blob)

    assert ActiveStorage::HotCell::Client::Analyzers::Video::FFprobe.accept?(mp4_blob)
    refute ActiveStorage::HotCell::Client::Analyzers::Video::FFprobe.accept?(png_blob)

    assert ActiveStorage::HotCell::Client::Analyzers::Audio::FFprobe.accept?(mp3_blob)
    refute ActiveStorage::HotCell::Client::Analyzers::Audio::FFprobe.accept?(png_blob)
  end

  test "blob.representation works for images and PDFs when Hot Cell previewers are configured" do
    png_blob = ActiveStorage::Blob.new(filename: "avatar.png", content_type: "image/png")
    pdf_blob = ActiveStorage::Blob.new(filename: "minutes.pdf", content_type: "application/pdf")

    original_previewers = ActiveStorage.previewers
    ActiveStorage.previewers = [
      ActiveStorage::HotCell::Client::Previewers::Pdf::Poppler,
      ActiveStorage::HotCell::Client::Previewers::Video::FFmpeg
    ]

    refute png_blob.previewable?
    assert_kind_of ActiveStorage::VariantWithRecord, png_blob.representation(resize_to_limit: [ 128, 128 ])

    assert pdf_blob.previewable?
    assert_kind_of ActiveStorage::Preview, pdf_blob.representation(resize_to_limit: [ 128, 128 ])
  ensure
    ActiveStorage.previewers = original_previewers
  end
end
