# Terraform Labs

> Laboratorios de Terraform para practicar fundamentos de infraestructura como código (IaC).
> *Hands-on Terraform labs covering IaC fundamentals.*

## Lab 1 – Providers, variables y outputs

Carpeta: [`lab1-basic-providers/mi-primer-terraform`](lab1-basic-providers/mi-primer-terraform)

Usa los providers `local` y `random`, así que **no crea recursos en la nube ni genera costos**. Practica:

- Bloque `terraform` con versiones fijas de providers.
- Recursos `random_id` y `local_file`.
- Variables con tipos (`string`, `list(string)`) y valores por defecto.
- `jsonencode`, heredoc y expresiones `for` para generar archivos.
- Outputs y grafo de dependencias (`terraform graph`).

![Grafo de dependencias](lab1-basic-providers/mi-primer-terraform/infrastructure-graph.png)

## Cómo ejecutarlo

```bash
cd lab1-basic-providers/mi-primer-terraform
terraform init
terraform plan -out=plan.tfplan
terraform apply plan.tfplan
terraform output
terraform destroy
```

Las variables tienen valores por defecto; se pueden cambiar con `-var`, por ejemplo:
`-var 'nombre_proyecto=MiProyecto'`.

## Buenas prácticas aplicadas

- `.gitignore` que excluye estado (`*.tfstate`), `.terraform/` y archivos `*.tfvars`, que pueden contener secretos.
- Se revisa el `plan` guardado antes de aplicar, en vez de `apply -auto-approve`.

## Próximos labs

La infraestructura en AWS (S3, CloudFront, IAM) se trabaja en el proyecto de portafolio, con estado remoto y despliegue por CI/CD.
