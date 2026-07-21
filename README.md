# PGA Tour Strokes Gained: Top 50 Threshold Analysis
A statistical analysis modeling PGA Tour Strokes Gained distributions using R

## Executive Summary
This project analyzes PGA Tour Strokes Gained data to determine the minimum average strokes gained required for a player to maintain a top-50 ranking. Using a Shifted Exponential Distribution model ($\gamma \approx 0.4$, $\lambda \approx 2.34$), we derived key probability metrics and validated threshold estimates using bootstrap resampling.

## Key Findings
* **Top 50 Cutoff:** Expected average strokes gained to reach the top 50 is **~0.502** (95% CI: [0.501, 0.512]).
* **Distribution Dynamics:** The Shifted Exponential PDF accurately models tour performance, highlighting a sharp decrease in probability as strokes gained increase beyond the threshold.

## Visualizations
<img width="564" height="485" alt="Screenshot 2026-07-21 at 2 07 47 PM" src="https://github.com/user-attachments/assets/53baeba5-5ecb-40b6-987e-fb14d427260f" />
<img width="549" height="473" alt="Screenshot 2026-07-21 at 2 07 27 PM" src="https://github.com/user-attachments/assets/70b774a0-97dc-4175-9edb-3c3b2a8fb75b" />


## Tech Stack & Methods
* **Language:** R (`tidyverse`, `ggplot2`, `readxl`, `plotly`)
* **Methods:** Non-parametric bootstrapping, Parametric modeling (Shifted Exponential Distribution), Confidence Interval estimation.

## Files
* `STAT 262 Final Project Code.R`: Core data processing and analysis script.
* `PGA_stats25.csv`: Dataset sourced from PGA Tour statistics.
* `Copy of STAT 262 Final Presentation.pdf`: Complete slide deck.
