require 'minitest/autorun'
require_relative '../../lending/fees'

class FeesTopUpTest < Minitest::Test
  def test_exact_pack_shortfalls_do_not_buy_an_extra_pack
    assert_equal 200, Fees.top_up(25, 0)
    assert_equal 400, Fees.top_up(60, 10)
  end

  def test_partial_packs_round_up
    assert_equal 200, Fees.top_up(11, 10)
    assert_equal 400, Fees.top_up(36, 10)
  end

  def test_sufficient_credit_needs_no_pack
    assert_equal 0, Fees.top_up(10, 10)
    assert_equal 0, Fees.top_up(10, 20)
    assert_equal 0, Fees.top_up(0, 0)
  end
end
