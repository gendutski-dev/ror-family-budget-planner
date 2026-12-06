class CreateAiAdvices < ActiveRecord::Migration[8.0]
  def change
    create_table :ai_advices do |t|
      t.integer :month, limit: 1, null: false
      t.integer :year, limit: 2, null: false
      t.text :prompt
      t.text :custom_prompt
      t.text :advice, null: false

      t.timestamps
    end
    add_index :ai_advices, [ :year, :month ]
  end
end
