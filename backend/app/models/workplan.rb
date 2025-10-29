# frozen_string_literal: true

class Workplan < ApplicationRecord
  self.table_name = "workplans"

  enum :status, [ :not_started, :in_progress, :complete ], suffix: true, default: :not_started
  validates :name, :status, presence: true
  belongs_to :category
  has_many :tasks, dependent: :destroy

end
