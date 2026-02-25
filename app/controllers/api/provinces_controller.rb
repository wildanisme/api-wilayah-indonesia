module Api
  class ProvincesController < BaseController
    def index
      provinces = Province.order(:code)
      paginated = provinces.limit(pagination_params[:per_page]).offset((pagination_params[:page] - 1) * pagination_params[:per_page])

      render json: {
        success: true,
        data: paginated.as_json(only: %i[code name latitude longitude]),
        meta: pagination_metadata(provinces)
      }
    end

    def show
      province = Province.find_by!(code: params[:code])

      render json: {
        success: true,
        data: province.as_json(only: %i[code name latitude longitude])
      }
    end
  end
end
