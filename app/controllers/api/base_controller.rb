module Api
  class BaseController < ActionController::API
    include Pundit::Authorization
    include Api::Errorable

    def current_user
      User.find_by(email: params[:as_user])
    end
  end
end