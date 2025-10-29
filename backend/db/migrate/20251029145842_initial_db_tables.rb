class InitialDbTables < ActiveRecord::Migration[8.0]
  def change
    create_table "workplans" do |t|
      t.string :name, default: "", null: false
      t.integer :status, index: true, default: 0
      t.belongs_to :category

      t.timestamps
    end

    create_table :tasks do |t|
      t.string :name, default: "", null: false
      t.integer :status, index: true, default: 0
      t.belongs_to :workplan
      t.timestamps
    end

    create_table :categories do |t|
      t.string :name, default: "", null: false
      t.timestamps
    end

    create_table :comments do |t|
      t.text :message
      t.belongs_to :task
      t.timestamps
    end
  end
end
