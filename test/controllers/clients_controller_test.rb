require "test_helper"

class ClientsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @client = clients(:one) # usa un fixture de cliente
  end

  test "should get index" do
    get clients_url
    assert_response :success
  end

  test "should get new" do
    get new_client_url
    assert_response :success
  end

  test "should create client" do
    assert_difference('Client.count') do
      post clients_url, params: { client: { name: "Juan", client_type: "Individual", phone_number: "123456", email: "test@mail.com", address: "Calle 123" } }
    end
    assert_redirected_to clients_url
  end

  test "should get edit" do
    get edit_client_url(@client)
    assert_response :success
  end

  test "should update client" do
    patch client_url(@client), params: { client: { name: "Juan Actualizado" } }
    assert_redirected_to clients_url
  end

  test "should destroy client" do
    assert_difference('Client.count', -1) do
      delete client_url(@client)
    end
    assert_redirected_to clients_url
  end
end
