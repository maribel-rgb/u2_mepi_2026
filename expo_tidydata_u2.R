
library(googlesheets4)

url <- "https://docs.google.com/spreadsheets/d/15x-hrODQgPY1b2qL0YadYLOTZEA5GU9OAx0VkCWv5h8/edit?gid=342099482#gid=342099482"

gs <- as_sheets_id(url)
dt <- range_read(ss = gs, sheet = "dt")

View(dt)









