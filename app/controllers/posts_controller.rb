# app/controllers/posts_controller.rb
class PostsController < ApplicationController
 # Devise helper: ensures only signed-in users can create posts
 before_action :authenticate_user!, only: [ :new, :create ]


 def index
   @posts = Post.all
 end


 def new
   @post = Post.new
 end


 def create
   # associate post with current user
   @post = current_user.posts.build(post_params)
   if @post.save
     redirect_to posts_path, notice: "Post created successfully!"
   else
     render :new
   end
 end


 private


 def post_params
   params.require(:post).permit(:title, :body, :url)
 end
end
