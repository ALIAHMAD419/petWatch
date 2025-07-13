class ExpiredVaccinationJob < ApplicationJob
  queue_as :default

  def perform(pet_id)
    pet = Pet.find_by(id: pet_id)
    Rails.logger.info "Simulated email: Vaccination expired for #{pet.name}" if pet
  end
end
