source("Library.r")


# Combine raw CSVs --------------------------------------------------------
# Only needs to run once; the combined file is saved to Data/.

# raw_dir <- "path/to/26EG15/26EG15_CSV"
#
# raw_data <- list.files(raw_dir, pattern = "\\.csv$", full.names = TRUE) %>%
#   lapply(read_csv, col_types = cols(.default = col_character())) %>%
#   bind_rows() %>%
#   type_convert()
#
# write_csv(raw_data, "Data/Raw_Full_Data.csv")

raw_data <- read_csv("Data/Raw_Full_Data.csv")
raw_data %>% distinct(ID) %>% nrow()


# Exclusions --------------------------------------------------------------

math_answers <- read_csv("Data/Math_Data_Graded.csv")

# Each participant should have 4 math blocks and 4 typing blocks
math_answers %>%
  distinct(ID, block_number) %>%
  count(ID) %>%
  filter(n != 4)

typing_block_check <- raw_data %>%
  filter(Experiment_Section == "Math_DualTask", !is.na(validSequence)) %>%
  distinct(ID, block_number, Experiment_Section, sequence_count, validSequence) %>%
  count(ID) %>%
  filter(n != 4)

# Flagged during grading
exclude_math <- math_answers %>%
  filter(Participant_Answer == "EXCLUDE_PARTICIPANT") %>%
  distinct(ID)

total_exclude <- full_join(exclude_math, typing_block_check, by = "ID") %>%
  distinct(ID)

drop_excluded <- function(df) {
  df %>% filter(!ID %in% total_exclude$ID)
}

raw_data %>% drop_excluded() %>% distinct(ID) %>% nrow()


# Graded math answers -----------------------------------------------------

math_answers_clean <- drop_excluded(math_answers)
write_csv(math_answers_clean, "Data/Math_Data_Graded_Clean.csv")


# Demographics ------------------------------------------------------------

demo <- raw_data %>%
  distinct(ID, gender, age, feedback) %>%
  drop_excluded()

write_csv(demo, "Data/Demographics.csv")

mean_demo <- demo %>%
  summarise(Mean = mean(age), n = n())

gender_demo <- demo %>%
  count(gender)


# Baseline and post typing ------------------------------------------------

continuous_typing <- raw_data %>%
  filter(Experiment_Section %in% c("Continuous_Typing_base", "Continuous_Typing_post")) %>%
  distinct(ID, Experiment_Section, sequence_count) %>%
  drop_excluded()

write_csv(continuous_typing, "Data/Continuous_Typing_Data.csv")


# Dual-task typing scores -------------------------------------------------

math_typing <- raw_data %>%
  filter(Experiment_Section == "Math_DualTask", !is.na(validSequence)) %>%
  distinct(ID, condition, block_number, focus_direction, math_difficulty,
           Experiment_Section, sequence_count, validSequence) %>%
  drop_excluded()

write_csv(math_typing, "Data/Math_Typing_Data.csv")


# Dual-task typing RTs ----------------------------------------------------

math_typing_rt <- raw_data %>%
  filter(Experiment_Section == "Math_DualTask") %>%
  select(ID, condition, block_number, focus_direction, math_difficulty,
         Experiment_Section, sequence_rt, sequence_number) %>%
  drop_excluded()

write_csv(math_typing_rt, "Data/Math_Typing_Data_RT.csv")


# Cognitive load ratings --------------------------------------------------

cog_load <- raw_data %>%
  filter(Experiment_Section == "cognitive_load_Rating") %>%
  distinct(ID, condition, block_number, focus_direction, math_difficulty,
           Experiment_Section, cognitive_load) %>%
  drop_excluded() %>%
  mutate(
    ID = as.factor(ID),
    focus_direction = as.factor(focus_direction),
    math_difficulty = as.factor(math_difficulty)
  )

write_csv(cog_load, "Data/Cog_Load.csv")


# Keystroke errors --------------------------------------------------------

math_type_error <- raw_data %>%
  select(ID, condition, block_number, sequence_number, focus_direction,
         math_difficulty, Experiment_Section, keystroke_number, seq_position,
         keystroke_time_ms, correct) %>%
  filter(
    Experiment_Section %in% c("Math_DualTask", "Continuous_Typing_base", "Continuous_Typing_post"),
    !is.na(keystroke_number)
  ) %>%
  # Post-test is treated as block 5
  mutate(block_number = if_else(Experiment_Section == "Continuous_Typing_post", 5, block_number)) %>%
  drop_excluded()

write_csv(math_type_error, "Data/Math_error.csv")


# Math problems for grading -----------------------------------------------
# Run once to create the grading sheet; each participant is assigned to one
# of four graders.

# math_problems <- raw_data %>%
#   filter(Experiment_Section == "Math_Problems_Displayed") %>%
#   distinct(ID, condition, focus_direction, math_difficulty, Experiment_Section,
#            block_number, math_problem_order, math_problem_text,
#            math_problem_answer) %>%
#   mutate(Participant_Answer = "", Number_Attempted = "") %>%
#   filter(!ID %in% typing_block_check$ID) %>%
#   mutate(
#     grader = (match(ID, unique(ID)) - 1) %% 4 + 1,
#     grader = recode_factor(as_factor(grader),
#                            "1" = "He", "2" = "Mi", "3" = "Au", "4" = "Pr")
#   )
#
# math_problems %>%
#   distinct(ID, grader) %>%
#   count(grader)
#
# write_csv(math_problems, "Data/Math_Problems_data.csv")