class AssetPolicy < ApplicationPolicy
  def import?
    user&.creator?
  end
end
