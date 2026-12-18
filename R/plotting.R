my_red <- "#E13242"
my_orange <- "#F67E14"
my_yellow <- "#FDE724"
my_green <- "#49C26D"
my_teal <- "#1EA187"
my_blue <- "#37659D"
my_purple <- "#47337E"

scale_group <- ggplot2::scale_color_manual(
  values = c(
    "g1v1" = my_red, "g1v3" = my_orange, "g3v1" = my_purple, "g3v3" = my_green
  ),
  aesthetics = c("color", "fill")
)

scale_dx_2 <- ggplot2::scale_color_manual(
  name = "Status",
  values = c("FALSE" = my_green, "TRUE" = my_red),
  aesthetics = c("color", "fill")
)

scale_dx_3 <- ggplot2::scale_color_manual(
  values = c("TD" = my_green, "PS" = my_red, "OP" = my_yellow),
  aesthetics = c("color", "fill")
)

scale_dx_4 <- ggplot2::scale_color_manual(
  values = c(
    "TD" = my_green, "PSY" = my_red, "PS" = my_orange, "OP" = my_yellow
  ),
  aesthetics = c("color", "fill")
)

scale_sex <- ggplot2::scale_color_manual(
  name = "Sex",
  values = c("Female" = my_red, "Male" = my_blue),
  aesthetics = c("color", "fill")
)
