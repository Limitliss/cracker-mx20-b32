require 'minitest/autorun'
require_relative '../../lending/fees'

class FeesWaiverTest < Minitest::Test
  def test_zero_charges_do_not_prevent_positive_waiver
    charges = [0, 40, 15, 15, 0].freeze
    assert_equal 55, Fees.waiver(charges)
    assert_equal [0, 40, 15, 15, 0], charges
  end

  def test_no_positive_charges
    assert_equal 0, Fees.waiver([])
    assert_equal 0, Fees.waiver([0, 0])
  end

  def test_waives_only_one_smallest_positive_charge
    assert_equal 40, Fees.waiver([15, 40])
    assert_equal 15, Fees.waiver([15, 15])
    assert_equal 0, Fees.waiver([15])
  end
end
