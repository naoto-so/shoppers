class Admin::OrdersController < ApplicationController
  before_action :authenticate_user!
  before_action :if_not_admin

  def index
    @orders = Order.includes(:user, order_items: :item).order(created_at: :desc)
  end

  def show
    @order = Order.includes(:user, order_items: :item).find(params[:id])
  end

  private

  def if_not_admin
    redirect_to root_path unless current_user&.admin?
  end
end