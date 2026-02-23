class GamesController < ApplicationController
require "json"
require "open-uri"
  def new
    @letters = Array.new(10) { ("A".."Z").to_a.sample }
  end

  def score
    @letters = params[:letters].split(//)
    @word = params[:word].upcase.split(//)
    @start = Time.now
    url = "https://dictionary.lewagon.com/#{params[:word]}"
    word_serialized = URI.parse(url).read
    word = JSON.parse(word_serialized)

    if @word.all? { |letter| @letters.count { |l| l == letter } >= @word.count { |l| l == letter } } == false
      @response = "Sorry but #{params[:word]} can't be built out of #{params[:letters]}"

    elsif @word.all? { |letter| @letters.count { |l| l == letter } >= @word.count { |l| l == letter } } && word["found"]
    @response = "Congrats ! #{params[:word].capitalize} is a valid word !"

    else
        @response = "Sorry but #{params[:word]} is not an english word"
    end
  end
end
