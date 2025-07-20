module Api
  module V1
    module Admin
      class EarningsController < Api::BaseController
        before_action :authorize_access!

        def index
          page     = params[:page] || 1
          per_page = params[:per]  || 5

          creator_ids_with_earnings = Asset
            .joins(:user)
            .where(users: { role: :creator })
            .group("users.id")
            .sum(:price)

          earnings_array = creator_ids_with_earnings.map do |creator_id, total|
            { creator_id: creator_id, total_earnings: total.to_f }
          end

          paginated = Kaminari.paginate_array(earnings_array)
                              .page(page)
                              .per(per_page)

          render json: {
            data: paginated,
            meta: {
              page: paginated.current_page,
              per: paginated.limit_value,
              total_pages: paginated.total_pages,
              total_records: paginated.total_count
            }
          }
        end


        private

        def authorize_access!
          authorize(:access, :admin_namespace?)
        end
      end
    end
  end
end