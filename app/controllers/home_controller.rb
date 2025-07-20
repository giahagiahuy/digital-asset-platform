class HomeController < ApplicationController
  def index
    @creators = User.creator
    @customers = User.customer
  end
end
