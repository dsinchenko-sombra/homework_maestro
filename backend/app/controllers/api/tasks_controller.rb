module Api
  class Api::TasksController < BaseController
    before_action :set_workplan
    before_action :set_task, only: [:show, :update, :destroy]

    # GET /api/workplans/:workplan_id/tasks
    def index
      pagy, tasks = pagy(@workplan.tasks.order(created_at: :desc))
      render json: {
        data: tasks,
        pagination: pagy_metadata(pagy)
      }, status: :ok
    end

    # GET /api/workplans/:workplan_id/tasks/:id
    def show
      render json: @task, status: :ok
    end

    # POST /api/workplans/:workplan_id/tasks
    def create
      task = @workplan.tasks.build(task_params)
      if task.save
        render json: task, status: :created
      else
        render json: { errors: task.errors.full_messages }, status: :unprocessable_entity
      end
    end

    # PATCH/PUT /api/workplans/:workplan_id/tasks/:id
    def update
      if @task.update(task_params)
        render json: @task, status: :ok
      else
        render json: { errors: @task.errors.full_messages }, status: :unprocessable_entity
      end
    end

    # DELETE /api/workplans/:workplan_id/tasks/:id
    def destroy
      @task.destroy!
      head :no_content
    end

    private

    def set_workplan
      @workplan = Workplan.find(params[:workplan_id])
    end

    def set_task
      @task = @workplan.tasks.find(params[:id])
    end

    def task_params
      params.require(:task).permit(:name, :status)
    end
  end
end
