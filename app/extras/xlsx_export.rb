require "cgi"
require "zip"

module XlsxExport
  CELL_CHAR_MAX = 32_767
  SHEET_NAME_CHAR_MAX = 31
  INVALID_XML_CONTROL_CHARS = /[\x00-\x08\x0B\x0C\x0E-\x1F]/
  INVALID_SHEET_NAME_CHARS = /[:\\\/?*\[\]]/
  MIME_TYPE = "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet"

  MAIN_NS = "http://schemas.openxmlformats.org/spreadsheetml/2006/main"
  REL_NS = "http://schemas.openxmlformats.org/officeDocument/2006/relationships"
  PKG_REL_NS = "http://schemas.openxmlformats.org/package/2006/relationships"
  CONTENT_TYPES_NS = "http://schemas.openxmlformats.org/package/2006/content-types"

  # Build an in-memory OOXML (.xlsx) workbook with pure Ruby + rubyzip from
  # { sheet_name => { headers: [...], rows: [...] } }.
  # All text cells use inlineStr (never <f>), so user-authored strings starting
  # with "=", "+", "-", or "@" are never evaluated as spreadsheet formulas.
  def self.build(sheets)
    entries = normalize_sheets(sheets)

    buffer = Zip::OutputStream.write_buffer do |zip|
      write_entry(zip, "[Content_Types].xml", content_types_xml(entries.size))
      write_entry(zip, "_rels/.rels", root_rels_xml)
      write_entry(zip, "xl/workbook.xml", workbook_xml(entries))
      write_entry(zip, "xl/_rels/workbook.xml.rels", workbook_rels_xml(entries.size))
      write_entry(zip, "xl/styles.xml", styles_xml)

      entries.each_with_index do |entry, index|
        write_entry(zip, "xl/worksheets/sheet#{index + 1}.xml", worksheet_xml(entry[:headers], entry[:rows]))
      end
    end

    buffer.string
  end

  def self.column_name(index)
    name = +""
    n = index + 1
    while n > 0
      n, rem = (n - 1).divmod(26)
      name.prepend((65 + rem).chr)
    end
    name
  end

  def self.sanitize_string(text)
    cleaned = text.to_s.encode("UTF-8", invalid: :replace, undef: :replace)
                  .gsub("\r\n", "\n")
                  .tr("\r", "\n")
                  .gsub(INVALID_XML_CONTROL_CHARS, "")
    return cleaned if cleaned.length <= CELL_CHAR_MAX

    "#{cleaned[0, CELL_CHAR_MAX - 1]}…"
  end

  def self.normalize_sheets(sheets)
    used_names = {}
    sheets.map do |raw_name, table|
      base = sanitize_string(raw_name.to_s).gsub(INVALID_SHEET_NAME_CHARS, " ").strip
      base = "Sheet" if base.empty?
      base = base[0, SHEET_NAME_CHAR_MAX]
      name = base
      suffix = 2
      while used_names[name.downcase]
        tag = " #{suffix}"
        name = "#{base[0, SHEET_NAME_CHAR_MAX - tag.length]}#{tag}"
        suffix += 1
      end
      used_names[name.downcase] = true
      { name: name, headers: table.fetch(:headers), rows: table.fetch(:rows) }
    end
  end

  def self.write_entry(zip, path, content)
    zip.put_next_entry(path)
    zip.write(content)
  end

  def self.escape_xml(text)
    CGI.escapeHTML(text)
  end

  def self.content_types_xml(sheet_count)
    overrides = (1..sheet_count).map do |i|
      %(<Override PartName="/xl/worksheets/sheet#{i}.xml" ContentType="application/vnd.openxmlformats-officedocument.spreadsheetml.worksheet+xml"/>)
    end.join

    <<~XML
      <?xml version="1.0" encoding="UTF-8" standalone="yes"?>
      <Types xmlns="#{CONTENT_TYPES_NS}">
        <Default Extension="rels" ContentType="application/vnd.openxmlformats-package.relationships+xml"/>
        <Default Extension="xml" ContentType="application/xml"/>
        <Override PartName="/xl/workbook.xml" ContentType="application/vnd.openxmlformats-officedocument.spreadsheetml.sheet.main+xml"/>
        <Override PartName="/xl/styles.xml" ContentType="application/vnd.openxmlformats-officedocument.spreadsheetml.styles+xml"/>
        #{overrides}
      </Types>
    XML
  end

  def self.root_rels_xml
    <<~XML
      <?xml version="1.0" encoding="UTF-8" standalone="yes"?>
      <Relationships xmlns="#{PKG_REL_NS}">
        <Relationship Id="rId1" Type="#{REL_NS}/officeDocument" Target="xl/workbook.xml"/>
      </Relationships>
    XML
  end

  def self.workbook_xml(entries)
    sheets_xml = entries.each_with_index.map do |entry, i|
      %(<sheet name="#{escape_xml(entry[:name])}" sheetId="#{i + 1}" r:id="rId#{i + 1}"/>)
    end.join

    <<~XML
      <?xml version="1.0" encoding="UTF-8" standalone="yes"?>
      <workbook xmlns="#{MAIN_NS}" xmlns:r="#{REL_NS}">
        <sheets>#{sheets_xml}</sheets>
      </workbook>
    XML
  end

  def self.workbook_rels_xml(sheet_count)
    sheet_rels = (1..sheet_count).map do |i|
      %(<Relationship Id="rId#{i}" Type="#{REL_NS}/worksheet" Target="worksheets/sheet#{i}.xml"/>)
    end.join

    <<~XML
      <?xml version="1.0" encoding="UTF-8" standalone="yes"?>
      <Relationships xmlns="#{PKG_REL_NS}">
        #{sheet_rels}
        <Relationship Id="rId#{sheet_count + 1}" Type="#{REL_NS}/styles" Target="styles.xml"/>
      </Relationships>
    XML
  end

  # Minimal valid stylesheet: style 0 is default, style 1 is bold header text.
  # Excel requires both "none" and "gray125" fills to be defined first.
  def self.styles_xml
    <<~XML
      <?xml version="1.0" encoding="UTF-8" standalone="yes"?>
      <styleSheet xmlns="#{MAIN_NS}">
        <fonts count="2">
          <font><sz val="11"/><name val="Calibri"/></font>
          <font><b/><sz val="11"/><name val="Calibri"/></font>
        </fonts>
        <fills count="2">
          <fill><patternFill patternType="none"/></fill>
          <fill><patternFill patternType="gray125"/></fill>
        </fills>
        <borders count="1">
          <border><left/><right/><top/><bottom/><diagonal/></border>
        </borders>
        <cellStyleXfs count="1">
          <xf numFmtId="0" fontId="0" fillId="0" borderId="0"/>
        </cellStyleXfs>
        <cellXfs count="2">
          <xf numFmtId="0" fontId="0" fillId="0" borderId="0" xfId="0"/>
          <xf numFmtId="0" fontId="1" fillId="0" borderId="0" xfId="0" applyFont="1"/>
        </cellXfs>
      </styleSheet>
    XML
  end

  def self.worksheet_xml(headers, rows)
    xml = +%(<?xml version="1.0" encoding="UTF-8" standalone="yes"?>\n)
    xml << %(<worksheet xmlns="#{MAIN_NS}">)
    xml << %(<sheetViews><sheetView workbookViewId="0"><pane ySplit="1" topLeftCell="A2" activePane="bottomLeft" state="frozen"/></sheetView></sheetViews>)
    xml << "<sheetData>"

    xml << row_xml(1, headers, style_index: 1, force_string: true)
    rows.each_with_index do |row, idx|
      xml << row_xml(idx + 2, row)
    end

    xml << "</sheetData></worksheet>"
    xml
  end

  def self.row_xml(row_number, values, style_index: nil, force_string: false)
    cells = +""
    values.each_with_index do |value, col_index|
      next if value.nil?

      ref = "#{column_name(col_index)}#{row_number}"
      style_attr = style_index ? %( s="#{style_index}") : ""

      if !force_string && (value == true || value == false)
        cells << %(<c r="#{ref}"#{style_attr} t="b"><v>#{value ? 1 : 0}</v></c>)
      elsif !force_string && value.is_a?(Numeric) && (!value.respond_to?(:finite?) || value.finite?)
        cells << %(<c r="#{ref}"#{style_attr}><v>#{value}</v></c>)
      else
        text = value.is_a?(Time) ? value.iso8601 : sanitize_string(value)
        cells << %(<c r="#{ref}"#{style_attr} t="inlineStr"><is><t xml:space="preserve">#{escape_xml(text)}</t></is></c>)
      end
    end

    %(<row r="#{row_number}">#{cells}</row>)
  end
end
