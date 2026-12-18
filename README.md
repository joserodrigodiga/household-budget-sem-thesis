# Demographic, Behavioral, And Organizational Factors’ Influence on Household Budget Management in Santa Cruz Laguna: A Structural Equation Model

**Undergraduate thesis (2022), BS Mathematics, Laguna State Polytechnic University Main Campus**

**Question:** Do demographic, behavioral and organizational factors predict how effectively households manage their budgets?

**My role:** I performed the data analysis for this 2-person thesis, from data cleaning to the final model.

## Data
- 500+ households surveyed in Santa Cruz, Laguna
- **Sampling:** Convenience sampling
- **Survey period:** School year 2021-2022
- **Data note:** The raw survey responses are not included, to protect respondents' privacy. Only aggregated results are shown.

## Variables
The model has three predictors and one outcome. Each is a latent factor measured by several survey items.

| Type | Factor | Survey items | Items cover |
|------|--------|--------------|-------------|
| Outcome | Management of Budget Effectiveness (MBE) | 4 (mb1 to mb4) | Effectiveness of household budget management |
| Predictor | Demographic | 3 (df1 to df3) | Household size, income availability |
| Predictor | Behavior | 4 (bf1 to bf4) | Saving behavior, spending behavior |
| Predictor | Organization | 4 (of1 to of4) | Organizational structure, management style, management skills |

## Tools
- **Excel:** data cleaning and preparation
- **Jamovi:** reliability and validity testing
- **R (lavaan, semPlot):** Structural Equation Model and diagrams

## Hypotheses
1. The predictors are correlated with each other.
2. The predictors have a predictive effect on management of budget effectiveness.

## Model
![Path diagram](sem-path-diagram.png)

The [full model with factor loadings](sem-full-model.png) is also available.

## Results

**1. The predictors are strongly related (supported).** All three pairs correlate positively and significantly (p < .001):

| Relationship | r | p-value |
|---|---|---|
| Demographic and Behavior | 0.666 | 0.000 |
| Behavior and Organization | 0.757 | 0.000 |
| Demographic and Organization | 0.696 | 0.000 |

**2. Only behavior significantly predicted budget management effectiveness.**

| Predictor | β | p-value | Result |
|---|---|---|---|
| Behavior | 0.778 | 0.000 | Significant |
| Organization | 0.141 | 0.062 | Not significant at .05 |
| Demographic | 0.035 | 0.553 | Not significant |

![Regression results](regression-results.png)

**Takeaway:** Saving and spending behavior was the strongest predictor of how effectively households managed their budgets. Organizational and demographic factors did not show a significant effect at the .05 level.

## Model fit
The model showed an acceptable to good fit.

| Index | Value | Result |
|---|---|---|
| χ²/df | 3.165 | Acceptable |
| GFI | 0.939 | Acceptable |
| NFI | 0.946 | Acceptable |
| CFI | 0.962 | Good |
| TLI | 0.953 | Good |
| RMSEA | 0.065 | Acceptable |

![Model fit](model-fit.png)

## Limitations
- Convenience sampling means the households may not represent all of Santa Cruz, so the results should not be generalized to the whole municipality.
- Survey data is self-reported, and the results show associations, not proven cause and effect.
- Results apply to Santa Cruz, Laguna only, and to the 2021 to 2022 survey period.
- The predictors are strongly correlated with each other, so individual effects should be read with caution.
- Most fit indexes were acceptable rather than good.

## Files
- `sem-path-diagram.png`, `sem-full-model.png`: model diagrams
- `regression-results.png`, `model-fit.png`: result tables
- `sem-analysis.R`: R script (data not included)
