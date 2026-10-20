# SP500 Timer

A small dashboard that tells me whether today is a good day to add to my S&P 500 position.

Investing a fixed amount every month is the boring, sensible way, but I wanted some context on whether I'm buying into a stretched market or a reasonable one. So this shows a buy, hold or caution signal next to the numbers behind it.

## What it does

- Shows a buy / hold / caution signal built from technical and valuation indicators
- Plots the S&P 500 price history with Chart.js
- Lists the metrics behind the signal: P/E, distance from moving averages, RSI zone
- Uses daily data going back to 1928 to show how each day of the month has historically behaved
- Has an optional AI market read: you paste your own API key (kept only in your browser) and an LLM with web search gives a short take on today's market and news
- Dark theme, works on a phone

## How it's built

The whole UI is one `index.html` with plain HTML, CSS and JavaScript. There's no backend. The numbers come from two static files, `data/analysis.json` and `data/sp500_daily.csv`, which an outside script regenerates, and nginx just serves them. I kept it that way so it deploys as a tiny Docker image with nothing to maintain.

## Run it

```bash
docker build -t sp500-timer .
docker run -p 8080:8080 sp500-timer
# open http://localhost:8080
```

To refresh the data, rebuild the image or mount `data/` as a volume.

## Built with

HTML, CSS, vanilla JavaScript, Chart.js, nginx, Docker.

## What I'd do next

- Refresh the data automatically with a cron job
- Add more indicators (Shiller P/E, yield spread)
- Put the script that regenerates `analysis.json` in the repo

© 2026 Arnau Mas
