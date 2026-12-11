my_red <- "#E13242"
my_orange <- "#F67E14"
my_yellow <- "#FDE724"
my_green <- "#49C26D"
my_teal <- "#1EA187"
my_blue <- "#37659D"
my_purple <- "#47337E"

scale_sex <- scale_color_manual(
  name = "Sex",
  values = c("Female" = my_red, "Male" = my_blue),
  aesthetics = c("color", "fill"),
)

colors_dx_2 <- c("FALSE" = my_green, "TRUE" = my_red)
color_scale_dx_2 <- scale_color_manual(values = colors_dx_2)
fill_scale_dx_2 <- scale_fill_manual(values = colors_dx_2)

colors_dx_3 <- c("TD" = my_green, "PS" = my_red, "OP" = my_yellow)
color_scale_dx_3 <- scale_color_manual(values = colors_dx_3)
fill_scale_dx_3 <- scale_fill_manual(values = colors_dx_3)

colors_dx_4 <- c(
  "TD" = my_green,
  "PSY" = my_red,
  "PS" = my_orange,
  "OP" = my_yellow
)
color_scale_dx_4 <- scale_color_manual(values = colors_dx_4)
fill_scale_dx_4 <- scale_fill_manual(values = colors_dx_4)

scale_group <- function(theme = c("light", "dark")) {
  theme <- match.arg(theme)

  ggplot2::scale_color_manual(
    values = c(
      "g1v1" = switch(
        EXPR = theme,
        light = viridis::viridis(4)[1],
        dark = viridis::plasma(5)[2]
      ),
      "g1v3" = switch(
        EXPR = theme,
        light = viridis::viridis(4)[2],
        dark = viridis::plasma(5)[3]
      ),
      "g3v1" = switch(
        EXPR = theme,
        light = viridis::viridis(4)[3],
        dark = viridis::plasma(5)[4]
      ),
      "g3v3" = switch(
        EXPR = theme,
        light = viridis::viridis(4)[4],
        dark = viridis::plasma(5)[5]
      )
    ),
    aesthetics = c("color", "fill"),
    na.value = switch(EXPR = theme, light = "grey35", dark = "grey65")
  )
}

theme_dark <- theme(
  text = element_text(color = "#FFFFFF"),
  plot.background = element_rect(fill = "#222222", color = NA),
  panel.background = element_rect(fill = "#222222", color = NA),
  panel.border = element_rect(fill = NA, color = "#444444"),
  panel.grid.major = element_line(color = "#444444"),
  panel.grid.minor = element_line(color = "#303030"),
  axis.text = element_text(color = "#ADB5BD"),
  axis.ticks = element_line(color = "#888888"),
  legend.background = element_rect(fill = "#222222", color = NA),
  legend.key = element_rect(fill = "#222222", color = NA),
  strip.background = element_rect(fill = "#303030", color = "#444444"),
  strip.text = element_text(color = "#FFFFFF"),
  geom = element_geom(ink = "white")
)

old_par <- par(
  bg = "#222222",
  fg = "white",
  col = "white",
  col.axis = "white",
  col.lab = "white",
  col.main = "white",
  col.sub = "white"
)
