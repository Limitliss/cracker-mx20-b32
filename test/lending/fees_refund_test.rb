require 'minitest/autorun'
require_relative '../../lending/fees'

class FeesRefundTest < Minitest::Test
  def test_prorates_before_rounding
    assert_equal 667, Fees.refund(1000, 8, 12)
    assert_equal 1000, Fees.refund(1000, 12, 12)
  end

  def test_rounds_to_nearest_cent_with_halves_up
    assert_equal 2, Fees.refund(5, 1, 3)
    assert_equal 1, Fees.refund(4, 1, 3)
    assert_equal 3, Fees.refund(5, 1, 2)
  end

  def test_zero_and_exact_refunds
    assert_equal 0, Fees.refund(1000, 0, 12)
    assert_equal 0, Fees.refund(0, 8, 12)
    assert_equal 500, Fees.refund(1000, 6, 12)
  end

  def test_large_integer_refund_stays_exact
    total = 10**20 + 1
    assert_equal (total + 1) / 2, Fees.refund(total, 1, 2)
  end
end
