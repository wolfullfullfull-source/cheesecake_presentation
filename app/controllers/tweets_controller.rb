class TweetsController < ApplicationController

  def index
    if params[:tag_ids].present?
      @tweets = []
      params[:tag_ids].each do |key, value|
        if value == "1"
          tag_tweets = Tag.find_by(name: key).tweets
          @tweets = @tweets.empty? ? tag_tweets : @tweets & tag_tweets
        end
      end
  
    elsif params[:tag_id].present?
      @tweets = Tag.find(params[:tag_id]).tweets
    else
      @tweets = Tweet.all
    end
  end

  def new
    @tweet = Tweet.new
  end

  def create
    @tweet = Tweet.new(tweet_params)

    if @tweet.save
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

  def texture
    @tweets = Tweet.find(params[:id])

    @comments = @tweet.comments
    @comment = Comment.new
  end

  def edit
    @tweet = Tweet.find(params[:id])
  end

  def update
    tweet = Tweet.find(params[:id])
    if tweet.update(tweet_params)
      redirect_to :action => "show", :id => tweet.id
    else
      redirect_to :action => "new"
    end
  end

  def destroy
    tweet = Tweet.find(params[:id])
    tweet.destroy
    redirect_to action: :index
  end

  def rea
    @tweets = Tweet.all
    @pickup_tweet = Tweet.joins(:tags).where(tags: { name: "レアチーズケーキ" }).last
  end

  def baked
    @tweets = Tweet.all
    @pickup_tweet = Tweet.joins(:tags).where(tags: { name: "ベイクドチーズケーキ" }).last
  end

  def bask
    @tweets = Tweet.all
    @pickup_tweet = Tweet.joins(:tags).where(tags: { name: "バスクチーズケーキ" }).last
  end

  def souffle
    @tweets = Tweet.all
    @pickup_tweet = Tweet.joins(:tags).where(tags: { name: "スフレチーズケーキ" }).last
  end

  def new_york
    @tweets = Tweet.all
    @pickup_tweet = Tweet.joins(:tags).where(tags: { name: "ニューヨークチーズケーキ" }).last
  end

  def image
    @tweets = Tweet.all
  end

  def cakes
    if params[:tag_id].present?
      @tweets = Tweet.joins(:tags).where(tags: { id: params[:tag_id]})
    else
      @tweets = Tweet.all
    end
  end

  private
  def tweet_params
    params.require(:tweet).permit(:name, :shop, :address, :about, :image, :picture, :lat, :lng, tag_ids: [])
  end

end
