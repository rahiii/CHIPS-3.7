class WordGuesserGame
  attr_reader :word, :correct_guesses, :wrong_guesses

  # Map spec's expected `guesses` to our correct guesses
  def guesses
    @correct_guesses
  end

  def self.get_random_word
    require 'uri'
    require 'net/http'
    uri = URI('http://randomword.saasbook.info/RandomWord')
    Net::HTTP.new('randomword.saasbook.info').start do |http|
      return http.post(uri, "").body
    end
  end

  def initialize(word)
    @word = word
    @correct_guesses = ''
    @wrong_guesses   = ''
  end

  def guess(letter)
    raise ArgumentError if letter.nil? || letter == '' || letter !~ /\A[a-z]\z/i
    letter = letter.downcase
    return false if @correct_guesses.include?(letter) || @wrong_guesses.include?(letter)

    if @word.downcase.include?(letter)
      @correct_guesses << letter
    else
      @wrong_guesses << letter
    end
    true
  end

  def word_with_guesses
    @word.chars.map { |ch| @correct_guesses.include?(ch.downcase) ? ch : '-' }.join
  end

  def check_win_or_lose
    return :win  if word_with_guesses == @word
    return :lose if @wrong_guesses.length >= 7
    :play
  end
end
