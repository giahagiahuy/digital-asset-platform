AccessPolicy = Struct.new(:user, :access) do
  %i[admin customer creator].each do |role|
    define_method("#{role}_namespace?".to_sym) do
      user&.public_send("#{role}?")
    end
  end
end
