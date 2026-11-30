+++
title = "The A/B test failed its first check"
date = 2026-12-10T08:45:00+04:00
draft = false
+++

Cookie Cats is a public A/B test dataset: a mobile game moved its first paywall gate from level 30 to level 40 for half of new players. 90,189 of them.

Before looking at the result, I looked at the split.

## 44,700 vs 45,489

A fair 50/50 split gives a gap that big less than 1% of the time (chi-square p = 0.009). That's a sample ratio mismatch: something in assignment or logging didn't work as designed.

It doesn't make the result wrong. It means you ask why before you ship. The one check I could run: the extra players in the gate 40 group don't look like junk installs, their zero-round share is about the same as the other group's.

## Then the result

![retention](retention.png)

- 7-day retention: 19.0% with the gate at 30, 18.2% at 40. p = 0.002
- 1-day retention: same direction, not significant

Is 1-day "no effect"? No. The test could only detect about 0.93 points on 1-day retention and the observed gap was 0.59. Too small to see with this sample, not zero.

## The tempting mistake

Only players who reached level 30 ever saw a gate, so why not compare just them?

![rounds](rounds.png)

Because how far someone plays happens after the split, and the gate itself affects it. Filter on it and the two groups stop being comparable. Everything I report is on everyone who was randomised.

## So

Keep the gate at 30, and ask engineering about the split first. Notebook [here](https://github.com/hh-bb/cookie-cats-retention).
