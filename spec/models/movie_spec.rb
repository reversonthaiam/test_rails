require 'rails_helper'

RSpec.describe Movie, type: :model do
  it 'is valid with attributs' do
    movie = Movie.new(
      title: "Exemple movie",
      description: 'this is an exemple movie',
      director: 'jhon',
      duration: 120
    )

    expect(movie).to be_valid
  end

  context "when there are movie with durations" do
    it "return the correct average duration" do
      Movie.create(title: "Movie 1", duration: 120)
      Movie.create(title: "Movie 1", duration: 90)

      # calcular a media da duração
      average_duration = Movie.average_duration

      # verificar se a media da duração e calculada corretamente
      expect(average_duration).to eq(105)
    end
  end
end
