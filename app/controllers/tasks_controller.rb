class TasksController < ApplicationController
    def index
        @tasks = Task.all
    end

    def search
        @tasks = Task.where("title LIKE ? or description LIKE ?", "%%#{params[:query]}%%", "%%#{params[:query]}%%");
        render "index"
    end

    def show
        @task = Task.find(params[:id])
    end

    def new
        @task = Task.new
    end

    def create
        Task.create(title: params[:task][:title], description: params[:task][:description])
        redirect_to tasks_path
    end
end