library(tidyverse)

ruta_csv <- if (file.exists("data/WA_Fn-UseC_-Telco-Customer-Churn.csv")) {
  "data/WA_Fn-UseC_-Telco-Customer-Churn.csv"
} else {
  file.choose()
}
telco <- read.csv(ruta_csv, stringsAsFactors = FALSE)

telco_clean <- telco %>%
  mutate(
    TotalCharges = suppressWarnings(as.numeric(TotalCharges)),
    Churn = factor(Churn, levels = c("No", "Yes")),
    Contract = factor(Contract, levels = c("Month-to-month", "One year", "Two year"))
  ) %>%
  distinct() %>%
  filter(!is.na(TotalCharges))

p1 <- telco_clean %>%
  group_by(Contract, Churn) %>%
  summarise(n = n(), .groups = "drop") %>%
  group_by(Contract) %>%
  mutate(pct = n / sum(n) * 100) %>%
  ggplot(aes(x = Contract, y = pct, fill = Churn)) +
  geom_col(position = "stack") +
  geom_text(aes(label = paste0(round(pct, 1), "%")),
            position = position_stack(vjust = 0.5), color = "white", fontface = "bold") +
  labs(title = "Churn por tipo de contrato", x = "Contrato", y = "Porcentaje (%)", caption = "Fuente: IBM Telco (Kaggle)") +
  theme_minimal()

p2 <- ggplot(telco_clean, aes(x = Churn, y = MonthlyCharges, fill = Churn)) +
  geom_boxplot(alpha = 0.8) +
  labs(title = "Cargos mensuales segun Churn", x = "Cancelo?", y = "USD/mes", caption = "Fuente: IBM Telco (Kaggle)") +
  theme_minimal() + theme(legend.position = "none")

p3 <- ggplot(telco_clean, aes(x = tenure, y = TotalCharges, color = Churn)) +
  geom_point(alpha = 0.35, size = 1.3) +
  geom_smooth(method = "lm", se = FALSE, linetype = "dashed") +
  labs(title = "Antiguedad vs Cargos totales", x = "Meses", y = "USD totales", caption = "Fuente: IBM Telco (Kaggle)") +
  theme_minimal()

ggsave("outputs/grafico1_churn_contrato.png", p1, width = 7, height = 4.5, dpi = 150, create.dir = TRUE)
ggsave("outputs/grafico2_cargos_churn.png", p2, width = 7, height = 4.5, dpi = 150, create.dir = TRUE)
ggsave("outputs/grafico3_tenure_total.png", p3, width = 7, height = 4.5, dpi = 150, create.dir = TRUE)

list.files("outputs")

