class TweetsController < ApplicationController
    before_action :authenticate_user!, only: [:new, :create]
    def index
        @tweets = Tweet.all
    end
      def new
    @tweet = Tweet.new
  end

  def create
    tweet = Tweet.new(tweet_params)
    tweet.user_id = current_user.id 
    if tweet.save!
      redirect_to :action => "index"
    else
      redirect_to :action => "new"
    end
  end
  def show
    @tweet = Tweet.find(params[:id])
  end
  def edit
    @tweet = Tweet.find(params[:id])
  end
 def update
  @tweet = Tweet.find(params[:id])

  if @tweet.update(tweet_params)
    respond_to do |format|
      format.json { render json: { completed: @tweet.completed } }
      format.html { redirect_to action: :index }
    end
  else
    respond_to do |format|
      format.json do
        render json: { error: "更新できませんでした" },
               status: :unprocessable_entity
      end
      format.html { render :edit, status: :unprocessable_entity }
    end
  end
end
  def destroy
    tweet = Tweet.find(params[:id])
    tweet.destroy
    redirect_to action: :index
  end
  private
  def tweet_params
  params.require(:tweet).permit(:body, :name, :start_time, :completed)
end
end
