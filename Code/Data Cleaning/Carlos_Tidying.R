# CIR Northfield Public School Data Tidying Script #

# Load in Libraries

library(tidyverse)
library(readxl)
options(scipen = 999)
# Import data sets ----
## Attendance Data Sets ----

### Elementary schools ----
att_bw <- read_csv(file = "Data/Attendance/attendance_BW.csv")
att_gvp <- read_csv(file = "Data/Attendance/attendance_GVP.csv")
att_sc <- read_csv(file = "Data/Attendance/attendance_SC.csv")

### Middleschool ----
att_nms <- read_csv(file = "Data/Attendance/attendance_NMS.csv")

### Highschool ----
att_nhs <- read_csv(file = "Data/Attendance/attendance_NHS.csv")

### Attendance Rate from 2021 to 2025 ----

att_rate <- read_xlsx("Data/Attendance/att_rate_21-25.xlsx", skip = 1)

# fixing column names so that they're easier to work with. 
att_rate <- rename_with(att_rate, ~ tolower(gsub(" ", "_", .x, fixed = TRUE))) %>%  
  rename(
    c(att_rate_2021 = attendance_rate...10,
      att_rate_2022 = `attendance_rate...11`,
      att_rate_2023 = `attendance_rate...12`,
      att_rate_2024 = `attendance_rate...13`,
      att_rate_2025 = `attendance_rate...14`
      )
    )

# Read in ID data key
id_match <- read_csv("Data/ID_Matches.csv")


