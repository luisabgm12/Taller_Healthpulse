# Reflexión Arquitectónica

## Modularidad
El sistema se dividio en varias tablas, donde cada una cumple una función específica. Por ejemplo, hay una tabla solo para pacientes, otra para médicos, otra para citas, etc.

Esto es importante ya que nos permite que el sistema sea más organizado y fácil de manejar, ya que si en el futuro se quiere mejorar una parte como el monitoreo de signos vitales se puede hacer sin afectar las demás.

## Acoplamiento
La tabla mas importante del sistema es citas_medicas ya que esta conecta a los pacientes con los médicos.

Si esta tabla llega a cambiar puede afectar otras partes como las historias clínicas, por esta razon se diseño con cuidado y con relaciones bien definidas, para evitar errores y mantener el sistema estable.

## Cohesión
Cada tabla tiene una función clara y no se mezcla información.

Por ejemplo, el diagnostico no se guarda en la tabla de citas sino en la tabla de historias clínicas. Esto nos ayuda a tener un mejor orden y tambien a que sea más fácil de entender y modificar en el futuro.


## Integridad
Se uso RESTRICT en las relaciones para evitar que se borren datos importantes.

Ejemplo:
* No se puede eliminar un paciente si tiene citas registradas
* No se puede eliminar un médico si tiene citas asociadas

Esto es importante en el sistema de salud, porque la información debe mantenerse y no perderse fácilmente.
