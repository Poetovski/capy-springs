# Changelog

## 1.5 — "Beneath the Spring"

### Story
- **Book Five, "Beneath the Spring":** 8 new chapters, 40 in total. Someone is knocking from under the bottom of the spring. Capy takes the lighthouse lantern and goes down through the Crystal Caves, the Mushroom Forest, the Underground River, the Glowworm Grotto and the Roots of the World to find out who it is.
- **8 new friends:** mole, bat, hedgehog, platypus, pangolin, badger, armadillo and a little dragon. Each has a greeting, three friendship lines and a thought of Capy's about them.
- New Capy thoughts for every Book Five chapter; painted scenery for all 8 new places.

### New
- **Wheel of Luck.** A free spin every hour, and up to three spins stack up while you are away. Prizes: a pouch of zen (10 or 30 minutes of income), a minute of Mandarin Frenzy, Lightning Paws, **Double Zen** for 15 minutes or an hour (x2 to everything), +2% mandarins and a rare jackpot (2 hours of income plus Frenzy). The wheel button sits in the corner of the scene and shows how many spins you have or the time to the next one.
- 10 new awards: chapters 36 and 40, all 40 animals, 1Qad and 1Qid zen, 2,000,000 taps, 200 Great Naps, and 1, 25 and 100 wheel spins.
- 7 new "all friends" upgrades and a new tap upgrade, "Touch of the Deep".
- Statistics show wheel spins.
- New number names up to Vg (1e63).

### Balance
- Book Five is about twice as long as Book Four for an active player.

### Under the hood
- New test suite for 1.5 (Book Five data and pictures, wheel timer and stacking, clock changes, every prize, Double Zen, odds, save and load, old saves, the wheel window and button). All 8 suites pass (421 checks).

## 1.4 — Friends' feedback

### New
- **Best buddy.** The top panel shows which friend brings the most zen right now and their share. That friend wears a crown in the pool, and the crown moves when someone else takes the lead.
- **Statistics.** Tap the best buddy line (or Settings → Statistics) to see how much zen each friend has brought over the whole game, how much each gives now, and totals for taps, Great Naps, golden mandarins and awards. Friend stats survive a Great Nap.
- **"A Million Taps"** achievement for tapping Capy 1,000,000 times.

### Changes
- **Bigger tap area on Capy.** It used to be 5% smaller than the picture; now taps a little around Capy count too (about 1.4 times the picture, still inside the scene).
- On phones, sign-up fields also check the browser itself for a touch screen.

### Under the hood
- New test suite for 1.4 (best buddy, friend stats, save and load, nap and erase, tap area, statistics window). All 8 suites pass (312 checks).

## 1.3 — "The Island Beyond the Sea"

### Story
- **Book Four, "The Island Beyond the Sea":** 8 new chapters, 32 in total.
- The spring starts to cool down. A message in a bottle leads Capy and friends on a bamboo raft across the sea to the Old Volcano that warms every spring in the world.
- **8 new friends:** crab, seal, octopus, flamingo, lemur, quokka, axolotl and a baby whale. Each has a greeting, three friendship lines and a thought of Capy's about them.
- New Capy thoughts for every Book Four chapter.

### New look
- **Painted scenery for all 32 chapters.** Every place now has its own hand-made illustration in the game's flat cartoon style. The scene slowly "breathes" with a gentle zoom.
- The chapter window shows a picture of the new place above the text. Long chapter texts scroll inside the window.
- The Story tab shows the picture of every chapter you have read.
- A burst of petals over Capy when a new chapter opens or a new friend arrives.
- The top panel is slightly see-through, so more of the scenery shows.

### Longer game
- Book Four adds about 95 hours of active play (about 5 months for players who drop in a few times a day). The whole story now takes about 180 active hours.
- 7 new "all friends" upgrades, 2 new tap upgrades and 9 new achievements.
- 8 more seats in the pool, so all 32 friends fit around Capy.

### Fixes
- Chapter 16, "The First Spring", now brings a new friend: the bear moved there from chapter 15. A friend from a later chapter shows "Chapter N" instead of a price that looked buyable but wasn't.
- **Signing up from a phone finally works.** In the web build, tapping the nickname, email or password field didn't bring up the phone keyboard, so you could only sign up from a computer. On touch screens the fields are now real browser inputs, so a tap opens the keyboard right away, on Android and iPhone.

### Under the hood
- New tests for Book Four (data, progression, pool seats, pictures, Story tab). All 7 test suites pass.
- Chapter pictures are stored as compressed JPG (about 2 MB for all 32), so the web build stays small.

## 1.2 — "Summer and Autumn"

### New look
- Capy and all 24 friends are redrawn in one flat cartoon style with soft shading and a thick rounded outline.
- Capy has two faces: sleepy, and happy with open eyes for a moment when you tap.
- Every chapter now has its own scenery and weather:
  - snowy pines and a bamboo grove;
  - cherry blossoms and a moonlit night with fireflies;
  - sunflowers and a sunset over the lake;
  - maple forests and a mandarin orchard.
- When a new chapter opens, the old scenery fades into the new one.

### Story
- **Book Three, "Summer and Autumn":** 8 new chapters, 24 in total.
- A summer that won't end, a Summer who is afraid to stop, and her shy brother Autumn.
- **6 new friends:** red panda, otter, koi, crane, turtle and fox. Each has a greeting and three friendship lines.

### Capy talks more
- About 140 thoughts instead of 24:
  - cozy thoughts;
  - 40 short meme phrases with no rude words;
  - thoughts about the friends who are in the spring right now;
  - lines about chapter events and callbacks to Capy's own earlier thoughts.
- The thought bubble stays for 8–14 seconds depending on length. The same thought doesn't come back too soon.

### Online leaderboard
- The trophy button opens the top 50 players by taps.
- To join, sign up in the game. A code is sent to your email, which keeps bots out.
- Your score updates once a minute and when you close the game.
- A score is not sent if taps grew faster than a human can tap.

### Gameplay and balance
- **Friend limit:** each kind of friend has a limited number of places in the spring. It starts at 50 and grows by 25 with every chapter, up to 400.
- **Right click:** the right mouse button taps Capy too.
- **Great Nap:** it now gives fewer golden mandarins (4th root instead of cube root).
- **Pacing:** chapters 9–24 were rebalanced with a simulation. With active play, Book One takes about 7 h, Book Two about 34 h and Book Three about 90 h.
- **Rewards:** 8 new achievements (38 in total) and 4 new "all friends +20%" upgrades.

### Under the hood
- `main.gd` (about 1500 lines) is split into small modules: scenery, the Capy stage, pop-ups, audio, the leaderboard and one file per tab.
- Story text moved to `scripts/data/story.gd`.
- New test suites cover the friend limit, Book Three, Capy's thoughts, scenery and the leaderboard.

## 1.1 — "Cozy Company"

- Friends you invite appear in a shared hot spring next to Capy, each bobbing in the water.
- New Capy model with a happy face when tapped.
- Relaxing lo-fi background music and a settings menu (music and sound volume, language, reset).
- The **Awards** tab: 30 achievements, each giving +2% to all zen forever.
- **Balance:**
  - friends give 2× zen;
  - golden mandarins appear more often;
  - more upgrade tiers and "all friends" upgrades;
  - offline earnings are slower than active play.
- A progress bar to the next chapter.

## 1.0

- First release: tap Capy, invite 18 friends, upgrades, golden mandarins, the Great Nap prestige and two books of story in Russian and English.
