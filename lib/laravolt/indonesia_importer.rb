require "csv"
require "net/http"

module Laravolt
  class IndonesiaImporter
    BASE_CSV_URL = "https://raw.githubusercontent.com/laravolt/indonesia/master/resources/csv"
    BATCH_SIZE = 1_000

    class << self
      def import!(logger: Rails.logger)
        logger.info "[LaravoltImporter] Starting import..."
        now = Time.current

        provinces_rows = province_rows(now)

        ActiveRecord::Base.transaction do
          Village.delete_all
          District.delete_all
          City.delete_all
          Province.delete_all

          insert_in_batches(Province, provinces_rows)
          insert_in_batches(City, city_rows(now))
          insert_in_batches(District, district_rows(now))
          import_villages(provinces_rows.map { |row| row[:code] }, now)
        end

        logger.info "[LaravoltImporter] Import completed."
      end

      private

      def province_rows(now)
        parse_csv(fetch_csv("provinces.csv")).map do |row|
          {
            code: normalize_text(row[0]),
            name: normalize_text(row[1]),
            latitude: to_decimal(row[2]),
            longitude: to_decimal(row[3]),
            created_at: now,
            updated_at: now
          }
        end
      end

      def city_rows(now)
        parse_csv(fetch_csv("cities.csv")).map do |row|
          {
            code: normalize_text(row[0]),
            province_code: normalize_text(row[1]),
            name: normalize_text(row[2]),
            latitude: to_decimal(row[3]),
            longitude: to_decimal(row[4]),
            created_at: now,
            updated_at: now
          }
        end
      end

      def district_rows(now)
        parse_csv(fetch_csv("districts.csv")).map do |row|
          {
            code: normalize_text(row[0]),
            city_code: normalize_text(row[1]),
            name: normalize_text(row[2]),
            latitude: to_decimal(row[3]),
            longitude: to_decimal(row[4]),
            created_at: now,
            updated_at: now
          }
        end
      end

      def import_villages(province_codes, now)
        province_codes.each do |province_code|
          rows_buffer = []

          parse_csv(fetch_csv("villages/#{province_code}.csv")).each do |row|
            rows_buffer << {
              code: normalize_text(row[0]),
              district_code: normalize_text(row[1]),
              name: normalize_text(row[2]),
              latitude: to_decimal(row[3]),
              longitude: to_decimal(row[4]),
              postal_code: normalize_text(row[5]),
              created_at: now,
              updated_at: now
            }

            flush_rows(Village, rows_buffer)
          end

          insert_in_batches(Village, rows_buffer)
        end
      end

      def flush_rows(model, rows_buffer)
        return unless rows_buffer.size >= BATCH_SIZE

        model.insert_all(rows_buffer)
        rows_buffer.clear
      end

      def insert_in_batches(model, rows)
        rows.each_slice(BATCH_SIZE) do |slice|
          model.insert_all(slice)
        end
      end

      def parse_csv(payload)
        CSV.parse(payload, headers: false)
      end

      def fetch_csv(path)
        uri = URI.parse("#{BASE_CSV_URL}/#{path}")
        response = Net::HTTP.start(
          uri.host,
          uri.port,
          use_ssl: true,
          open_timeout: 20,
          read_timeout: 60
        ) { |http| http.get(uri.request_uri, { "User-Agent" => "api-daerah-importer" }) }

        return response.body.force_encoding(Encoding::UTF_8) if response.is_a?(Net::HTTPSuccess)

        raise "Failed to fetch Laravolt CSV (#{path}): HTTP #{response.code}"
      end

      def to_decimal(value)
        return nil if value.blank?

        BigDecimal(value)
      end

      def normalize_text(value)
        return nil if value.nil?

        value.to_s.encode(
          Encoding::UTF_8,
          invalid: :replace,
          undef: :replace,
          replace: ""
        ).strip
      end
    end
  end
end
