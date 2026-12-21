require 'minitest/autorun'
require_relative '../../lending/catalog'

class CatalogChecksumTest < Minitest::Test
  def test_accepts_isbn_with_weights_starting_at_one
    assert Catalog.checksum?('9780306406157'.freeze)
    assert Catalog.checksum?('9781861972712'.freeze)
  end

  def test_rejects_check_digit_valid_only_with_reversed_weights
    refute Catalog.checksum?('9780306406159'.freeze)
  end

  def test_checks_every_possible_check_digit
    valid = (0..9).select { |digit| Catalog.checksum?("978030640615#{digit}") }
    assert_equal [7], valid
  end
end
