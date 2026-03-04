class KittensController < ApplicationController
  def index
    @kittens = Kitten.all

    respond_to do |format|
      format.html
      format.json { render json: @kittens }
    end
  end

  def show
    @kitten = Kitten.find(params[:id])
    respond_to do |format|
      format.html
      format.json { render json: @kitten }
    end
  end

  def new
    @kitten = Kitten.new
  end

  def create
    @kitten = Kitten.new(kitten_params)
    if @kitten.save
      redirect_to @kitten, notice: "Kitten was succesfully created"
    else
      render :new, status: :unprocessable_entity, alert: "Oh no, that was an invalid Kitten, try again"
    end
  end

  def edit
    @kitten = Kitten.find(params[:id])
  end

  def update
    @kitten = Kitten.find(params[:id])
    if @kitten.update(kitten_params)
      redirect_to @kitten, notice: "Kitty was updated!"
    else
      render :edit, status: :unprocessable_entity, alert: "Kitty did not want to be updated"
    end
  end

  def destroy
    @kitten = Kitten.find(params[:id])
    @kitten.destroy
    redirect_to kittens_path,  notice: "Goodbye kitty 😰"
  end

  private
  def kitten_params
    params.expect(kitten: [ :name, :age, :softness, :cuteness ])
  end
end
