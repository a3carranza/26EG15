source("Library.R")

math_data <- read_csv("Data/Math_Typing_Data.csv") %>%
  mutate(
    ID = as.factor(ID),
    focus_direction = as.factor(focus_direction),
    math_difficulty = as.factor(math_difficulty)
  )

rt_data <- read_csv("Data/Math_Typing_Data_RT.csv") %>%
  mutate(
    ID = as.factor(ID),
    focus_direction = as.factor(focus_direction),
    math_difficulty = as.factor(math_difficulty)
  )%>%
  filter(!is.na(sequence_rt))%>%
  mutate(sequence_number = as.numeric(sequence_number),
         sequence_rt = as.numeric(sequence_rt))

continuous_data <- read_csv("Data/Continuous_Typing_Data.csv") %>%
  mutate(
    condition = case_when(
      Experiment_Section == "Continuous_Typing_base" ~ "Baseline",
      Experiment_Section == "Continuous_Typing_post" ~ "Post"
    ),
    ID = as.factor(ID)
  )%>%
  filter(!is.na(sequence_count))


# Sequences completed -----------------------------------------------------

math_data %>% count(ID) %>% nrow()

seq_model <- aov(sequence_count ~ focus_direction * math_difficulty +
                   Error(ID / (focus_direction * math_difficulty)),
                 data = math_data)
summary(seq_model)
effectsize::eta_squared(seq_model, partial = TRUE)

focus_avg <- math_data %>%
  group_by(focus_direction) %>%
  summarise(Mean = mean(sequence_count), SD = sd(sequence_count))

cog_avg <- math_data %>%
  group_by(math_difficulty) %>%
  summarise(Mean = mean(sequence_count), SD = sd(sequence_count))

# 4 rows per participant, so nrow / 4 is the number of participants
int_avg <- math_data %>%
  group_by(math_difficulty, focus_direction) %>%
  summarise(Mean = mean(sequence_count), SD = sd(sequence_count),
            SE = SD / sqrt(nrow(math_data) / 4))

graph_data <- math_data %>%
  mutate(
    math_difficulty = fct_recode(math_difficulty, "Low" = "easy", "High" = "hard"),
    focus_direction = fct_recode(focus_direction,
                                 "Math Focus" = "math",
                                 "Typing Task Focus" = "typing")
  )

math_graph <- ggplot(graph_data,
                     aes(x = math_difficulty, y = sequence_count, fill = focus_direction)) +
  geom_bar(stat = "summary", fun = "mean", position = position_dodge(1)) +
  geom_errorbar(stat = "summary", fun.data = mean_se,
                position = position_dodge(1), width = 0.2, color = "black") +
  scale_y_continuous(breaks = seq(0, 50, 10), expand = c(0, 0)) +
  scale_fill_manual(values = c(
    "Math Focus" = "#dc267f",
    "Typing Task Focus" = "#785ef0"
  )) +
  coord_cartesian(ylim = c(0, 50)) +
  labs(x = "Cognitive Load", y = "Average Sequence Completed", fill = "Task Instructions") +
  theme_classic() +
  theme(
    text = element_text(size = 16, color = "black", family = "Arial"),
    plot.background = element_rect(fill = "white", color = NA),
    panel.background = element_rect(fill = "white", color = NA),
    axis.line = element_line(color = "black"),
    axis.ticks = element_line(color = "black"),
    axis.text = element_text(color = "black"),
    axis.title = element_text(color = "black"),
    legend.background = element_rect(fill = "white", color = NA),
    legend.key = element_rect(fill = "white", color = NA),
    legend.text = element_text(color = "black"),
    legend.title = element_text(color = "black")
  )

math_graph


# Reaction time -----------------------------------------------------------

rt_lmer <- lmer(sequence_rt ~ math_difficulty * focus_direction + (1 | ID),
                data = rt_data)
anova(rt_lmer)

# Sum-to-zero contrasts for the Type III tests below. Set after rt_lmer is
# fitted so its results are unchanged.
rt_data$seq_c <- scale(rt_data$sequence_number)
contrasts(rt_data$math_difficulty) <- contr.sum
contrasts(rt_data$focus_direction) <- contr.sum

rt_glmer <- glmer(sequence_rt ~ math_difficulty * focus_direction + seq_c +
                    (1 + seq_c | ID),
                  data = rt_data,
                  family = Gamma(link = "log"))

Anova(rt_glmer, type = "III")
emmeans(rt_glmer, ~ focus_direction, type = "response")

rt_means <- emmeans(rt_glmer, ~ math_difficulty * focus_direction, type = "response") %>%
  as.data.frame()

rt_graph <- ggplot(rt_means, aes(x = math_difficulty, y = response,
                                 color = focus_direction, group = focus_direction)) +
  geom_point(size = 3, position = position_dodge(width = 0.1)) +
  geom_line(linewidth = 1, position = position_dodge(width = 0.1)) +
  geom_errorbar(aes(ymin = asymp.LCL, ymax = asymp.UCL),
                width = 0.1, position = position_dodge(width = 0.1)) +
  scale_y_continuous(breaks = seq(0, 800, by = 100)) +
  coord_cartesian(ylim = c(0, 800)) +
  labs(
    x = "Math Difficulty",
    y = "Estimated Mean Reaction Time (ms)",
    color = "Focus Direction",
    title = "Effect of Math Difficulty and Focus Direction on Reaction Time"
  ) +
  theme_classic(base_size = 13)

rt_graph


# Baseline and post -------------------------------------------------------

continuous_average <- continuous_data %>%
  group_by(condition) %>%
  summarise(Mean = mean(sequence_count, na.rm = TRUE))


# Performance across the session ------------------------------------------
combined_math <- bind_rows(math_data, continuous_data) %>%
  mutate(
    block_number = case_when(
      condition == "Baseline" ~ 0,
      condition == "Post"     ~ 5,
      TRUE                    ~ as.numeric(block_number)
    ),
    block_number = factor(block_number),
    ID = as.factor(ID)
  )%>%mutate(block_number = fct_recode(block_number,
                                       "Baseline"    = "0",
                                       "Block 1" = "1",
                                       "Block 2" = "2",
                                       "Block 3" = "3",
                                       "Block 4" = "4",
                                       "Post"      = "5"),
             block_number = fct_relevel(block_number,
                                        "Baseline", "Block 1", "Block 2", "Block 3", 
                                        "Block 4", "Post"))




time.aov <- anova_test(data = combined_math, dv = sequence_count, wid = ID,
                       within = block_number, effect.size = "pes")
time.aov$`Mauchly's Test for Sphericity`
get_anova_table(time.aov)

time_pair <-  combined_math %>%
  pairwise_t_test(sequence_count ~ block_number, paired = TRUE,
                  p.adjust.method = "holm")
time_pair

time_point <- ggplot(combined_math, aes(x = block_number,
                                        y = sequence_count,
                                        group = 1)) +
  stat_summary(fun = mean, geom = "line", color = "black", linewidth = 1) +
  stat_summary(fun = mean, geom = "point", color = "black", size = 3) +
  stat_summary(fun.data = mean_se, geom = "errorbar",
               width = 0.2, color = "black", linewidth = 0.8) +
  scale_x_discrete(labels = c("0" = "Baseline", "5" = "Post")) +
  scale_y_continuous(breaks = seq(0, 70, by = 10)) +
  coord_cartesian(ylim = c(0, 70)) +
  labs(x = "Time Point", y = "Sequence Count") +
  theme_classic(base_size = 16) +
  theme(
    text = element_text(color = "black"),
    plot.background = element_rect(fill = "white", color = NA),
    panel.background = element_rect(fill = "white", color = NA),
    axis.line = element_line(color = "black"),
    axis.ticks = element_line(color = "black"),
    axis.text = element_text(color = "black"),
    axis.title = element_text(color = "black"),
    legend.background = element_rect(fill = "white", color = NA),
    legend.key = element_rect(fill = "white", color = NA),
    legend.text = element_text(color = "black"),
    legend.title = element_text(color = "black")
  )

time_point



# Power analysis ----------------------------------------------------------
# Simulation-based power for the focus x difficulty interaction (simr).

# type_model <- lmer(sequence_count ~ focus_direction * math_difficulty + (1 | ID),
#                    data = math_data)
#
# summary(type_model)
# fixef(type_model)
#
# # Smallest effect size of interest for the interaction
# sesoi <- 0.20
# fixef(type_model)["focus_directiontyping:math_difficultyhard"] <- sesoi
#
# type_model_extended <- extend(type_model, along = "ID", n = 100)
#
# power_results <- powerCurve(
#   type_model_extended,
#   along = "ID",
#   breaks = seq(40, 100, by = 2),
#   test = fixed("focus_directiontyping:math_difficultyhard", "t"),
#   nsim = 1000,
#   progress = TRUE
# )
#
# power_results
# plot(power_results)