module Api
  class CitiesController < BaseController
    def index
      cities = City.order(:code)
      cities = cities.where(province_code: params[:province_code]) if params[:province_code].present?

      paginated = cities.limit(pagination_params[:per_page]).offset((pagination_params[:page] - 1) * pagination_params[:per_page])

      render json: {
        success: true,
        data: paginated.as_json(only: %i[code province_code name latitude longitude]),
        meta: pagination_metadata(cities)
      }
    end
  end
end
