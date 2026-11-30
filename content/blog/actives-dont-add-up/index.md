+++
title = "Actives don't add up"
date = 2026-12-03T07:50:00+04:00
draft = false
+++

Casino players: 97. Sports players: 44. Total players: 124.

Not a typo. Plenty of people play both, so they show up in both rows and once in the total. It's an easy number to get wrong: sum the rows and you report 141.

I built a small [KPI board](https://github.com/hh-bb/casino-kpi-board) to do it properly, all in SQL on DuckDB.

![dashboard](screenshot.png)

## The fix is one clause

A distinct count has to be computed at every level you show it. In SQL that's `grouping sets`:

```sql
group by grouping sets (
    (activity_date, product, country),
    (activity_date, product),
    (activity_date, country),
    (activity_date)
)
```

One query, four levels, every total its own distinct count. Same for months: monthly actives are counted, never added up from daily.

## Tests, not trust

Each rule is a query that returns the rows breaking it. The build fails if any come back:

- one row per day x product x country
- total GGR matches the raw table
- total actives sit between the biggest country and the sum of countries
- a month can't have fewer actives than its busiest day

The third one would catch the summing bug immediately.

## Things the data said

- Hold over 18 months is 4.3%, but 4 months closed negative. At this size one high roller's good month cancels everyone else
- The top 1% of players account for more than 100% of GGR. Lots of players finish ahead of the house
- Mean GGR per signup looks very different by channel. The median depositor is worth about $30 everywhere. The mean is a few whales, not the channel

The data is synthetic ([synthbet](/fake-gamblers/)), so the numbers aren't a real operator's. The SQL is the same either way. [Dashboard here](https://hh-bb.github.io/casino-kpi-board/).
