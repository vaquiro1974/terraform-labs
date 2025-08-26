# variables.tf
# Este archivo define los "parámetros" que pueden cambiar

variable "mi_nombre" {
    description = "Tu nombre (aparecerá en los archivos generados)"
    type        = string
    default     = "Estudiante-Vaquiro" # Cambia esto por tu nombre
}

variable "nombre_proyecto" {
    description = "nombre del proyecto que se está creando"
    type        = string
    default     = "mi_primer_proyecto_terraform"
}

variable "lenguajes_favoritos" {
    description = "Lista de tus lenguajes de programación favoritos"
    type        = list(string)
    default     = ["Python", "JavaScript", "Go", "Rust"] # Cambia esto por tus lenguajes favoritos
}