# Typing Task: Experiment 3


# Overview

This is the fourth iteration of the typing task experiment, following
the pilot and Experiments 1 and 2. The design is the same as Experiment
2, but we now record individual keystroke data: the time of each
keypress and whether it was an error. Previous versions only recorded
the number of correct sequences completed in each block and the time
(ms) to complete a sequence. With keystroke-level data, we hope to
understand what changes in typing between the typing-only blocks and the
dual-task blocks.

## Demographics

Collected: 94

*Removed:* 47

1 for corrupted data, 46 for non-compliance in math blocks.

**Total Participants Analyzed:** 47

    Mean Age: 20.76596 

    Female: 30 

## Math Problem Data

### Anova results

#### Block Score

| Effect                            |  df | df (error) |      F |       p | Partial η² |
|:----------------------------------|----:|-----------:|-------:|--------:|-----------:|
| focus_direction                   |   1 |         46 |   0.11 |    .739 |       0.00 |
| math_difficulty                   |   1 |         46 | 246.32 | \< .001 |       0.84 |
| focus_direction × math_difficulty |   1 |         46 |   0.02 |    .902 |       0.00 |

- **focus_direction:** *F*(1, 46) = 0.11, *p* = .739, η²<sub>p</sub> =
  .00
- **math_difficulty:** *F*(1, 46) = 246.32, *p* \< .001, η²<sub>p</sub>
  = .84
- **focus_direction × math_difficulty:** *F*(1, 46) = 0.02, *p* = .902,
  η²<sub>p</sub> = .00

#### Block Score Graph

![](README_files/figure-commonmark/Score_graph-1.png)

*Note.* Error Bars denote SE. Score is out of 20.

## Typing Task Data

### Anova for Typing Scores

| Effect                            |  df | df (error) |     F |       p | Partial η² |
|:----------------------------------|----:|-----------:|------:|--------:|-----------:|
| focus_direction                   |   1 |         46 | 13.78 | \< .001 |       0.23 |
| math_difficulty                   |   1 |         46 |  0.12 |    .727 |       0.00 |
| focus_direction × math_difficulty |   1 |         46 |  0.07 |    .788 |       0.00 |

- **focus_direction:** *F*(1, 46) = 13.78, *p* \< .001, η²<sub>p</sub> =
  .23
- **math_difficulty:** *F*(1, 46) = 0.12, *p* = .727, η²<sub>p</sub> =
  .00
- **focus_direction × math_difficulty:** *F*(1, 46) = 0.07, *p* = .788,
  η²<sub>p</sub> = .00

#### Average number of sequences typed across conditions.

![](README_files/figure-commonmark/Sequences_graph-1.png)

*Note.* Error Bars denote SE

### Average number of sequences across time

Mauchly’s test indicated a violation of sphericity, *W* = 0.14, *p* \<
.001, so Greenhouse–Geisser corrected values are reported (ε = .53)

| Effect       |   df | df (error) |     F |       p | Partial η² |
|:-------------|-----:|-----------:|------:|--------:|-----------:|
| block_number | 2.65 |     121.69 | 82.51 | \< .001 |       0.64 |

- **block_number:** *F*(2.65, 121.69) = 82.51, *p* \< .001,
  η²<sub>p</sub> = .64

![](README_files/figure-commonmark/Time_point_graph-1.png)

*Note.* Error Bars denote SE

**Pairwise t-tests were conducted across the 6 time-points, with
p-values adjusted using the Holm–Bonferroni method to maintain a
familywise error rate of .05**

| group1   | group2  | statistic |  df | p.adj | p.adj.signif |
|:---------|:--------|----------:|----:|------:|:-------------|
| Baseline | Block 1 |    10.273 |  46 | 0.000 | \*\*\*\*     |
| Baseline | Block 2 |     6.675 |  46 | 0.000 | \*\*\*\*     |
| Baseline | Block 3 |     6.300 |  46 | 0.000 | \*\*\*\*     |
| Baseline | Block 4 |     5.226 |  46 | 0.000 | \*\*\*\*     |
| Baseline | Post    |    -7.710 |  46 | 0.000 | \*\*\*\*     |
| Block 1  | Block 2 |    -6.383 |  46 | 0.000 | \*\*\*\*     |
| Block 1  | Block 3 |    -5.199 |  46 | 0.000 | \*\*\*\*     |
| Block 1  | Block 4 |    -6.210 |  46 | 0.000 | \*\*\*\*     |
| Block 1  | Post    |   -14.576 |  46 | 0.000 | \*\*\*\*     |
| Block 2  | Block 3 |    -0.348 |  46 | 0.730 | ns           |
| Block 2  | Block 4 |    -1.862 |  46 | 0.138 | ns           |
| Block 2  | Post    |   -11.545 |  46 | 0.000 | \*\*\*\*     |
| Block 3  | Block 4 |    -2.073 |  46 | 0.131 | ns           |
| Block 3  | Post    |   -11.162 |  46 | 0.000 | \*\*\*\*     |
| Block 4  | Post    |   -10.391 |  46 | 0.000 | \*\*\*\*     |

## Cognitive Load

| Effect                            |  df | df (error) |     F |       p | Partial η² |
|:----------------------------------|----:|-----------:|------:|--------:|-----------:|
| focus_direction                   |   1 |         46 |  2.18 |    .147 |       0.05 |
| math_difficulty                   |   1 |         46 | 65.91 | \< .001 |       0.59 |
| focus_direction × math_difficulty |   1 |         46 |  0.08 |    .774 |       0.00 |

- **focus_direction:** *F*(1, 46) = 2.18, *p* = .147, η²<sub>p</sub> =
  .05
- **math_difficulty:** *F*(1, 46) = 65.91, *p* \< .001, η²<sub>p</sub> =
  .59
- **focus_direction × math_difficulty:** *F*(1, 46) = 0.08, *p* = .774,
  η²<sub>p</sub> = .00

### Cognitive Load by Condition

![](README_files/figure-commonmark/CogLoad_graph-1.png)

**Note.** Error Bars denote SE

# Keystroke Errors and Timing

Keystroke-level measures: **Error rate** is the proportion of
**keystrokes** that were incorrect. **Within-sequence RT** is the time
between okey presses inside a single correct sequence (key 1 → 2, key 2
→ 3). **Between-sequence RT** is the time from the last key of one
**correct** sequence to the first key of the next, counted only when the
two correct sequences are back to back (*gaps containing an error are
excluded*). The first key of each block is also excluded.

## Math Blocks ONLY

### Error Rate

| Effect                            |  df | df (error) |    F |    p | Partial η² |
|:----------------------------------|----:|-----------:|-----:|-----:|-----------:|
| focus_direction                   |   1 |         46 | 0.04 | .838 |       0.00 |
| math_difficulty                   |   1 |         46 | 0.35 | .557 |       0.01 |
| focus_direction × math_difficulty |   1 |         46 | 0.77 | .385 |       0.02 |

- **focus_direction:** *F*(1, 46) = 0.04, *p* = .838, η²<sub>p</sub> =
  .00
- **math_difficulty:** *F*(1, 46) = 0.35, *p* = .557, η²<sub>p</sub> =
  .01
- **focus_direction × math_difficulty:** *F*(1, 46) = 0.77, *p* = .385,
  η²<sub>p</sub> = .02

![](README_files/figure-commonmark/ErrorRate_math_graph-1.png)

*Note.* Error Bars denote SE.

### Within-Sequence Keypress RT

| Effect                            |  df | df (error) |    F |    p | Partial η² |
|:----------------------------------|----:|-----------:|-----:|-----:|-----------:|
| focus_direction                   |   1 |         46 | 9.83 | .003 |       0.18 |
| math_difficulty                   |   1 |         46 | 1.15 | .289 |       0.02 |
| focus_direction × math_difficulty |   1 |         46 | 2.04 | .160 |       0.04 |

- **focus_direction:** *F*(1, 46) = 9.83, *p* = .003, η²<sub>p</sub> =
  .18
- **math_difficulty:** *F*(1, 46) = 1.15, *p* = .289, η²<sub>p</sub> =
  .02
- **focus_direction × math_difficulty:** *F*(1, 46) = 2.04, *p* = .160,
  η²<sub>p</sub> = .04

![](README_files/figure-commonmark/WithinMath_graph-1.png)

*Note.* Error Bars denote SE.

### Between-Sequence Keypress RT

| Effect                            |  df | df (error) |    F |    p | Partial η² |
|:----------------------------------|----:|-----------:|-----:|-----:|-----------:|
| focus_direction                   |   1 |         46 | 4.14 | .048 |       0.08 |
| math_difficulty                   |   1 |         46 | 0.64 | .429 |       0.01 |
| focus_direction × math_difficulty |   1 |         46 | 0.01 | .910 |       0.00 |

- **focus_direction:** *F*(1, 46) = 4.14, *p* = .048, η²<sub>p</sub> =
  .08
- **math_difficulty:** *F*(1, 46) = 0.64, *p* = .429, η²<sub>p</sub> =
  .01
- **focus_direction × math_difficulty:** *F*(1, 46) = 0.01, *p* = .910,
  η²<sub>p</sub> = .00

![](README_files/figure-commonmark/BetweenMath_graph-1.png)

*Note.* Error Bars denote SE.

## Across Experiment Sections (Baseline, Math Blocks, Post)

One-way repeated-measures ANOVA. Sphericity corrections are applied when
Mauchly’s test is significant;eff size is partial eta squared. Pairwise
comparisons are paired t-tests with Holm adjustment.

### Error Rate

Mauchly’s test indicated a violation of sphericity, *W* = 0.42, *p* \<
.001, so Greenhouse–Geisser corrected values are reported (ε = .64)

| Effect             |   df | df (error) |     F |       p | Partial η² |
|:-------------------|-----:|-----------:|------:|--------:|-----------:|
| Experiment Section | 1.27 |      58.37 | 20.52 | \< .001 |       0.31 |

- **Experiment Section:** *F*(1.27, 58.37) = 20.52, *p* \< .001,
  η²<sub>p</sub> = .31

| Group 1  | Group 2     |   n |     t |  df | p (Holm) |          |
|:---------|:------------|----:|------:|----:|---------:|:--------:|
| Baseline | Post        |  47 | -0.44 |  46 |     .660 |    ns    |
| Baseline | Math Blocks |  47 | -5.01 |  46 |  \< .001 | \*\*\*\* |
| Post     | Math Blocks |  47 | -4.47 |  46 |  \< .001 |  \*\*\*  |

![](README_files/figure-commonmark/ErrorTime_graph-1.png)

*Note.* Error Bars denote SE.

### Within-Sequence Keypress RT

Mauchly’s test indicated a violation of sphericity, *W* = 0.50, *p* \<
.001, so Greenhouse–Geisser corrected values are reported (ε = .67)

| Effect             |   df | df (error) |     F |       p | Partial η² |
|:-------------------|-----:|-----------:|------:|--------:|-----------:|
| Experiment Section | 1.33 |       61.2 | 29.15 | \< .001 |       0.39 |

- **Experiment Section:** *F*(1.33, 61.2) = 29.15, *p* \< .001,
  η²<sub>p</sub> = .39

| Group 1  | Group 2     |   n |     t |  df | p (Holm) |          |
|:---------|:------------|----:|------:|----:|---------:|:--------:|
| Baseline | Post        |  47 |  5.43 |  46 |  \< .001 | \*\*\*\* |
| Baseline | Math Blocks |  47 | -4.02 |  46 |  \< .001 |  \*\*\*  |
| Post     | Math Blocks |  47 | -6.46 |  46 |  \< .001 | \*\*\*\* |

![](README_files/figure-commonmark/WithinTime_graph-1.png)

*Note.* Error Bars denote SE.

### Between-Sequence Keypress RT

Mauchly’s test indicated a violation of sphericity, *W* = 0.70, *p* \<
.001, so Greenhouse–Geisser corrected values are reported (ε = .77)

| Effect             |   df | df (error) |     F |       p | Partial η² |
|:-------------------|-----:|-----------:|------:|--------:|-----------:|
| Experiment Section | 1.54 |      70.76 | 50.46 | \< .001 |       0.52 |

- **Experiment Section:** *F*(1.54, 70.76) = 50.46, *p* \< .001,
  η²<sub>p</sub> = .52

| Group 1  | Group 2     |   n |     t |  df | p (Holm) |          |
|:---------|:------------|----:|------:|----:|---------:|:--------:|
| Baseline | Post        |  47 |  4.12 |  46 |  \< .001 |  \*\*\*  |
| Baseline | Math Blocks |  47 | -6.55 |  46 |  \< .001 | \*\*\*\* |
| Post     | Math Blocks |  47 | -8.24 |  46 |  \< .001 | \*\*\*\* |

![](README_files/figure-commonmark/BetweenTime_graph-1.png)

*Note.* Error Bars denote SE.
