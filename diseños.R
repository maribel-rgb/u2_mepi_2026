library(agricolae)

# ============================================================
# FACTORES
# ============================================================
A <- c("N100", "N200", "N300")        # Factor A: Nitrógeno (kg/ha)
B <- c("lupuna", "cedro", "caoba")    # Factor B: Especie forestal

# 9 combinaciones de tratamientos (3 × 3)
trt <- as.vector(outer(A, B, paste, sep = "_"))

# ============================================================
# DISEÑO 1: CUADRADO LATINO (LSD) – 6 réplicas
# ============================================================
set.seed(7043)
lsd <- design.lsd(trt = trt, r = 6, serie = 2)

cat("============================================\n")
cat("  CUADRADO LATINO FACTORIAL – 6 réplicas   \n")
cat("============================================\n")
cat(sprintf("  Tratamientos : %d (3 niveles A × 3 especies)\n", length(trt)))
cat(sprintf("  Cuadrado     : %d × %d\n", length(trt), length(trt)))
cat(sprintf("  Réplicas     : 6 cuadrados latinos\n"))
cat(sprintf("  Total UE     : %d parcelas\n\n", length(trt)^2 * 6))

# Libro de campo LSD (réplica 1: filas 1–9)
cat("Libro de campo – Cuadrado Latino (réplica 1):\n")
lsd$book[lsd$book$row %in% 1:9, ]

# ============================================================
# DISEÑO 2: DCA FACTORIAL – 6 réplicas
# ============================================================
set.seed(7043)
dca <- design.ab(trt = c(3, 3), r = 6, design = "crd", serie = 2)

# Etiquetar factores
libro_dca <- dca$book
libro_dca$A <- factor(libro_dca$A, levels = 1:3,
                      labels = c("100 kg/ha", "200 kg/ha", "300 kg/ha"))
libro_dca$B <- factor(libro_dca$B, levels = 1:3,
                      labels = c("lupuna", "cedro", "caoba"))
names(libro_dca)[names(libro_dca) == "A"] <- "Nitrogeno"
names(libro_dca)[names(libro_dca) == "B"] <- "Especie"

cat("============================================\n")
cat("    DCA FACTORIAL – 6 réplicas             \n")
cat("============================================\n")
cat(sprintf("  Tratamientos : 9 (3 × 3)\n"))
cat(sprintf("  Réplicas     : 6 por tratamiento\n"))
cat(sprintf("  Total UE     : %d parcelas\n\n", nrow(libro_dca)))

cat("Libro de campo – DCA:\n")
libro_dca

cat("\nBalance (réplicas por combinación):\n")
table(Nitrogeno = libro_dca$Nitrogeno, Especie = libro_dca$Especie)
