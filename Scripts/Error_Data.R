source("Library.R")


# Data Analysis  ----------------------------------------------------------

Error_Data<- read_csv("Data/Math_error.csv")%>%
  mutate(block_number=as.factor(block_number),
         ID=as.factor(ID),
         focus_direction= as.factor(focus_direction),
         math_difficulty = as.factor(math_difficulty),
         condition = as.factor(condition),
         Experiment_Section= as.factor(Experiment_Section))

# pdf("raster_by_participant.pdf", width = 12, height = 6)
# 
# for (p in unique(Error_Data$ID)) {
#   plt <- Error_Data %>%
#     filter(ID == p) %>%
#     mutate(correct = factor(correct, levels = c(1, 0), labels = c("Correct", "Incorrect"))) %>%
#     ggplot(aes(x = keystroke_time_ms, y = Experiment_Section, color = correct)) +
#     geom_point(shape = "|", size = 5, alpha = 0.6) +
#     scale_color_manual(values = c("Correct" = "forestgreen", "Incorrect" = "red")) +
#     facet_wrap(~ block_number, ncol = 1) +
#     labs(x = "Time (ms)", y = NULL, color = NULL, title = paste("Participant", p)) +
#     theme_minimal()
#   print(plt)
# }
# 
# dev.off()

Key_intervals <- Error_Data %>%
  arrange(ID, Experiment_Section, block_number, keystroke_number) %>%
  group_by(ID, Experiment_Section, block_number) %>%
  mutate(
    interval  = keystroke_time_ms - lag(keystroke_time_ms),
    prev_seq  = lag(sequence_number),
    interval_type = case_when(
      # same correct sequence, keys 2 and 3
      sequence_number != "null" & sequence_number == prev_seq ~ "within",
      # first key of a correct sequence, directly after another correct sequence
      sequence_number != "null" & seq_position == 1 &
        prev_seq != "null" & prev_seq != sequence_number      ~ "between",
      # first key of a correct sequence, but an error attempt came just before
      sequence_number != "null" & seq_position == 1 &
        prev_seq == "null"                                     ~ "between_after_error",
      TRUE ~ NA_character_   # error keystrokes, first key of block
    )
  ) %>%
  ungroup() %>%
  filter(!is.na(interval_type))

#NOTE TO SELF 
# WITHIN (within-sequence interval)
#   The time between consecutive key presses inside a single correct
#   sequence (key 1 -> key 2, and key 2 -> key 3). The first key press of
#   each sequence has no within interval, because no earlier key in that
#   sequence comes before it. Values are averaged per participant per
#   condition.
#
# BETWEEN (between-sequence interval)
#   The time from the last key press of one correct sequence to the first
#   key press of the next correct sequence. Counted only when the two
#   correct sequences are back to back. If an incorrect attempt occurs
#   between them, that gap is excluded, so this measure reflects normal
#   transitions between sequences and not recovery from errors.
#
# The first key of each block is excluded.

# Math blocks only ---------------------------------------------------------

Math_Data <- Error_Data %>%
  filter(!condition %in% c("baseline", "post")) %>%
  droplevels()


# Error rate in math blocks ------------------------------------------------

# Proportion of keystrokes that were incorrect
Error_Rate_Math <- Math_Data%>%
  group_by(ID, focus_direction, math_difficulty) %>%
  summarise(Error_Rate = mean(correct == 0, na.rm = TRUE),
            n_errors   = sum(correct == 0, na.rm = TRUE),
            n_keys     = n(),
            .groups = "drop")

Error_Rate_Math%>%count(ID)%>%nrow()

erroraov <- aov(Error_Rate ~ focus_direction*math_difficulty + Error(ID/(focus_direction*math_difficulty)), 
                data = Error_Rate_Math)
summary(erroraov)

# Within-sequence key press time in math blocks ----------------------------

Interval_Within_Math <- Key_intervals %>%
  filter(interval_type == "within",
         !condition %in% c("baseline", "post")) %>%
  droplevels() %>%
  group_by(ID, focus_direction, math_difficulty) %>%
  summarise(Mean = mean(interval, na.rm = TRUE),
            SD   = sd(interval, na.rm = TRUE),
            n    = n(),
            .groups = "drop")

withinMath <- aov(Mean ~focus_direction * math_difficulty + Error(ID/(focus_direction*math_difficulty)), 
                  data = Interval_Within_Math)

summary(withinMath)


# Between correct sequences time 

Interval_Between_Math <- Key_intervals %>%
  filter(interval_type == "between",
         !condition %in% c("baseline", "post")) %>%
  droplevels() %>%
  group_by(ID, focus_direction, math_difficulty) %>%
  summarise(Mean = mean(interval, na.rm = TRUE),
            SD   = sd(interval, na.rm = TRUE),
            n    = n(),
            .groups = "drop")

betweenMath <- aov(Mean ~focus_direction * math_difficulty + Error(ID/(focus_direction*math_difficulty)), 
                  data = Interval_Between_Math)

summary(betweenMath)


# Graph function
make_ggplot <- function(data, x_var, y_var, fill_var, plot_title = "" ) {
  graph_data <- data %>%
    mutate(
      math_difficulty = fct_recode(math_difficulty, "Low" = "easy", "High" = "hard"),
      focus_direction = fct_recode(focus_direction,
                                   "Math Focus" = "math",
                                   "Typing Task Focus" = "typing")
    )
  
  ggplot(graph_data, aes(x = {{ x_var }}, y = {{ y_var }}, fill = {{ fill_var }})) +
    geom_bar(stat = "summary", fun = "mean",
             position = position_dodge(0.9), width = 0.9) +
    geom_errorbar(stat = "summary", fun.data = mean_se,
                  position = position_dodge(0.9), width = 0.2, color = "black") +
    scale_fill_manual(values = c(
      "Math Focus" = "#dc267f",
      "Typing Task Focus" = "#785ef0"
    )) +
    labs(title = plot_title)+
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
}

# Graph Call

Error_rate_Graph<- make_ggplot(Error_Rate_Math,  math_difficulty, Error_Rate, 
                               focus_direction, plot_title = "Error Rate in Math Block Keypresses")+
  coord_cartesian(ylim = c(0.00, .06))+
  scale_y_continuous(breaks = seq(0, .06, .01), expand = c(0, 0))+
  labs(x = "Math Difficulty", y = "Error Rate", fill = "Task Instructions")
Error_rate_Graph


WithinMathGraph<- make_ggplot(Interval_Within_Math, math_difficulty, Mean, 
                              focus_direction,plot_title = "Keypress RT Within Correct Sequences" )+
  coord_cartesian(ylim = c(0, 400))+
  scale_y_continuous(breaks = seq(0, 400, 50), expand = c(0, 0))+
  labs(x = "Math Difficulty", y = "Average keypress RT", fill = "Task Instructions")
WithinMathGraph

BetweenMathGraph<- make_ggplot(Interval_Between_Math, math_difficulty, Mean, 
                              focus_direction,plot_title = "Keypress RT between Correct Sequences" )+
  coord_cartesian(ylim = c(0, 700))+
  scale_y_continuous(breaks = seq(0, 700, 100), expand = c(0, 0))+
  labs(x = "Math Difficulty", y = "Average keypress RT", fill = "Task Instructions")
BetweenMathGraph

# All Blocks across time --------------------------------------------------

# Error rate across sections
Error_Rate_All <- Error_Data %>%
  group_by(ID, Experiment_Section) %>%
  summarise(Error_Rate = mean(correct == 0, na.rm = TRUE),
            n_errors   = sum(correct == 0, na.rm = TRUE),
            n_keys     = n(),
            .groups = "drop")

errorAll.aov <- anova_test(data = Error_Rate_All, dv = Error_Rate, wid = ID,
                           within = Experiment_Section, effect.size = "pes")
get_anova_table(errorAll.aov)

error_pair <- Error_Rate_All %>%
  pairwise_t_test(Error_Rate ~ Experiment_Section, paired = TRUE,
                  p.adjust.method = "holm")
error_pair


# Within-sequence key press time across sections CORRECT ONLY
Interval_Within <- Key_intervals %>%
  filter(interval_type == "within") %>%
  group_by(ID, Experiment_Section) %>%
  summarise(Mean = mean(interval, na.rm = TRUE),
            SD   = sd(interval, na.rm = TRUE),
            n    = n(),
            .groups = "drop")

within.aov <- anova_test(data = Interval_Within, dv = Mean, wid = ID,
                         within = Experiment_Section, effect.size = "pes")
get_anova_table(within.aov)

within_pair <- Interval_Within %>%
  pairwise_t_test(Mean ~ Experiment_Section, paired = TRUE,
                  p.adjust.method = "holm")
within_pair


# Between correct sequences time across sections
Interval_Between <- Key_intervals %>%
  filter(interval_type == "between") %>%
  group_by(ID, Experiment_Section) %>%
  summarise(Mean = mean(interval, na.rm = TRUE),
            SD   = sd(interval, na.rm = TRUE),
            n    = n(),
            .groups = "drop")

between.aov <- anova_test(data = Interval_Between, dv = Mean, wid = ID,
                          within = Experiment_Section, effect.size = "pes")
get_anova_table(between.aov)

between_pair <- Interval_Between %>%
  pairwise_t_test(Mean ~ Experiment_Section, paired = TRUE,
                  p.adjust.method = "holm")
between_pair


# Graph Build
make_ggplot_time <- function(data, x_var, y_var, fill_var, plot_title = "") {
  graph_data <- data %>%
    mutate(
      Experiment_Section = fct_recode(Experiment_Section,
                                      "Baseline"    = "Continuous_Typing_base",
                                      "Math Blocks" = "Math_DualTask",
                                      "Post"        = "Continuous_Typing_post"),
      Experiment_Section = fct_relevel(Experiment_Section,
                                       "Baseline", "Math Blocks", "Post")
    )
  
  ggplot(graph_data, aes(x = {{ x_var }}, y = {{ y_var }}, fill = {{ fill_var }})) +
    geom_bar(stat = "summary", fun = "mean",
             position = position_dodge(0.9), width = 0.9) +
    geom_errorbar(stat = "summary", fun.data = mean_se,
                  position = position_dodge(0.9), width = 0.2, color = "black") +
    scale_fill_manual(values = c(
      "Baseline"    = "#ffb000",
      "Math Blocks" = "#648fff",
      "Post"        = "#fe6100"
    )) +
    labs(title = plot_title) +
    theme_classic() +
    theme(
      legend.position = "none",
      text = element_text(size = 16, color = "black", family = "Arial"),
      plot.background = element_rect(fill = "white", color = NA),
      panel.background = element_rect(fill = "white", color = NA),
      axis.line = element_line(color = "black"),
      axis.ticks = element_line(color = "black"),
      axis.text = element_text(color = "black"),
      axis.title = element_text(color = "black"),

    )
}

# Graphs
ErrorTimeGraph<-make_ggplot_time(Error_Rate_All, Experiment_Section, 
                                 Error_Rate, Experiment_Section)+
  coord_cartesian(ylim = c(0, .05))+
  scale_y_continuous(breaks = seq(0, .05, .01), expand = c(0, 0))+
  labs(x = "Experiment Section", y = "Average Error Rate")
  

ErrorTimeGraph

KeyWithinTimeGraph<-make_ggplot_time(Interval_Within, Experiment_Section, 
                                 Mean, Experiment_Section, 
                                 plot_title = "RT of Keypresses Within Correct Sequences")+
  coord_cartesian(ylim = c(0, 400))+
  scale_y_continuous(breaks = seq(0, 400, 50), expand = c(0, 0))+
  labs(x = "Experiment Section", y = "Average Keypress RT")


KeyWithinTimeGraph

KeyBetweenTimeGraph<-make_ggplot_time(Interval_Between, Experiment_Section, 
                                     Mean, Experiment_Section, 
                                     plot_title = "RT of Keypresses Between Correct Sequences")+
  coord_cartesian(ylim = c(0, 700))+
  scale_y_continuous(breaks = seq(0, 700, 100), expand = c(0, 0))+
  labs(x = "Experiment Section", y = "Average Keypress RT")


KeyBetweenTimeGraph
