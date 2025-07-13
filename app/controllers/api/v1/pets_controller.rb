module Api::V1
  class PetsController < ApplicationController
    before_action :set_pet, only: [ :show, :destroy, :expire_vaccination ]

    def index
      @pets = Pet.all
      render json: @pets
    end

    def show
      render json: @pet
    end

    def create
      @pet = Pet.new(pet_params)
      if @pet.save
        render json: @pet, status: :created
      else
        render json: @pet.errors, status: :unprocessable_entity
      end
    end

    def destroy
      if @pet.destroy
        render json: { message: "Pet deleted successfully." }, status: :ok
      else
        render json: { error: "Failed to delete pet." }, status: :unprocessable_entity
      end
    end

    def expire_vaccination
      @pet.update(vaccination_expired: true)
      ExpiredVaccinationJob.perform_later(@pet.id)
      render json: { message: "Vaccination marked as expired for #{@pet.name}" }
    end

    private

    def set_pet
      @pet = Pet.find(params[:id])
    end

    def pet_params
      params.require(:pet).permit(:name, :breed, :age)
    end
  end
end
