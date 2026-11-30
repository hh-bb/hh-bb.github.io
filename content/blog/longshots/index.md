+++
title = "Bookmakers overcharge for longshots"
date = 2026-12-01T08:40:00+04:00
draft = false
+++

If you bet on the favourite, the bookmaker takes a small cut. If you bet on the outsider, they take a much bigger one.

This is called the favourite-longshot bias. It's been documented in horse racing since the 1940s. I wanted to see it in Premier League odds.

## The data

14 seasons, 2005/06 to 2018/19. 5,320 matches with Bet365 pre-match prices for home, draw and away, from [football-data.co.uk](https://www.football-data.co.uk).

## Betting everything

The simplest test: put 1 unit on every outcome of every match. Group by the odds.

![return by odds](roi_by_odds.png)

- Under 2.0: lose about 1% per bet
- 10 or more: lose about 19%

The error bars are wide at the long end because there aren't many 10+ outcomes. But the slope across all odds is clearly negative, and that holds up in a bootstrap.

## Margins got cheaper

Bet365's average margin dropped from about 8% to about 3% over the period.

![margins](margins.png)

Did the longshot penalty shrink with it? Partly.

![era split](roi_by_era.png)

Before 2012 the bias is strong. After, it's smaller and no longer significant on its own. Competition squeezed the margin and the bias came down with it.

## Why it matters

When you convert odds to probabilities you have to remove the margin. Most people divide every outcome by the same factor. If the margin isn't spread evenly, that overstates the longshots.

Methods that shrink longshots more ([Shin](https://github.com/hh-bb/oddsconv), power) were better calibrated here. The difference per match is tiny. Over a season of forecasts it adds up.

I put the margin removal methods in a small library, [oddsconv](https://github.com/hh-bb/oddsconv), and the notebook is [here](https://github.com/hh-bb/epl-longshot-bias).

## Open questions

- Draws sit almost entirely at 3 to 4 and probably behave differently
- Opening vs closing odds
- Is it the same in smaller leagues, where books know less?
