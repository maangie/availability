require "minitest/autorun"
require_relative "../availability"

# Availability のテスト。SuperSaaS には問い合わせない。
class AvailabilityTest < Minitest::Test
  # 問い合わせる URL に、スケジュールの ID・開始日時・パスワードが入ることを確かめる。
  #
  # 戻り値:: なし
  def test_問い合わせるURLを組み立てる
    uri = Availability.free_slots_uri("my schedule", "p@ss", "2014-06-05 00:00:00")

    assert_equal "https://www.supersaas.com/api/free/my+schedule.xml", "#{uri.scheme}://#{uri.host}#{uri.path}"
    assert_equal({ "from" => "2014-06-05 00:00:00", "password" => "p@ss" }, URI.decode_www_form(uri.query).to_h)
  end

  # API の XML から、空き枠の開始と終了の日時を取り出すことを確かめる。
  #
  # 戻り値:: なし
  def test_空き枠の開始と終了を取り出す
    xml = <<~XML
      <?xml version="1.0" encoding="UTF-8"?>
      <slots>
        <slot start="2014-06-05 10:00" finish="2014-06-05 11:00"><title>空き</title></slot>
        <slot start="2014-06-06 13:00" finish="2014-06-06 14:30"><title>空き</title></slot>
      </slots>
    XML

    assert_equal [ [ "2014-06-05 10:00", "2014-06-05 11:00" ], [ "2014-06-06 13:00", "2014-06-06 14:30" ] ],
                 Availability.parse(xml)
  end

  # 空き枠が無ければ空の配列を返すことを確かめる。
  #
  # 戻り値:: なし
  def test_空き枠が無ければ空の配列を返す
    assert_equal [], Availability.parse(%(<?xml version="1.0"?><slots/>))
  end
end
