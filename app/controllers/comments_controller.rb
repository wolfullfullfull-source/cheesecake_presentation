class CommentsController < ApplicationController
    def create
        tweet = Tweet.find(params[:tweet_id])
        comment = tweet.comments.build(comment_params)
        if comment.save
            flash[:success] = "コメントしました"
            redirect_back(fallback_location: tweets_root_path)
        else
            flash[:success] = "コメントできませんでした"
            redirect_back(fallback_location: tweets_root_path)
        end
    end

    private
    def comment_params
        params.require(:comment).permit(:content)
    end
end

