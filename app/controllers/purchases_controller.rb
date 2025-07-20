require "open-uri"

class PurchasesController < BaseController

  def create
    Purchases::CreatePurchaseService.new(user: current_user, asset_ids: params[:asset_ids]).call
    redirect_to purchases_path(as_user: current_user.email), notice: "Purchase successful!"
  end


  def index
    @purchases = current_user&.purchases&.includes(:assets).page(params[:page]).per(5)
  end

  def download
    asset = Asset.find_by(id: params[:asset_id])
    result = AssetDownloader.new(asset).download

    begin
      io = URI.open(asset.file_url)

      send_data io.read,
                filename: File.basename(asset.file_url),
                disposition: 'attachment',
                type: io.content_type
    rescue OpenURI::HTTPError => e
      render plain: "Unable to fetch file: #{e.message}", status: :bad_gateway
    end
  end

  private

  def purchased_asset_ids
    @purchased_asset_ids ||= current_user.purchases.joins(:assets).pluck('assets.id').uniq
  end
end
