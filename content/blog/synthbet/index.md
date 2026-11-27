+++
title = "Fake gamblers"
date = 2026-11-27T13:00:00+04:00
draft = false
+++

Player-level gambling data is never public. It shouldn't be. But it means anyone who wants to practice on it, or show work on it, has nothing to use.

So I wrote a generator: [synthbet](https://github.com/hh-bb/synthbet).

![overview](overview.png)

## What it makes

- **Players** with a country, acquisition channel and one of four archetypes: recreational, regular, high roller, chaser
- **Sessions**, mostly in the evening
- **Bets**: slot spins with a real paytable solved to 96% RTP, and sports bets at a fixed 5% margin
- **Deposits**, including the second and third deposit in the same session

The archetype is kept as a column, so you can test whether an analysis finds what's really there.

## What I got wrong first

The first version made chasers too easy to find. Every chaser had the same intensity and nobody else chased at all. A logistic regression found them perfectly, which tells you nothing.

The fix was to give every player their own chase level. Chasers now range from mild to severe and regulars chase a little too. Detection went from perfect to about 0.85 average precision, which is a lot more interesting.

## What it doesn't do

- Bonuses and free spins
- Live betting
- Anything fitted to real data. The behaviour is a cartoon of the research

It's enough to build dashboards, test detection rules, and practice SQL on something with the right shape. 1,000 players for six months takes about 10 seconds.
