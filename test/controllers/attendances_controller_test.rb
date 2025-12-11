require "test_helper"

class AttendancesControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get attendances_index_url
    assert_response :success
  end

  test "should get new" do
    get attendances_new_url
    assert_response :success
  end

  test "should get create" do
    get attendances_create_url
    assert_response :success
  end

  test "should get show" do
    get attendances_show_url
    assert_response :success
  end

  test "should get update" do
    get attendances_update_url
    assert_response :success
  end

  test "should get check_in" do
    get attendances_check_in_url
    assert_response :success
  end

  test "should get check_out" do
    get attendances_check_out_url
    assert_response :success
  end
end
