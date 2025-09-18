require_relative "deck"
require_relative "hand"

class Game
  def initialize
    @deck = Deck.new
  end

  def start
    puts "Welcome to Blackjack!"

    loop do
      setup_round

      # Check for Blackjack immediately after dealing
      next if check_blackjack

      play_player_turn
      play_dealer_turn unless @player.busted?
      show_result

      break unless play_again?
    end

    puts "Thanks for playing Blackjack!"
  end

  private

  def setup_round
    @deck = Deck.new
    @player = Hand.new
    @dealer = Hand.new
    2.times { @player.add_card(@deck.deal) }
    2.times { @dealer.add_card(@deck.deal) }
  end

  def check_blackjack
    if @player.value == 21 && @dealer.value == 21
      puts "\nBoth player and dealer have Blackjack! It's a tie!"
      play_again?
    elsif @player.value == 21
      puts "\nBlackjack! You win immediately!"
      play_again?
    elsif @dealer.value == 21
      puts "\nDealer has Blackjack! Dealer wins immediately!"
      play_again?
    else
      false
    end
  end

  def play_player_turn
    loop do
      puts "\nYour hand: #{@player}"
      puts "Dealer shows: #{@dealer.cards.first}, ?"
      break if @player.busted?

      print "Do you want to (h)it or (s)tand? "
      choice = gets.chomp.downcase
      if choice == "h"
        card = @deck.deal
        @player.add_card(card)
        puts "You draw: #{card}"
      elsif choice == "s"
        break
      end
    end
  end

  def play_dealer_turn
    puts "\nDealer reveals: #{@dealer}"
    while @dealer.value < 17
      card = @deck.deal
      @dealer.add_card(card)
      puts "Dealer draws: #{card} => #{@dealer}"
    end
  end

  def show_result
    puts "\nFinal hands:"
    puts "Player: #{@player}"
    puts "Dealer: #{@dealer}"

    if @player.busted?
      puts "You busted! Dealer wins."
    elsif @dealer.busted?
      puts "Dealer busted! You win."
    elsif @player.value > @dealer.value
      puts "You win!"
    elsif @player.value < @dealer.value
      puts "Dealer wins."
    else
      puts "It's a tie!"
    end
  end

  def play_again?
    print "\nWould you like to play again? (y/n): "
    choice = gets.chomp.downcase
    choice == "y"
  end
end
