class MatchesController < ApplicationController
  before_action :set_players, only: [:new, :create]
  before_action :set_match, only: [:show, :destroy]

  def index
    @matches = Match.includes(:winner, :loser).order(created_at: :desc)
  end

  def new
    @match = Match.new
  end

  def create
    @match = Match.new(match_params)
    if @match.save
      redirect_to matches_path, notice: "Match recorded successfully."
    else
      render :new
    end
  end

  def destroy
    @match.destroy
    redirect_to matches_path, notice: "Match deleted successfully."
  end

  private

  def set_players
    @players = Player.order(:name)
  end

  def set_match
    @match = Match.find(params[:id])
  end

  def match_params
    params.require(:match).permit(:winner_id, :loser_id)
  end
end
