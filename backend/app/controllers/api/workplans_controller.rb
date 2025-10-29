module Api
  class WorkplansController < BaseController
    before_action :set_workplan, only: [:show, :update, :destroy]

    # GET /apiworkplans
    def index
      pagy, workplans = pagy(Workplan.order(created_at: :desc))
      render json: {
        data: workplans,
        pagination: pagy_metadata(pagy)
      }, status: :ok
    end

    # GET /api/workplans/:id
    def show
      render json: @workplan, status: :ok
    end

    # POST /api/workplans
    def create
      workplan = Workplan.new(workplan_params)
      if workplan.save
        render json: workplan, status: :created
      else
        render json: { errors: workplan.errors.full_messages }, status: :unprocessable_entity
      end
    end

    # PUT/PATCH /api/workplans/:id
    def update
      if @workplan.update(workplan_params)
        render json: @workplan, status: :ok
      else
        render json: { errors: @workplan.errors.full_messages }, status: :unprocessable_entity
      end
    end

    # DELETE /api/workplans/:id
    def destroy
      @workplan.destroy!
      head :no_content
    end

    private

    def set_workplan
      @workplan = Workplan.find(params[:id])
    end

    def workplan_params
      params.require(:workplan).permit(:name, :status, :category_id)
    end
  end
end
