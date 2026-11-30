+++
title = "Spotting loss chasers in a week"
date = 2026-12-05T08:20:00+04:00
draft = false
+++

Loss chasing is betting more, or longer, to win back what you lost. It's one of the earliest signs of problem gambling, and operators are expected to catch it.

The usual approach is a list of red flags. I wanted to know which flags actually work, and how much history you need.

## Setup

2,000 synthetic players from [synthbet](/fake-gamblers/), 10% of them chasers. Five markers per player:

- **redeposit**: share of sessions with a second deposit
- **escalation**: stake after a loss vs stake after a win
- **extension**: length of losing sessions vs winning ones
- **return gap**: how fast they come back after losing vs winning
- **median odds** on sports bets

![markers](markers.png)

## One flag does the work

Escalation alone gets an average precision of 0.84. All five together: 0.83. Everything except escalation: 0.69.

Two of the markers are close to useless:

- **Extension** points the wrong way. Losing sessions are longer for everyone, because more bets means more chances to end down
- **Return gap** barely moves

A plain count of red flags, with thresholds picked by eye, gets 0.51. A logistic regression on the same markers gets 0.83.

## A week is enough

![by days](by_days.png)

Seven days of history performs about as well as sixty. That's useful if the point is to intervene early.

## The catch

The generator has these behaviours built in. So this shows they're detectable through noise, not that they're the right markers for real players. That part needs real data.

There's an [explorer](https://hh-bb.github.io/chasing-losses/) where you can move the threshold and look at the players it flags and misses. Code is [here](https://github.com/hh-bb/chasing-losses).
