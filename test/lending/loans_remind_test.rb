require 'minitest/autorun'
require_relative '../../lending/loans'

class LoansRemindTest < Minitest::Test
  def test_checkout_day_is_not_a_reminder_day
    refute Loans.remind?(10, 10, 3)
    refute Loans.remind?(0, 0, 1)
  end

  def test_reminders_repeat_only_after_checkout
    refute Loans.remind?(10, 7, 3)
    refute Loans.remind?(10, 11, 3)
    assert Loans.remind?(10, 13, 3)
    assert Loans.remind?(10, 16, 3)
    refute Loans.remind?(10, 17, 3)
    assert Loans.remind?(0, 1, 1)
  end
end
