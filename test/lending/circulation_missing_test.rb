require 'minitest/autorun'
require_relative '../../lending/circulation'

class CirculationMissingTest < Minitest::Test
  def test_each_stock_entry_satisfies_only_one_request
    requests = [7, 2, 7, 3, 2, 7]
    stock = [7, 2, 7]

    assert_equal [3, 2, 7], Circulation.missing(requests, stock)
    assert_equal [7, 2, 7, 3, 2, 7], requests
    assert_equal [7, 2, 7], stock
  end

  def test_empty_and_surplus_stock
    assert_equal [], Circulation.missing([], [1])
    assert_equal [2, 2], Circulation.missing([2, 2], [])
    assert_equal [], Circulation.missing([2, 2], [2, 2, 2])
  end
end
