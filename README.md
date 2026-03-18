# Taller HealthPulse - Luisa Garzon

## Objetivo
* Diseñar e implementar una infraestructura de datos modular, cohesiva y con acoplamiento controlado para un entorno de salud.  

Durante el desarrollo del taller, primero se identificaron las necesidades del sistema, como el manejo de pacientes, médicos, citas, historias clínicas y el monitoreo de signos vitales. Luego se realizó el modelo de datos utilizando DBML aqui organizamos las tablas y relaciones, seguido a esto se realizo el DDL en PostgreSQL, se crearon las tablas con las respectivas reglas para que la información fuera correcta y esté bien relacionada. Tambien se hizo una prueba con informacion de ejemplo para comprobar que todo funciona correctamente.

## Entidades
* pacientes: Almacena la información basica de cada paciente  
* medicos: Guarda los datos de los profesionales de la salud  
* citas_medicas: Relaciona pacientes con médicos y registra cada atención  
* historias_clinicas: Contiene el diagnostico y tratamiento de cada cita  
* monitoreo_signos_vitales: Guarda registros de salud como temperatura y frecuencia cardíaca

## Archivos
* healthpulse.sql: Código para crear la base de datos en PostgreSQL  
* healthpulse.dbml: Codigo del diagrama del sistema DBML  
* diagrama_dbml.png: Imagen del diagrama del sistema  
* reflexion_arquitectonica.md: Analisis final

