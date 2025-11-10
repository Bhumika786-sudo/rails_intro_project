require "test_helper"

class TransitRoutesControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get transit_routes_index_url
    assert_response :success
  end

  test "should get show" do
    get transit_routes_show_url
    assert_response :success
  end
end
