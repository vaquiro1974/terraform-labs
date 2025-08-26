# Terraform Labs

Colección de laboratorios Terraform para practicar IaC.

## Cómo ejecutar un lab
```bash
cd lab1-basic-providers
terraform init
terraform plan -var 'nombre_proyecto=MiProyecto' -var 'mi_nombre=Tu Nombre' -var 'lenguajes_favoritos=["Python","Go","Bash"]'
terraform apply -auto-approve -var 'nombre_proyecto=MiProyecto' -var 'mi_nombre=Tu Nombre' -var 'lenguajes_favoritos=["Python","Go","Bash"]'
terraform output
