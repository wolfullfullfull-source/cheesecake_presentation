class CommentsController < ApplicationController
    def create
        tweet = Tweet.find(params[:tweet_id])
        comment = tweet.comments.build(comment_params)
        if comment.save
            flash[:success] = "コメントしました"
            redirect_back(fallback_location: tweet_comments_path)
        else
            flash[:danger] = "コメントできませんでした"
            redirect_back(fallback_location: tweet_comments_path)
        end
    end

    private
    def comment_params
        params.require(:comment).permit(:content)
    end
end

