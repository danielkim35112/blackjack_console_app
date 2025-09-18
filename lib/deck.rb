require_relative "card"

class Deck
  def initialize
    @cards = Card::RANKS.product(Card::SUITS).map { |rank, suit| Card.new(rank, suit) }
    shuffle!
  end

  def shuffle!
    @cards.shuffle!
  end

  def deal
    @cards.pop
  end
end
