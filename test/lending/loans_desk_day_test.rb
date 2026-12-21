require 'minitest/autorun'
require_relative '../../lending/loans'

class LoansDeskDayTest < Minitest::Test
  def test_weekends_advance_to_monday
    assert_equal 7, Loans.desk_day(5)
    assert_equal 7, Loans.desk_day(6)
    assert_equal 14, Loans.desk_day(12)
    assert_equal 14, Loans.desk_day(13)
  end

  def test_open_weekdays_are_unchanged
    [0, 7, 70].each do |monday|
      (0..4).each do |offset|
        day = monday + offset
        assert_equal day, Loans.desk_day(day)
      end
    end
  end
end
