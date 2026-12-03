#
# This is a Plumber API. You can run the API by clicking
# the 'Run API' button above.
#
# Find out more about building APIs with Plumber here:
#
#    https://www.rplumber.io/
#

library(plumber)
library(tidyverse)
library(tidymodels)

#* @apiTitle Student Dropout Risk API
#* @apiDescription Identifies students at risk of dropout based on behavior and academic predictors.

# Load data
student_risk <- read.csv("../student_dropout_risk_2026.csv")

# Load model
rf_model <- readRDS("../final_rf_model.rds")

# Default values
default_age <- round(mean(student_risk$age))
default_weekly_work_hours <- round(mean(student_risk$weekly_work_hours))
default_semester <- round(mean(student_risk$semester))
default_admission_grade <- mean(student_risk$admission_grade)

default_previous_qualification_grade <-
  mean(student_risk$previous_qualification_grade)

default_units_enrolled <- round(mean(student_risk$units_enrolled))
default_units_passed <- round(mean(student_risk$units_passed))
default_units_failed <- round(mean(student_risk$units_failed))

default_gpa_semester_1 <- mean(student_risk$gpa_semester_1)
default_gpa_semester_2 <- mean(student_risk$gpa_semester_2)

default_attendance_rate <- mean(student_risk$attendance_rate)

default_assignments_submitted_rate <-
  mean(student_risk$assignments_submitted_rate)

default_library_visits_per_month <-
  round(mean(student_risk$library_visits_per_month))

default_lms_logins_per_week <-
  mean(student_risk$lms_logins_per_week)

default_missed_deadlines <-
  round(mean(student_risk$missed_deadlines))

default_stress_level <- round(mean(student_risk$stress_level))
default_satisfaction_score <- round(mean(student_risk$satisfaction_score))
default_commute_time_mins <- round(mean(student_risk$commute_time_mins))
default_sleep_hours <- mean(student_risk$sleep_hours)

#* API Information
#* @get /info
function() {
  
  list(
    message =
      "Caroline Hutchings - GitHub Pages: https://c-hutchings-norco.github.io/ST558-FinalProject/"
  )
  
}

#* Predict student dropout risk
#* @get /pred
function(
    age = default_age,
    gender = "Female",
    nationality = "USA",
    first_generation = "No",
    disability_status = "No",
    family_income_level = "Middle",
    scholarship_holder = "Yes",
    tuition_up_to_date = "Yes",
    part_time_job = "No",
    weekly_work_hours = default_weekly_work_hours,
    course_type = "STEM",
    study_mode = "Full-time",
    semester = default_semester,
    international_student = "No",
    admission_grade = default_admission_grade,
    previous_qualification_grade =
      default_previous_qualification_grade,
    units_enrolled = default_units_enrolled,
    units_passed = default_units_passed,
    units_failed = default_units_failed,
    gpa_semester_1 = default_gpa_semester_1,
    gpa_semester_2 = default_gpa_semester_2,
    attendance_rate = default_attendance_rate,
    assignments_submitted_rate =
      default_assignments_submitted_rate,
    library_visits_per_month =
      default_library_visits_per_month,
    lms_logins_per_week =
      default_lms_logins_per_week,
    extracurricular_activities = "Yes",
    missed_deadlines = default_missed_deadlines,
    stress_level = default_stress_level,
    mental_health_support = "No",
    satisfaction_score = default_satisfaction_score,
    commute_time_mins = default_commute_time_mins,
    sleep_hours = default_sleep_hours
) {
  
  new_student <- tibble(
    age = as.integer(age),
    gender = factor(gender),
    nationality = factor(nationality),
    first_generation = factor(first_generation),
    disability_status = factor(disability_status),
    family_income_level = factor(family_income_level),
    scholarship_holder = factor(scholarship_holder),
    tuition_up_to_date = factor(tuition_up_to_date),
    part_time_job = factor(part_time_job),
    weekly_work_hours = as.integer(weekly_work_hours),
    course_type = factor(course_type),
    study_mode = factor(study_mode),
    semester = as.integer(semester),
    international_student = factor(international_student),
    admission_grade = as.numeric(admission_grade),
    previous_qualification_grade =
      as.numeric(previous_qualification_grade),
    units_enrolled = as.integer(units_enrolled),
    units_passed = as.integer(units_passed),
    units_failed = as.integer(units_failed),
    gpa_semester_1 = as.numeric(gpa_semester_1),
    gpa_semester_2 = as.numeric(gpa_semester_2),
    attendance_rate = as.numeric(attendance_rate),
    assignments_submitted_rate =
      as.numeric(assignments_submitted_rate),
    library_visits_per_month =
      as.integer(library_visits_per_month),
    lms_logins_per_week =
      as.numeric(lms_logins_per_week),
    extracurricular_activities =
      factor(extracurricular_activities),
    missed_deadlines = as.integer(missed_deadlines),
    stress_level = as.integer(stress_level),
    mental_health_support =
      factor(mental_health_support),
    satisfaction_score =
      as.integer(satisfaction_score),
    commute_time_mins =
      as.integer(commute_time_mins),
    sleep_hours =
      as.numeric(sleep_hours)
  )
  
  prediction <- predict(
    rf_model,
    new_data = new_student
  )
  
  list(
    prediction = prediction$.pred_class
  )
  
}

#* @plumber
function(pr) {
  pr %>%
    pr_set_serializer(serializer_unboxed_json())
}

#URL for dropout=Yes prediction: http://127.0.0.1:24866/pred?age=22&gender=Male&nationality=USA&first_generation=Yes&disability_status=No&family_income_level=Middle&scholarship_holder=Yes&tuition_up_to_date=Yes&part_time_job=No&weekly_work_hours=9&course_type=STEM&study_mode=Full-time&semester=4&international_student=No&admission_grade=133.1456&previous_qualification_grade=139.4435&units_enrolled=13&units_passed=10&units_failed=5&gpa_semester_1=2.1&gpa_semester_2=1.5&attendance_rate=65&assignments_submitted_rate=71.4253&library_visits_per_month=4&lms_logins_per_week=7.2723&extracurricular_activities=Yes&missed_deadlines=6&stress_level=8&mental_health_support=No&satisfaction_score=6&commute_time_mins=23&sleep_hours=6.5565

#URL for dropout =No prediction: http://127.0.0.1:24866/pred?age=30&gender=Female&nationality=USA&first_generation=Yes&disability_status=No&family_income_level=High&scholarship_holder=Yes&tuition_up_to_date=Yes&part_time_job=No&weekly_work_hours=9&course_type=STEM&study_mode=Full-time&semester=4&international_student=No&admission_grade=133.1456&previous_qualification_grade=139.4435&units_enrolled=13&units_passed=10&units_failed=0&gpa_semester_1=3.8&gpa_semester_2=3.6&attendance_rate=65&assignments_submitted_rate=71.4253&library_visits_per_month=4&lms_logins_per_week=7.2723&extracurricular_activities=Yes&missed_deadlines=1&stress_level=8&mental_health_support=No&satisfaction_score=6&commute_time_mins=23&sleep_hours=6.5565

#URL for dropout=No prediction: http://127.0.0.1:24866/pred?age=19&gender=Female&nationality=USA&first_generation=No&disability_status=Yes&family_income_level=Low&scholarship_holder=Yes&tuition_up_to_date=Yes&part_time_job=No&weekly_work_hours=9&course_type=STEM&study_mode=Full-time&semester=4&international_student=No&admission_grade=133.1456&previous_qualification_grade=139.4435&units_enrolled=13&units_passed=10&units_failed=0&gpa_semester_1=2.8&gpa_semester_2=3.0&attendance_rate=5&assignments_submitted_rate=71.4253&library_visits_per_month=4&lms_logins_per_week=7.2723&extracurricular_activities=Yes&missed_deadlines=1&stress_level=3&mental_health_support=No&satisfaction_score=6&commute_time_mins=45&sleep_hours=8