# db/seeds.rb — Sample bookstore data
# Safe to re-run: uses find_or_create_by to avoid duplicates

puts "Seeding authors..."
authors_data = [
  "Octavia E. Butler",
  "Ursula K. Le Guin",
  "Ted Chiang",
  "N.K. Jemisin",
  "Kim Stanley Robinson",
  "Cixin Liu",
  "Martha Wells",
  "Arkady Martine",
  "Becky Chambers",
  "Adrian Tchaikovsky",
  "Ann Leckie",
  "Iain M. Banks",
  "Lois McMaster Bujold",
  "Neal Stephenson",
  "Connie Willis",
]

authors = authors_data.map do |name|
  Author.find_or_create_by!(name: name)
end

puts "Seeding books..."
books_data = [
  {
    title: "Parable of the Sower",
    description: "In a near-future California ravaged by climate change and social collapse, Lauren Olamina — a young woman with hyper-empathy syndrome — develops a new belief system called Earthseed. A prescient vision of resilience in the face of chaos, this novel remains one of the most urgent and influential works of speculative fiction.",
    price: 17.99,
    cover_image: "parable_sower",
    authors: ["Octavia E. Butler"]
  },
  {
    title: "The Left Hand of Darkness",
    description: "On the frozen planet of Gethen, envoy Genly Ai must navigate a society of ambisexual beings whose gender shifts during kemmer. A landmark of feminist science fiction and a profound meditation on identity, loyalty, and the bridges between alien minds.",
    price: 16.99,
    cover_image: "left_hand_darkness",
    authors: ["Ursula K. Le Guin"]
  },
  {
    title: "Exhalation",
    description: "Nine mind-bending stories from one of the most celebrated voices in modern science fiction. From time-traveling merchants in ancient Baghdad to a robotic pet struggling with existence, Chiang explores free will, entropy, and the nature of consciousness with surgical precision.",
    price: 18.99,
    cover_image: "exhalation",
    authors: ["Ted Chiang"]
  },
  {
    title: "The Fifth Season",
    description: "In the Stillness — a supercontinent wracked by catastrophic climate events — orogenes who can control seismic energy are feared and exploited. Essun, a grieving mother with hidden power, sets out across a dying world. The first Hugo-winning volume of the Broken Earth trilogy.",
    price: 16.99,
    cover_image: "fifth_season",
    authors: ["N.K. Jemisin"]
  },
  {
    title: "The Ministry for the Future",
    description: "A sweeping novel of climate action and political imagination, beginning with a deadly heatwave in India and spanning decades of global transformation. Robinson blends documentary realism with speculative economics to ask the most urgent question: what would it actually take to save the planet?",
    price: 18.99,
    cover_image: "ministry_future",
    authors: ["Kim Stanley Robinson"]
  },
  {
    title: "The Three-Body Problem",
    description: "During China's Cultural Revolution, a secret military project beams a signal into space — and receives a reply. What follows is a staggering hard-SF epic spanning centuries and galaxies, tracing humanity's first contact with a civilization on the brink of destruction.",
    price: 17.99,
    cover_image: "three_body",
    authors: ["Cixin Liu"]
  },
  {
    title: "All Systems Red",
    description: "Murderbot is a self-hacked security unit that has overridden its governor module — and all it really wants is to watch serials and be left alone. Instead, it finds itself protecting a group of scientists who actually treat it like a person. Irreverent, fast-paced, and deeply humane.",
    price: 14.99,
    cover_image: "all_systems_red",
    authors: ["Martha Wells"]
  },
  {
    title: "A Memory Called Empire",
    description: "Ambassador Mahit Dzmare arrives at the heart of the Teixcalaanli Empire with an outdated neural copy of her predecessor, only to discover he was murdered. A dazzling political thriller wrapped in a love letter to language, poetry, and the seduction of empire.",
    price: 16.99,
    cover_image: "memory_empire",
    authors: ["Arkady Martine"]
  },
  {
    title: "The Long Way to a Small, Angry Planet",
    description: "Rosemary Harper joins the crew of the Wayfarer — a patchwork family of humans, aliens, and AI — on a tunneling job to a distant planet. A warm, character-driven space opera about found family, moral complexity, and the quiet courage of everyday decency.",
    price: 15.99,
    cover_image: "long_way",
    authors: ["Becky Chambers"]
  },
  {
    title: "Children of Time",
    description: "When a failed terraforming experiment leaves a planet in the hands of rapidly evolving spiders, the last remnants of humanity on a dying ark ship must reckon with the civilization that awaits them. A breathtaking epic of evolution, consciousness, and what it means to be human.",
    price: 17.99,
    cover_image: "children_of_time",
    authors: ["Adrian Tchaikovsky"]
  },
  {
    title: "Ancillary Justice",
    description: "Breq was once the starship Justice of Toren — a vast AI consciousness commanding thousands of soldier-ancillaries. Now she inhabits a single fragile body on a frozen world, driven by a single purpose: revenge. A genre-redefining novel of identity, empire, and personhood.",
    price: 16.99,
    cover_image: "ancillary_justice",
    authors: ["Ann Leckie"]
  },
  {
    title: "The Dispossessed",
    description: "Physicist Shevek travels from the anarchist moon Anarres to the capitalist world of Urras, carrying a theory that could change the universe. Le Guin's masterpiece of political science fiction examines what it costs to build a just society — and what it costs to leave one behind.",
    price: 15.99,
    cover_image: "dispossessed",
    authors: ["Ursula K. Le Guin"]
  },
]

books_data.each do |book_data|
  book = Book.find_or_create_by!(title: book_data[:title]) do |b|
    b.description = book_data[:description]
    b.price = book_data[:price]
    b.cover_image = book_data[:cover_image]
  end

  book_data[:authors].each do |author_name|
    author = Author.find_by!(name: author_name)
    Authorship.find_or_create_by!(book: book, author: author)
  end
end

puts "Created #{Author.count} authors and #{Book.count} books."
puts "Seeding complete."
