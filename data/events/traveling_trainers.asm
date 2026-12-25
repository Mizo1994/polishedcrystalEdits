MACRO traveler
; class, 4 party ids (1-3 badges, 4-7 badges, 8 badges, after the Elite Four),
; overworld sprite, encounter music, text label prefix
	db \1, \6, \7
	db \2, \3, \4, \5
	dw Traveler\8WinText
	dw Traveler\8SeenText
	dw Traveler\8AfterText
	dw Traveler\8Greeting1Text
	dw Traveler\8Greeting2Text
	dw Traveler\8Greeting3Text
	dw Traveler\8Greeting4Text
ENDM

rsreset
DEF TRAVELER_CLASS      rb
DEF TRAVELER_SPRITE     rb
DEF TRAVELER_MUSIC      rb
DEF TRAVELER_PARTIES    rb 4
DEF TRAVELER_WIN_TEXT   rw
DEF TRAVELER_SEEN_TEXT  rw
DEF TRAVELER_AFTER_TEXT rw
DEF TRAVELER_GREETINGS  rw 4
DEF TRAVELER_ENTRY_SIZE EQU _RS

Travelers:
	traveler NALJO_JOSIAH, JOSIAH1, JOSIAH2, JOSIAH4, JOSIAH5, SPRITE_JOSIAH, MUSIC_HIKER_ENCOUNTER, Josiah
	traveler NALJO_BROOKLYN, BROOKLYN1, BROOKLYN2, BROOKLYN4, BROOKLYN5, SPRITE_BROOKLYN, MUSIC_BEAUTY_ENCOUNTER, Brooklyn
	traveler NALJO_RINJI, RINJI1, RINJI2, RINJI4, RINJI5, SPRITE_RINJI, MUSIC_HIKER_ENCOUNTER, Rinji
	traveler NALJO_EDISON, EDISON1, EDISON2, EDISON4, EDISON5, SPRITE_EDISON, MUSIC_HIKER_ENCOUNTER, Edison
	traveler NALJO_ANDRE, ANDRE1, ANDRE2, ANDRE4, ANDRE5, SPRITE_ANDRE, MUSIC_HIKER_ENCOUNTER, Andre
	traveler NALJO_AYAKA, AYAKA1, AYAKA2, AYAKA4, AYAKA5, SPRITE_AYAKA, MUSIC_BEAUTY_ENCOUNTER, Ayaka
	traveler NALJO_CADENCE, CADENCE1, CADENCE2, CADENCE4, CADENCE5, SPRITE_CADENCE, MUSIC_BEAUTY_ENCOUNTER, Cadence
	traveler NALJO_BRUCE, BRUCE1, BRUCE2, BRUCE4, BRUCE5, SPRITE_BRUCE, MUSIC_HIKER_ENCOUNTER, Bruce
	traveler NALJO_ADAM, ADAM1, ADAM2, ADAM4, ADAM5, SPRITE_ADAM, MUSIC_HIKER_ENCOUNTER, Adam
	traveler CANDELA, CANDELA2, CANDELA3, CANDELA5, CANDELA6, SPRITE_CANDELA, MUSIC_BEAUTY_ENCOUNTER, Candela
	traveler BLANCHE, BLANCHE2, BLANCHE3, BLANCHE5, BLANCHE6, SPRITE_BLANCHE, MUSIC_BEAUTY_ENCOUNTER, Blanche
	traveler SPARK_T, SPARK2, SPARK3, SPARK5, SPARK6, SPRITE_SPARK, MUSIC_HIKER_ENCOUNTER, Spark
	traveler NALJO_SOREN, SOREN1, SOREN2, SOREN4, SOREN5, SPRITE_SOREN, MUSIC_HIKER_ENCOUNTER, Soren
	traveler NALJO_SKYE, SKYE1, SKYE2, SKYE4, SKYE5, SPRITE_SKYE, MUSIC_BEAUTY_ENCOUNTER, Skye
	traveler NALJO_LINUS, LINUS1, LINUS2, LINUS4, LINUS5, SPRITE_LINUS, MUSIC_HIKER_ENCOUNTER, Linus
	traveler NALJO_MAGNUS, MAGNUS1, MAGNUS2, MAGNUS4, MAGNUS5, SPRITE_MAGNUS, MUSIC_HIKER_ENCOUNTER, Magnus
DEF NUM_TRAVELERS EQU (@ - Travelers) / TRAVELER_ENTRY_SIZE

TravelerRefusedText:
	text "Not today? Fine."

	para "The road is long."
	line "We'll meet again!"
	done

TravelerJosiahGreeting1Text:
	text "Yo! I'm Josiah,"
	line "a Gym Leader from"
	cont "Naljo."

	para "I'm starting over"
	line "and chasing Badges"
	cont "here in Johto!"

	para "Wanna warm up?"
	done

TravelerJosiahGreeting2Text:
	text "Yo, it's you! Nice"
	line "Badges you've got!"

	para "My team is heating"
	line "up too. Check out"
	cont "our sunny side!"

	para "Ready to sweat?"
	done

TravelerJosiahGreeting3Text:
	text "All eight Badges!"
	line "Next stop, the"
	cont "#mon League!"

	para "Let's see who gets"
	line "there first."

	para "Ready to burn?"
	done

TravelerJosiahGreeting4Text:
	text "Yo, Champ! The"
	line "Elite Four put my"
	cont "fire out once."

	para "I'm training to go"
	line "back. Help me"
	cont "turn up the heat?"
	done

TravelerJosiahSeenText:
	text "Let's light this"
	line "place up!"
	done

TravelerJosiahWinText:
	text "My flame's out"
	line "for today!"
	done

TravelerJosiahAfterText:
	text "You burn hotter"
	line "than I do!"

	para "My Gym could use"
	line "a fire like yours."
	done

TravelerBrooklynGreeting1Text:
	text "Hiya! I'm Brooklyn"
	line "from Naljo!"

	para "My tour of Johto"
	line "is just starting!"

	para "Wanna be in the"
	line "opening act?"
	done

TravelerBrooklynGreeting2Text:
	text "Hiya again! My"
	line "team learned some"
	cont "new moves!"

	para "We're getting more"
	line "Badges AND more"
	cont "fans!"

	para "Ready for act two?"
	done

TravelerBrooklynGreeting3Text:
	text "Can you believe"
	line "it? Eight Badges!"

	para "The League is the"
	line "biggest stage of"
	cont "all!"

	para "Wanna rehearse"
	line "with me?"
	done

TravelerBrooklynGreeting4Text:
	text "It's the Champion!"
	line "The Elite Four"
	cont "booed me off…"

	para "But a star always"
	line "makes a comeback!"

	para "Ready for it?"
	done

TravelerBrooklynSeenText:
	text "Don't you dare"
	line "call us weak!"
	done

TravelerBrooklynWinText:
	text "Aww! You ruined"
	line "our big finish!"
	done

TravelerBrooklynAfterText:
	text "Cute AND strong,"
	line "that's my motto!"

	para "You're not so bad"
	line "yourself."
	done

TravelerRinjiGreeting1Text:
	text "I am Rinji, of"
	line "Heath Village."

	para "I walk Johto to"
	line "learn, as a seed"
	cont "learns the soil."

	para "Will you teach me?"
	done

TravelerRinjiGreeting2Text:
	text "We meet again."
	line "Our roots have"
	cont "grown deeper."

	para "Each Gym was rain"
	line "to my #mon."

	para "Shall we compare"
	line "our growth?"
	done

TravelerRinjiGreeting3Text:
	text "Eight Badges. The"
	line "League rises ahead"
	cont "like a mountain."

	para "Before I climb,"
	line "will you test my"
	cont "roots?"
	done

TravelerRinjiGreeting4Text:
	text "Champion. The"
	line "Elite Four bent me"
	cont "like a reed."

	para "I did not break."
	line "I will return."

	para "Will you walk this"
	line "path with me?"
	done

TravelerRinjiSeenText:
	text "Grow, my friends."
	done

TravelerRinjiWinText:
	text "The forest bows"
	line "to you."
	done

TravelerRinjiAfterText:
	text "Strong trees bend"
	line "in the wind."

	para "Today, I learned"
	line "to bend."
	done

TravelerEdisonGreeting1Text:
	text "…You startled me."
	line "I'm Edison."

	para "I travel at night,"
	line "mostly. Gyms are"
	cont "so bright."

	para "A quick battle?"
	done

TravelerEdisonGreeting2Text:
	text "You again. You"
	line "move fast."

	para "I prefer slow. My"
	line "team makes time"
	cont "turn around."

	para "Shall I show you?"
	done

TravelerEdisonGreeting3Text:
	text "Eight Badges. The"
	line "League has a dark"
	cont "specialist too."

	para "I want to meet"
	line "them as an equal."

	para "Will you help me"
	line "prepare?"
	done

TravelerEdisonGreeting4Text:
	text "…Champion. I lost"
	line "at the League. It"
	cont "was quite dark."

	para "I rather liked it."
	line "I'll try again."

	para "One battle first?"
	done

TravelerEdisonSeenText:
	text "Lights out."
	done

TravelerEdisonWinText:
	text "Hmph. The light"
	line "wins this time."
	done

TravelerEdisonAfterText:
	text "The dark is not"
	line "evil, you know."

	para "It only hides what"
	line "you fail to see."
	done

TravelerAndreGreeting1Text:
	text "Hey there! Andre's"
	line "the name!"

	para "I'm taking on all"
	line "the Gyms of Johto"
	cont "on foot!"

	para "How about a round?"
	done

TravelerAndreGreeting2Text:
	text "Ha! We meet again!"

	para "My team took some"
	line "hard hits, and it"
	cont "made them tougher!"

	para "Want to feel it?"
	done

TravelerAndreGreeting3Text:
	text "Eight Badges! And"
	line "about eighty"
	cont "bruises!"

	para "The Elite Four had"
	line "better be ready!"

	para "Warm up with me?"
	done

TravelerAndreGreeting4Text:
	text "Champ! The Elite"
	line "Four knocked me"
	cont "flat! Loved it!"

	para "I'm going back for"
	line "round two."

	para "Spar with me?"
	done

TravelerAndreSeenText:
	text "Come at me with"
	line "all you've got!"
	done

TravelerAndreWinText:
	text "Hah! What a hit!"
	done

TravelerAndreAfterText:
	text "A good fight"
	line "clears the mind."

	para "Now, where's my"
	line "second lunch?"
	done

TravelerAyakaGreeting1Text:
	text "Do you feel a"
	line "chill? I'm Ayaka."

	para "I'm following the"
	line "mist from Gym to"
	cont "Gym."

	para "Will you step"
	line "inside?"
	done

TravelerAyakaGreeting2Text:
	text "The mist led me to"
	line "you once more."

	para "It has grown"
	line "thicker since we"
	cont "last met."

	para "Will you enter it?"
	done

TravelerAyakaGreeting3Text:
	text "Eight Badges, and"
	line "the mist points to"
	cont "the League."

	para "Let me see if you"
	line "can find your way"
	cont "through it."

	para "Shall we?"
	done

TravelerAyakaGreeting4Text:
	text "Champion. At the"
	line "League, my mist"
	cont "was blown away."

	para "It always gathers"
	line "again."

	para "Will you face it?"
	done

TravelerAyakaSeenText:
	text "Try not to"
	line "breathe in."
	done

TravelerAyakaWinText:
	text "Gone, like smoke"
	line "in the breeze…"
	done

TravelerAyakaAfterText:
	text "You kept a clear"
	line "head in the haze."

	para "Not many people"
	line "can do that."
	done

TravelerCadenceGreeting1Text:
	text "Hey, hey! I'm"
	line "Cadence!"

	para "I'm writing a song"
	line "about all the Gyms"
	cont "in Johto!"

	para "Wanna jam?"
	done

TravelerCadenceGreeting2Text:
	text "Hey, it's you! The"
	line "song's half done!"

	para "My band got a lot"
	line "louder, too!"

	para "Ready for verse"
	line "two?"
	done

TravelerCadenceGreeting3Text:
	text "Eight Badges! I"
	line "only need the big"
	cont "finale now!"

	para "The League's gonna"
	line "love it!"

	para "Sound check?"
	done

TravelerCadenceGreeting4Text:
	text "Champ! The Elite"
	line "Four cut my solo"
	cont "short!"

	para "I'm working on a"
	line "louder encore."

	para "Wanna hear it?"
	done

TravelerCadenceSeenText:
	text "One, two, crack"
	line "that whip!"
	done

TravelerCadenceWinText:
	text "You cut me off"
	line "mid-solo!"
	done

TravelerCadenceAfterText:
	text "What a finale!"

	para "My ears will be"
	line "ringing for days."
	done

TravelerBruceGreeting1Text:
	text "Hello! Bruce, from"
	line "Spurge City."

	para "I'm field-testing"
	line "my team against"
	cont "Johto's Gyms."

	para "Care to be my"
	line "first data point?"
	done

TravelerBruceGreeting2Text:
	text "Ah, good timing!"
	line "The results so far"
	cont "are excellent."

	para "We now run stable"
	line "in a sandstorm."

	para "Another trial?"
	done

TravelerBruceGreeting3Text:
	text "Eight Badges! The"
	line "prototype phase is"
	cont "over."

	para "The League will be"
	line "our launch day."

	para "One last check?"
	done

TravelerBruceGreeting4Text:
	text "Champion! Our"
	line "launch failed at"
	cont "the Elite Four."

	para "Back to testing!"
	line "That's progress."

	para "Will you assist?"
	done

TravelerBruceSeenText:
	text "Let the test"
	line "begin!"
	done

TravelerBruceWinText:
	text "My calculations"
	line "were off!"
	done

TravelerBruceAfterText:
	text "Even steel has a"
	line "breaking point."

	para "You found it."
	line "Most impressive!"
	done

TravelerAdamGreeting1Text:
	text "You! You're after"
	line "Badges too?"

	para "I'm Adam. I'll be"
	line "Champion before"
	cont "you, got it?"

	para "Come on, battle"
	line "me!"
	done

TravelerAdamGreeting2Text:
	text "Tch. You're still"
	line "keeping up with"
	cont "me?"

	para "I've been winning"
	line "nonstop since we"
	cont "met."

	para "Wanna lose now?"
	done

TravelerAdamGreeting3Text:
	text "Eight Badges. Me"
	line "too. Looks like"
	cont "it's a race."

	para "I'm not letting"
	line "you get to the"
	cont "League first!"

	para "Battle me!"
	done

TravelerAdamGreeting4Text:
	text "So you beat me to"
	line "it, Champion…"

	para "The Elite Four got"
	line "lucky against me."

	para "I'll start with"
	line "you. Ready?"
	done

TravelerAdamSeenText:
	text "I won't lose to"
	line "anyone else!"
	done

TravelerAdamWinText:
	text "No way! I was so"
	line "close!"
	done

TravelerAdamAfterText:
	text "Tch. I've still"
	line "got work to do."

	para "Next time, you're"
	line "going down!"
	done

TravelerCandelaGreeting1Text:
	text "I'm Candela! I'm"
	line "traveling to find"
	cont "real strength!"

	para "The Gyms are only"
	line "the first step."

	para "Show me what"
	line "you've got?"
	done

TravelerCandelaGreeting2Text:
	text "I knew I'd see you"
	line "again! Your eyes"
	cont "are on fire!"

	para "My team hits even"
	line "harder now."

	para "Ready for it?"
	done

TravelerCandelaGreeting3Text:
	text "Eight Badges! Can"
	line "you feel it?"

	para "The League calls"
	line "for the strongest!"

	para "Let's light the"
	line "way together?"
	done

TravelerCandelaGreeting4Text:
	text "Champion! I gave"
	line "the Elite Four all"
	cont "I had, and fell."

	para "So I need to burn"
	line "even hotter!"

	para "Train with me?"
	done

TravelerCandelaSeenText:
	text "No holding back!"
	done

TravelerCandelaWinText:
	text "Your fire burns"
	line "brighter!"
	done

TravelerCandelaAfterText:
	text "That's the spirit"
	line "I like to see!"

	para "Keep training, and"
	line "burn bright!"
	done

TravelerBlancheGreeting1Text:
	text "Greetings. I am"
	line "Blanche."

	para "I am comparing the"
	line "Gyms of Johto in"
	cont "person."

	para "May I study your"
	line "battle style?"
	done

TravelerBlancheGreeting2Text:
	text "We meet again. As"
	line "I calculated."

	para "My team evolved as"
	line "predicted. Has"
	cont "yours?"

	para "May I check?"
	done

TravelerBlancheGreeting3Text:
	text "Eight Badges. My"
	line "odds at the League"
	cont "are now 73%."

	para "A battle with you"
	line "would raise them."

	para "Do you accept?"
	done

TravelerBlancheGreeting4Text:
	text "Champion. The"
	line "Elite Four were"
	cont "not in my data."

	para "I have corrected"
	line "that mistake."

	para "May I test my new"
	line "strategy?"
	done

TravelerBlancheSeenText:
	text "Stay calm, and"
	line "watch closely."
	done

TravelerBlancheWinText:
	text "My analysis was"
	line "incomplete."
	done

TravelerBlancheAfterText:
	text "You act with a"
	line "clear mind."

	para "Wisdom like that"
	line "is rare."
	done

TravelerSparkGreeting1Text:
	text "Hey! I'm Spark! I"
	line "had a hunch we'd"
	cont "meet!"

	para "I go wherever my"
	line "gut says. Today it"
	cont "says battle!"

	para "You in?"
	done

TravelerSparkGreeting2Text:
	text "Ha! I knew you'd"
	line "come this way!"

	para "My team's so quick"
	line "now, you'll barely"
	cont "see us."

	para "Wanna try?"
	done

TravelerSparkGreeting3Text:
	text "Eight Badges! My"
	line "gut says we'll"
	cont "meet at the top!"

	para "The Elite Four"
	line "won't know what"
	cont "hit them!"

	para "One more battle?"
	done

TravelerSparkGreeting4Text:
	text "Champ! The Elite"
	line "Four were tough,"
	cont "but so fun!"

	para "My gut says I'll"
	line "make it next time."

	para "Wanna warm me up?"
	done

TravelerSparkSeenText:
	text "Let's go with the"
	line "flow!"
	done

TravelerSparkWinText:
	text "Ha! My instincts"
	line "failed me!"
	done

TravelerSparkAfterText:
	text "That was a blast!"

	para "My team had fun,"
	line "and so did I!"
	done

TravelerSorenGreeting1Text:
	text "...Oh. A Trainer."
	line "I'm Soren. Home is"
	cont "a long way off."

	para "I wait, then hit"
	line "where it hurts."

	para "Care to see?"
	done

TravelerSorenGreeting2Text:
	text "You again. You got"
	line "harder to read."

	para "Good. Easy targets"
	line "put me to sleep."

	para "Shall we?"
	done

TravelerSorenGreeting3Text:
	text "Eight Badges..."
	line "Same as me."

	para "The League won't"
	line "give second shots."

	para "One battle first?"
	done

TravelerSorenGreeting4Text:
	text "So you're Champion."
	line "I missed my shot"
	cont "by a hair."

	para "I won't miss again."
	line "Ready?"
	done

TravelerSorenSeenText:
	text "One good hit is"
	line "all I need."
	done

TravelerSorenWinText:
	text "...You covered"
	line "every weak spot."
	done

TravelerSorenAfterText:
	text "I'll sit here and"
	line "think it over."

	para "Then I'll walk on."
	done

TravelerSkyeGreeting1Text:
	text "Hi hi! I'm Skye!"

	para "I cheer, I dance,"
	line "and now I battle!"

	para "Wanna be my first"
	line "big show here?"
	done

TravelerSkyeGreeting2Text:
	text "Hey, it's you!"

	para "We've got a brand"
	line "new routine!"

	para "Ready for the"
	line "beat?"
	done

TravelerSkyeGreeting3Text:
	text "Eight Badges!"
	line "Give me an E! An"
	cont "I! A G... oh well!"

	para "The League's next!"
	line "One last practice?"
	done

TravelerSkyeGreeting4Text:
	text "Cham-pi-on!"
	line "Go, go, go!"

	para "The Elite Four"
	line "stopped my show."

	para "Want an encore?"
	done

TravelerSkyeSeenText:
	text "Five, six, seven,"
	line "eight!"
	done

TravelerSkyeWinText:
	text "Aww! We tripped on"
	line "the last step!"
	done

TravelerSkyeAfterText:
	text "That was so fun!"
	line "I'll cheer for you"
	cont "from the road!"
	done

TravelerLinusGreeting1Text:
	text "Ah, hello! I'm"
	line "Linus. I study"
	cont "battle weather."

	para "Today's forecast"
	line "is hail."

	para "May I test it?"
	done

TravelerLinusGreeting2Text:
	text "We meet again!"
	line "My data on you is"
	cont "out of date."

	para "The cold front has"
	line "grown stronger."

	para "Another sample?"
	done

TravelerLinusGreeting3Text:
	text "Eight Badges? So"
	line "we share a result!"

	para "The League is my"
	line "final experiment."

	para "Help me prepare?"
	done

TravelerLinusGreeting4Text:
	text "The Champion! My"
	line "League run ended"
	cont "in a cold snap."

	para "I've fixed the"
	line "formula. Shall we"
	cont "try it?"
	done

TravelerLinusSeenText:
	text "Zip up your coat!"
	done

TravelerLinusWinText:
	text "Fascinating! The"
	line "ice has melted!"
	done

TravelerLinusAfterText:
	text "I must write this"
	line "down at once."

	para "Mind the frost!"
	done

TravelerMagnusGreeting1Text:
	text "Greetings, friend!"
	line "I'm Magnus."

	para "In my homeland we"
	line "say: the first to"
	cont "move is at peace."

	para "Care for a lesson?"
	done

TravelerMagnusGreeting2Text:
	text "Ah, my friend! You"
	line "move faster now."

	para "My team does too."

	para "A second lesson?"
	done

TravelerMagnusGreeting3Text:
	text "Eight Badges! You"
	line "too stand before"
	cont "the League."

	para "Breathe in. Now"
	line "breathe out."

	para "One more round?"
	done

TravelerMagnusGreeting4Text:
	text "The Champion! The"
	line "Elite Four taught"
	cont "me patience."

	para "But I still like"
	line "to go first."
	cont "Ready?"
	done

TravelerMagnusSeenText:
	text "Blink, and you'll"
	line "miss it!"
	done

TravelerMagnusWinText:
	text "Ha! You were one"
	line "step ahead of me."
	done

TravelerMagnusAfterText:
	text "Losing is only a"
	line "slow way to learn."

	para "Safe travels!"
	done
