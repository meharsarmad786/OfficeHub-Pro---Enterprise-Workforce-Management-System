require "test_helper"

class PaySlipsControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get pay_slips_index_url
    assert_response :success
  end

  test "should get show" do
    get pay_slips_show_url
    assert_response :success
  end
end
