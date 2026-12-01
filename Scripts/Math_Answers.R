source("Library.R")


# Block scores ------------------------------------------------------------

math_answers <- read_csv("Data/Math_Data_Graded_Clean.csv") %>%
  group_by(ID, block_number) %>%
  mutate(Block_Score = sum(Participant_Answer, na.rm = TRUE)) %>%
  ungroup()

number_completed <- math_answers %>%
  distinct(ID, focus_direction, math_difficulty, block_number,
           Number_Attempted, Block_Score, condition) %>%
  mutate(
    Proportion_correct = Block_Score / Number_Attempted,
    Block_Percent = Block_Score / 20,
    ID = as.factor(ID),
    focus_direction = as.factor(focus_direction),
    math_difficulty = as.factor(math_difficulty),
    condition = as.factor(condition)
  )

# Each participant should have 4 blocks
number_completed %>% count(ID) %>% filter(n != 4)
number_completed %>% count(ID) %>% nrow()


# Proportion correct out of attempted -------------------------------------

model_num <- aov(Proportion_correct ~ focus_direction * math_difficulty +
                   Error(ID / (focus_direction * math_difficulty)),
                 data = number_completed)
summary(model_num)


number_graph <- ggplot(number_completed,
                       aes(x = math_difficulty, y = Proportion_correct, fill = focus_direction)) +
  geom_bar(stat = "summary", fun = "mean", position = position_dodge(1)) +
  geom_errorbar(stat = "summary", fun.data = mean_se,
                position = position_dodge(1), width = 0.2) +
  scale_y_continuous(breaks = seq(0, 1, 0.2), expand = c(0, 0)) +
  scale_fill_manual(values = c("math" = "#dc267f", "typing" = "#785ef0")) +
  coord_cartesian(ylim = c(0, 1)) +
  labs(x = "Cognitive Load", y = "Average Block Score", fill = "Task Instructions") +
  theme_classic()

number_graph


# Raw score per block -----------------------------------------------------

model_score <- aov(Block_Score ~ focus_direction * math_difficulty +
                     Error(ID / (focus_direction * math_difficulty)),
                   data = number_completed)
summary(model_score)
effectsize::eta_squared(model_score, partial = TRUE)

mathdiff_means <- number_completed %>%
  group_by(math_difficulty) %>%
  summarise(Means = mean(Block_Score), SD = sd(Block_Score))

focus_means <- number_completed %>%
  group_by(focus_direction) %>%
  summarise(Means = mean(Block_Score), SD = sd(Block_Score))

# 4 rows per participant, so nrow / 4 is the number of participants
int_means <- number_completed %>%
  group_by(math_difficulty, focus_direction) %>%
  summarise(Means = mean(Block_Score), SD = sd(Block_Score),
            SE = SD / sqrt(nrow(number_completed) / 4))

graph_data <- number_completed %>%
  mutate(
    math_difficulty = fct_recode(math_difficulty, "Low" = "easy", "High" = "hard"),
    focus_direction = fct_recode(focus_direction,
                                 "Math Focus" = "math",
                                 "Typing Task Focus" = "typing")
  )

score_graph <- ggplot(graph_data,
                      aes(x = math_difficulty, y = Block_Score, fill = focus_direction)) +
  geom_bar(stat = "summary", fun = "mean", position = position_dodge(1)) +
  geom_errorbar(stat = "summary", fun.data = mean_se,
                position = position_dodge(1), width = 0.2, color = "black") +
  scale_y_continuous(breaks = seq(0, 20, 5), expand = c(0, 0)) +
  scale_fill_manual(values = c(
    "Math Focus" = "#dc267f",
    "Typing Task Focus" = "#785ef0"
  )) +
  coord_cartesian(ylim = c(0, 20)) +
  labs(x = "Cognitive Load", y = "Mean Math Score", fill = "Task Instructions") +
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

score_graph
