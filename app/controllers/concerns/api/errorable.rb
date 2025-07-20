module Api
  module Errorable
    extend ActiveSupport::Concern

    included do
      rescue_from StandardError do |e|
        Rails.logger.error e.message
        Rails.logger.error e.backtrace.join("\n")
        render jsonapi_errors: [{ status: '500', title: 'Internal Server Error' }], status: :internal_server_error
      end

      rescue_from ActionController::ParameterMissing do |e|
        render jsonapi_errors: [{ status: '400', title: 'Missing parameters', detail: e.message }], status: :bad_request
      end

      rescue_from ArgumentError do |e|
        render jsonapi_errors: [{ status: '400', title: 'Invalid parameters', detail: e.message }], status: :bad_request
      end

      rescue_from ActiveModel::ValidationError do |e|
        render jsonapi_errors: [{ status: '400', title: 'Validation Error', detail: e.message }],
               status: :unprocessable_entity
      end

      rescue_from ActiveRecord::RecordNotFound do |e|
        render jsonapi_errors: [{ status: '404', title: 'Not found',
                                  detail: "The #{e.model.downcase} resource cannot be found" }], status: :not_found
      end

      rescue_from Pundit::NotAuthorizedError do
        render jsonapi_errors: [{ status: '403', title: 'Not authorized',
                                  detail: 'You are not authorized to perform this action' }],
               status: :forbidden
      end
    end
  end
end
