class TodosController < ApplicationController
  before_action :authorize_request
#skip_before_action :authorize_request, only: [:index]

  def index
   todos = @current_user ? @current_user.todos : Todo.all

   # todos = Todo.where(user_id: @current_user.id)
    render json: todos
  end

  def create
    todo = @current_user.todos.create(todo_params)
    render json: todo
  end

  def update
    todo = @current_user.todos.find(params[:id])
    todo.update(todo_params)
    render json: todo
  end

  def destroy
    todo = @current_user.todos.find(params[:id])
    todo.destroy
    head :no_content
  end

  private

  def todo_params
    params.require(:todo).permit(:title, :completed)
  end
end
