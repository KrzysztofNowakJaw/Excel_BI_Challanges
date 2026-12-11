#https://onedrive.live.com/:x:/g/personal/E11B26EEAACB7947/IQA7OBdsjBC5Rb0Cgrcr2YDnAd-Z5q74CBWFzDgp2s3YhJE?resid=E11B26EEAACB7947!s6c17383b108c45b9bd0282b72bd980e7&ithint=file%2Cxlsx&e=L2PXf8&migratedtospo=true&redeem=aHR0cHM6Ly8xZHJ2Lm1zL3gvYy9lMTFiMjZlZWFhY2I3OTQ3L0lRQTdPQmRzakJDNVJiMENncmNyMllEbkFkLVo1cTc0Q0JXRnpEZ3AyczNZaEpFP2U9TDJQWGY4

library(tidyverse)

df <- read_excel(
  "Excel_Challenge_1128 - Consolidated Shipping.xlsx",
  sheet = "Sheet1",
  range = "A2:B21"
) |>
  janitor::clean_names()


Answer <- df |>
  mutate(
    Order = str_extract(package_contents, 'ORD\\d*'),
    Items = str_remove(package_contents, 'ORD\\d*:')
  ) |>
  select(-package_contents) |>
  separate_longer_delim(Items, delim = ",") |>
  mutate(
    Letter = str_extract(Items, "[A-Z]"),
    Value = str_extract(Items, "\\d+") |> as.numeric()
  ) |>
  summarise(Result = sum(Value), .by = c(Order, Letter)) |>
  mutate(Total = sum(Result), .by = c(Order)) |>
  reframe(
    Content = paste(Letter, as.character(Result), sep = ""),
    .by = c(Order, Total)
  ) |>
  arrange(Order, Content) |>
  summarise(Content = paste(Content, collapse = ", "), .by = c(Order, Total))
