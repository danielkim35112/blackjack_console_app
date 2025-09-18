class Hand
  attr_reader :cards

  def initialize
    @cards = []
  end

  def add_card(card)
    @cards << card
  end

  def value
    total = @cards.sum(&:value)
    aces = @cards.count { |c| c.rank == "A" }

    while total > 21 && aces > 0
      total -= 10
      aces -= 1
    end
    total
  end

  def busted?
    value > 21
  end

  def to_s
    "#{cards.map(&:to_s).join(", ")} (Value: #{value})"
  end
end
