# main.tf
# Este es el archivo principal donde defines QUÉ crear

# BLOQUE TERRAFORM - Configuración global

terraform {
   required_version = ">= 1.0" # Versión mínima de Terraform

    required_providers {
        # Usamos proveedores que NO cuestan dinero
        local = {
            source  = "hashicorp/local"
            version = "~> 2.4"
        }
    random = {
        source  = "hashicorp/random"
        version = "~> 3.5"
        }
    }      
}

#RECURSOS 1- Generar un ID único para tu proyecto

resource "random_id" "proyecto_id" {
    byte_length = 8 # Generará un ID de 16 caracteres hexadecimales
}

# RECURSO 2: Crear un archivo de configuración en formato JSON

resource "local_file" "config_proyecto" {
    filename = "./outputs/config-proyecto.json" # Nombre del archivo basado en el nombre del proyecto

    # Creamos un JSON con toda la información del proyecto
    content = jsonencode({
        proyecto_id       = random_id.proyecto_id.hex
        nombre_proyecto  = var.nombre_proyecto
        creado_por       = var.mi_nombre
        fecha_creacion   = timestamp()
        lenguajes = var.lenguajes_favoritos
        terraform_info = {
            version = "mi-primera-vez"
            estado = "aprendiendo"
        }
    })

    file_permission = "0644" # Permisos del archivo

}

# RECURSO 3: Crear un README.md personalizado
resource "local_file" "readme" {
    filename = "./outputs/README.md" # Nombre del archivo README

    # Contenido del README con formato Markdown
    content = <<-EOF
# 🚀 ${var.nombre_proyecto}

**ID del Proyecto**: `${random_id.proyecto_id.hex}`  
**Creado por**: ${var.mi_nombre}  
**Fecha de Creación**: ${timestamp()}

## 📋 Descripción

¡Este es mi primer proyecto con Terraform! 🎉

He logrado:
- ✅ Entender qué es Infrastructure as Code (IaC)
- ✅ Aprender la sintaxis básica de HCL
- ✅ Crear recursos con Terraform
- ✅ Usar variables para hacer código reutilizable
- ✅ Generar outputs útiles

## 💻 Mis Lenguajes Favoritos

${join("\n", [for lenguaje in var.lenguajes_favoritos : "- ${lenguaje}"])}

## 🏗️ Arquitectura del Proyecto

Este proyecto usa:
- **Provider Local**: Para crear archivos en mi computadora
- **Provider Random**: Para generar IDs únicos
- **Variables**: Para hacer el código reutilizable
- **Outputs**: Para extraer información importante

## 🎓 Lo Que Aprendí

1. **Infrastructure as Code**: Definir infraestructura con código
2. **HCL**: El lenguaje de HashiCorp para Terraform
3. **Recursos**: Los componentes que Terraform gestiona
4. **Variables**: Parámetros que hacen el código flexible
5. **Outputs**: Información que extraemos después de crear recursos

---
*Generado automáticamente por Terraform* ⚡
EOF

  file_permission = "0644"
}
# RECURSO 4: Crear el directorio de outputs (si no existe)
resource "local_file" "directorio_outputs" {
    filename = "./outputs/.gitkeep" # Archivo vacío para asegurar que el directorio exista
    content  = "# Este archivo mantiene el directorio en Git\n" # Este archivo mantiene el directorio en Git\n"" # Contenido vacío
    file_permission = "0644"
}