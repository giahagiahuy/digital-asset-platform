class AssetsController < BaseController

  def index
    @assets = Asset.page(params[:page]).per(5)
  end

  def import_form
    authorize Asset, :import?
  end
  
  def bulk_import
    uploaded_file = params[:file]
    file_path = Rails.root.join('tmp', "import_#{SecureRandom.uuid}.json")
    File.write(file_path, uploaded_file.read)
    BulkImportWorkerJob.perform_later(current_user.id, file_path.to_s)

    redirect_to import_form_assets_path, notice: "Import is being processed please wait few minutes."
  end
end 