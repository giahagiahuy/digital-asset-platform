class BulkImportWorkerJob < ApplicationJob
  queue_as :default

  def perform(user_id, file_path)
    user = User.find(user_id)
    return unless user&.creator?

    file = File.read(file_path)

    begin
      records = JSON.parse(file)
    rescue JSON::ParserError => e
      Rails.logger.error("#### Invalid JSON: #{e.message}")
      return
    end

    unless records.is_a?(Array)
      Rails.logger.error("#### JSON is not an array of assets")
      return
    end

    imported = 0
    skipped = 0

    records.each_with_index do |asset_data, i|
      missing_fields = %w[title description file_url price].select { |f| asset_data[f].blank? }

      if missing_fields.any?
        Rails.logger.warn("Skipping record ##{i + 1}: missing #{missing_fields.join(', ')}")
        skipped += 1
        next
      end

      asset = user.assets.build(
        title: asset_data["title"],
        description: asset_data["description"],
        file_url: asset_data["file_url"],
        price: asset_data["price"]
      )

      if asset.save
        imported += 1
      else
        Rails.logger.warn("#### Failed to save asset ##{i + 1}: #{asset.errors.full_messages.join(', ')}")
        skipped += 1
      end
    end

    Rails.logger.info("#### Import complete: #{imported} imported, #{skipped} skipped.")
  ensure
    File.delete(file_path) if File.exist?(file_path)
  end
end
