class AddForeignKeysToMatches < ActiveRecord::Migration[7.1]
  def change
    add_foreign_key :matches, :players, column: :winner_id
    add_foreign_key :matches, :players, column: :loser_id
  end
end
