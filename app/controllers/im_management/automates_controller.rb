class ImManagement::AutomatesController < ApplicationController
  before_action :authenticate_user
  before_action :set_rem, only: [:new, :create]

  def new
    @lab_category_details = LabCategoryDetail.where(deleted: 0).order(:num_pos)
  end

  def create
    selected_lab_category_detail_ids = params[:lab_category_detail_ids] || []
    rem_jobs = RemJob.joins(:rem_correlative)
                     .where(rem_correlatives: { rem_id: @rem.id })
                     .where(lab_category_detail_id: selected_lab_category_detail_ids, deleted: 0)

    rem_jobs.update_all(state: 1)

    redirect_to im_management_rem_path(@rem), notice: "Los RemJobs seleccionados han sido automatizados."
  end

  private

  def set_rem
    @rem = Rem.find(params[:rem_id])
  end
end

