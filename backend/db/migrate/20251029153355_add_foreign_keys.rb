class AddForeignKeys < ActiveRecord::Migration[8.0]
  def change
    add_foreign_key :tasks, :workplans
    add_foreign_key :comments, :tasks
  end
end
