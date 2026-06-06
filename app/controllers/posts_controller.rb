class PostsController < ApplicationController
# your code goes here

# GET /posts
def index
  @posts = Post.all
end

# GET /posts/new
def new
  @post = Post.new
end

# GET /posts/:id
def show
  @post = Post.find(params[:id])
end

# POST /posts
def create
  @post = Post.new(post_params)
  if @post.save
    redirect_to @post, notice: "Post was successfully created."
  else
    render :new, status: :unprocessable_entity
  end
end

# GET /post/:id/edit
def edit
  @post = Post.find(params[:id])
end

# PATCH /post/:id
def update
  @post = Post.find(params[:id])
  if @post.update(post_params)
    redirect_to @post, notice: "Post was successfully updated."
  else
    render :edit, status: :unprocessable_entity
  end
end

# DELETE /post/:id
def destroy
  @post = Post.find(params[:id])
  @post.destroy
  redirect_to @post, notice: "Post was successfully destroyed."
end
end
private

def post_params
  params.require(:post).permit(:title, :content)
end
