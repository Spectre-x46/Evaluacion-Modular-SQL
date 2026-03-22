# 🐾 Evaluación Final Módulo 3 - Clínica Veterinaria

[cite_start]Este repositorio contiene mi proyecto final para el Módulo 3 de la IT Academy de KIBERNUM[cite: 19, 20]. [cite_start]El objetivo principal fue diseñar una base de datos relacional para una clínica veterinaria, aplicando integridad referencial, consultas avanzadas y gestión de transacciones[cite: 5, 8].

## 📝 Descripción del Proyecto
[cite_start]Como parte de mi aprendizaje, desarrollé una base de datos llamada `clinica_veterinaria` [cite: 25] que gestiona cuatro áreas principales:
* [cite_start]**Dueños**: Información de contacto de los clientes[cite: 28].
* [cite_start]**Mascotas**: Registro de pacientes (perros, gatos, etc.) vinculados a un dueño[cite: 33].
* [cite_start]**Profesionales**: Equipo médico y sus especialidades[cite: 45].
* [cite_start]**Atenciones**: Historial de consultas médicas realizadas[cite: 38].

## 🛠️ Tecnologías Utilizadas
* **Motor de Base de Datos**: PostgreSQL.
* **Lenguaje**: SQL.

## 💡 Desafíos de Aprendizaje (Lo que aprendí)

### La Integridad Referencial
Uno de los puntos clave fue asegurar que los datos estén conectados correctamente mediante llaves foráneas (`FOREIGN KEY`). Esto evita, por ejemplo, que una mascota se quede "huérfana" sin un dueño asignado o que una atención no tenga un médico responsable.

### El problema de los IDs y las Secuencias
Durante la inserción de los datos iniciales, usé IDs manuales (1, 2, 3). Sin embargo, al usar el tipo de dato `SERIAL` en PostgreSQL, el contador automático de la base de datos no se actualiza solo si metes los números a mano. 

Para solucionar esto y que mi transacción final funcionara, aprendí a usar el comando `setval`, que resincroniza los contadores automáticos:
```sql

SELECT setval('mascota_id_mascota_seq', (SELECT MAX(id_mascota) FROM mascota));

```
### Gestión de Transacciones (Punto 7)
Implementé una transacción (`BEGIN...COMMIT`) para realizar tres acciones de forma atómica:

1. **Registrar una nueva mascota** ("Capitán")
2. **Generar su primera atención médica** vinculada al ID recién creado
3. **Actualizar el teléfono del dueño** correspondiente

Esto asegura que, si algo falla a mitad del proceso, la base de datos no guarde información incompleta, manteniendo la consistencia total del sistema.

---

## 🚀 Instrucciones para Revisión
Para ejecutar este proyecto de forma correcta:

1. **Descarga** el archivo `script.sql`.
2. **Ejecútalo** en tu cliente de PostgreSQL favorito.
3. **Verificación**: Al final del archivo, incluí una **Consulta de Verificación Única** que muestra los resultados de la transacción para facilitar la corrección y asegurar que se cumplan los criterios de la rúbrica.

---
*Evaluación modular realizada de forma individual siguiendo la rúbrica de excelencia de KIBERNUM IT Academy.*