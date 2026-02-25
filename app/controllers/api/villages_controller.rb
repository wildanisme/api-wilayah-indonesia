module Api
  class VillagesController < BaseController
    def index
      villages = Village.order(:code)
      villages = villages.where(district_code: params[:district_code]) if params[:district_code].present?

      paginated = villages.limit(pagination_params[:per_page]).offset((pagination_params[:page] - 1) * pagination_params[:per_page])

      render json: {
        success: true,
        data: paginated.as_json(only: %i[code district_code name latitude longitude postal_code]),
        meta: pagination_metadata(villages)
      }
    end
  end
end
