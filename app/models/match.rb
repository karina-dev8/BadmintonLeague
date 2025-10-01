class Match < ApplicationRecord
  belongs_to :winner, class_name: "Player"
  belongs_to :loser,  class_name: "Player"

  validate :winner_and_loser_must_differ

  after_create  :increment_player_counters
  after_destroy :decrement_player_counters

  private

  def winner_and_loser_must_differ
    errors.add(:base, "Winner and loser can't be the same") if winner_id == loser_id
  end

  def increment_player_counters
    if Player.column_names.include?("wins")
      Player.increment_counter(:wins, winner_id)
    end
    if Player.column_names.include?("losses")
      Player.increment_counter(:losses, loser_id)
    end
  end

  def decrement_player_counters
    if Player.column_names.include?("wins")
      Player.decrement_counter(:wins, winner_id)
    end
    if Player.column_names.include?("losses")
      Player.decrement_counter(:losses, loser_id)
    end
  end
end
