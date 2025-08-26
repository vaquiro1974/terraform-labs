# outputs.tf
# Este archivo define QUÉ información queremos ver al final

output "felicitaciones" {
  description = "¡Mensaje de felicitaciones!"
  value       = "¡Acabas de ejecutar tu primer código Terraform!"
}

output "archivos_creados" {
  description = "Lista de archivos que Terraform creó"
  value = [
    local_file.config_proyecto.filename,
    local_file.readme.filename,
    local_file.directorio_outputs.filename
  ]
}

output "proyecto_info" {
  description = "Información básica del proyecto"
  value = {
    id              = random_id.proyecto_id.hex
    nombre          = var.nombre_proyecto
    creado_por      = var.mi_nombre
    archivos_total  = 3
  }
}

output "estadisticas" {
  description = "Estadísticas de tu aprendizaje"
  value = {
    conceptos_aprendidos = [
      "Infrastructure as Code",
      "HCL Syntax", 
      "Terraform Resources",
      "Variables",
      "Outputs",
      "Providers"
    ]
    nivel_actual = "Principiante Exitoso"
    siguiente_paso = "Aprender sobre módulos y providers cloud"
  }
}