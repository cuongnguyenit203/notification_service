class NotificationsController < ApplicationController
  # Bỏ qua xác thực token của Rails vì đây là API giữa các server với nhau
  skip_before_action :verify_authenticity_token, raise: false

  def send_email
    order_id = params[:order_id]
    customer_email = params[:email]
    amount = params[:amount]

    # Giả lập hành động gửi email bằng cách in ra log của Server
    puts "=================================================="
    puts "📧 ĐANG GỬI EMAIL THÔNG BÁO..."
    puts "Chúc mừng đơn hàng ##{order_id} đã đặt thành công!"
    puts "Tổng tiền: #{amount} USD. Email gửi tới: #{customer_email}"
    puts "=================================================="

    # Trả về phản hồi cho bên Order biết là đã nhận được lệnh
    render json: { status: "success", message: "Notification triggered" }, status: :ok
  end
end
