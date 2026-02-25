module Api
  class DistrictsController < BaseController
    def index
      districts = District.order(:code)
      districts = districts.where(city_code: params[:city_code]) if params[:city_code].present?

      paginated = districts.limit(pagination_params[:per_page]).offset((pagination_params[:page] - 1) * pagination_params[:per_page])

      render json: {
        success: true,
        data: paginated.as_json(only: %i[code city_code name latitude longitude]),
        meta: pagination_metadata(districts)
      }
    end
  end
end
