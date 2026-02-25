namespace :regions do
  desc "Import data wilayah Indonesia dari Laravolt CSV"
  task import_laravolt: :environment do
    Laravolt::IndonesiaImporter.import!

    puts "Import selesai."
    puts "Provinces: #{Province.count}"
    puts "Cities: #{City.count}"
    puts "Districts: #{District.count}"
    puts "Villages: #{Village.count}"
  end
end
