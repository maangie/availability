require "rexml/document"
require "open-uri"
require "uri"

# SuperSaaS の無料 API から、予約の空き枠の開始と終了の日時を取り出す。
module Availability
  # 空き枠を問い合わせる URL を組み立てる。
  #
  # schedule_id:: SuperSaaS のスケジュールの ID
  # password:: SuperSaaS の管理者パスワード
  # from:: 取り出し始める日時 ("2014-06-05 00:00:00" など)
  # 戻り値:: URI::HTTPS
  def self.free_slots_uri(schedule_id, password, from)
    URI::HTTPS.build(host: "www.supersaas.com", path: "/api/free/#{URI.encode_www_form_component(schedule_id)}.xml",
                     query: URI.encode_www_form(from: from, password: password))
  end

  # API の XML から、空き枠の開始と終了の日時を取り出す。
  #
  # xml:: API の応答の本文
  # 戻り値:: [開始, 終了] の配列
  def self.parse(xml)
    REXML::Document.new(xml).root.elements.map do |slot|
      [ slot.attribute("start").to_s, slot.attribute("finish").to_s ]
    end
  end
end

if $PROGRAM_NAME == __FILE__
  # SCHEDULE_ID と ADMIN_PASSWORD を定義する (gitignore している)
  require_relative "secret"

  uri = Availability.free_slots_uri(SCHEDULE_ID, ADMIN_PASSWORD, "2014-06-05 00:00:00")
  Availability.parse(uri.open.read).each do |start, finish|
    puts "#{start} - #{finish}"
  end
end
