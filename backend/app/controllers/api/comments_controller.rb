module Api
  class CommentsController < BaseController
    before_action :set_workplan
    before_action :set_task
    before_action :set_comment, only: [:show, :update, :destroy]

    # GET /api/workplans/:workplan_id/tasks/:task_id/comments
    def index
      comments = @task.comments.order(created_at: :asc)
      render json: comments, status: :ok
    end

    # GET /api/workplans/:workplan_id/tasks/:task_id/comments/:id
    def show
      render json: @comment, status: :ok
    end

    # POST /api/workplans/:workplan_id/tasks/:task_id/comments
    def create
      comment = @task.comments.build(comment_params)
      if comment.save
        render json: comment, status: :created
      else
        render json: { errors: comment.errors.full_messages }, status: :unprocessable_entity
      end
    end

    # PATCH/PUT /api/workplans/:workplan_id/tasks/:task_id/comments/:id
    def update
      if @comment.update(comment_params)
        render json: @comment, status: :ok
      else
        render json: { errors: @comment.errors.full_messages }, status: :unprocessable_entity
      end
    end

    # DELETE /api/workplans/:workplan_id/tasks/:task_id/comments/:id
    def destroy
      @comment.destroy!
      head :no_content
    end

    private

    def set_workplan
      @workplan = Workplan.find(params[:workplan_id])
    end

    def set_task
      @task = @workplan.tasks.find(params[:task_id])
    end

    def set_comment
      @comment = @task.comments.find(params[:id])
    end

    def comment_params
      params.require(:comment).permit(:message)
    end
  end
end
