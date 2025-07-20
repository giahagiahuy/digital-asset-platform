module Purchases
  class CreatePurchaseService
    def initialize(user:, asset_ids:)
      @user = user
      @asset_ids = asset_ids
    end

    def call
      purchase = @user.purchases.create!
      assets = Asset.where(id: @asset_ids)

      assets.each do |asset|
        purchase.purchase_items.create!(asset: asset)
      end

      purchase
    end
  end
end
