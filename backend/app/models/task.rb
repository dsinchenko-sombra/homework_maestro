# frozen_string_literal: true

class Task < ApplicationRecord
  enum :status, [ :not_started, :in_progress, :complete ], suffix: true, default: :not_started
  validates :name, :status, :due_date, presence: true

  belongs_to :workplan
  has_many :comments, dependent: :destroy
end
