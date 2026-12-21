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
end