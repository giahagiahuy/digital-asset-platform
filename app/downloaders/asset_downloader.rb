require 'open-uri'

class AssetDownloader
  def initialize(asset)
    @asset = asset
  end

  def download
    io = URI.open(@asset.file_url)
    {
      data: io.read,
      content_type: io.content_type,
      filename: File.basename(@asset.file_url)
    }
  end
end
