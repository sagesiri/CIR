library(tidyverse)
library(readr)
AttendanceRate <- read_csv("Data/AttendanceRate.csv")


AttendanceRate %>% 
  pivot_longer(cols = Attendance_2021:Attendance_2025,
               names_to = "Year",
               values_to = "Attendance") %>% 
  mutate(Year = str_extract(Attendance, "\\d+"))

# Create attendance rate data by year 
att_rate <- AttendanceRate %>% 
  group_by(student_number) %>% 
  pivot_longer(cols = Attendance_2021:Attendance_2025,
               names_to = "Year",
               values_to = "Attendance") %>% 
  mutate(Year = str_extract(Year, "\\d+"))

#  Unique student number by year
att_rate %>% 
  count(student_number, Year) %>% 
  arrange(desc(n)) %>% 
  filter(n > 1)
