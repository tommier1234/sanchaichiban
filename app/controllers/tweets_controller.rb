class TweetsController < ApplicationController
  before_action :authenticate_user!, only: [:new, :create]
 
  def index
     if params[:tag]
      Tag.create(name: params[:tag])
    end
        @tweets = Tweet.all
        if params[:tag_ids]
      @tweets = []
      params[:tag_ids].each do |key, value|      
        @tweets += Tag.find_by(name: key).tweets if value == "1"
      end
      @tweets.uniq!
    end
    end
    
    def new
    @Tweet = Tweet.new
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
    @comments = @tweet.comments
    @comment = Comment.new
  end
 
  private
  def tweet_params
    params.require(:tweet).permit(:name, :time, :price, :tobacco, :image, tag_ids: [])
  end





end
