module Api
  class BaseController < ApplicationController
    private

    def pagination_params
      page = params.fetch(:page, 1).to_i
      per_page = params.fetch(:per_page, 100).to_i

      {
        page: [page, 1].max,
        per_page: per_page.clamp(1, 1000)
      }
    end

    def pagination_metadata(scope)
      base_scope = scope.except(:order, :limit, :offset)
      page = pagination_params[:page]
      per_page = pagination_params[:per_page]
      total = base_scope.count

      {
        page: page,
        per_page: per_page,
        total_records: total,
        total_pages: (total.to_f / per_page).ceil
      }
    end
  end
end
