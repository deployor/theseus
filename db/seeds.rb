# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
SourceTag.find_or_create_by!(
  name: "Theseus web interface",
  slug: "theseus_web",
  owner: "Nora",
)

return_address = ReturnAddress.find_or_create_by!(id: 1) do |address|
  address.name = "Hack Club"
  address.line_1 = "212 Battery St"
  address.line_2 = "Unit 3"
  address.city = "Burlington"
  address.state = "VT"
  address.postal_code = "05401"
  address.country = "US"
  address.shared = true
end
return_address.update!(
  name: "Hack Club",
  line_1: "212 Battery St",
  line_2: "Unit 3",
  city: "Burlington",
  state: "VT",
  postal_code: "05401",
  country: "US",
  shared: true,
)

mailer_id = USPS::MailerId.find_or_create_by(id: 1) do |mid|
  mid.name = "Hack Club (Burlington)"
  mid.crid = "40039652"
  mid.mid = "903258919"
end
mailer_id.update!(name: "Hack Club (Burlington)")

# Warehouse::PurposeCode.find_or_create_by!(
#   code: Rails.env.production? ? 'HQ' : 'HQ-dev',
#   description: 'general HQ mailing'
# )
