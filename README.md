# Base de datos del Hub

### TIP-01: teléfonos y etiquetas personalizadas

La migración `Tip01PhoneLabelsDescription` y el script incremental `023-tip-01-telefonos-etiquetas.sql` agregan descripción opcional y procedencia del nombre del tipo. Los nombres de propiedades especiales conservan su procedencia en JSON; no se transforman los teléfonos históricos. El script se aplicó dos veces en un SQL Server desechable con datos sintéticos y conservó un tipo anterior con descripción nula y personalización desactivada; también se verificaron la restricción de unicidad y el rollback de una actualización. No se aplicó a una base compartida. La API no ejecuta migraciones automáticamente.

## Archivos y responsabilidades

- `Migraciones/` contiene las migraciones de EF Core, sus archivos `.Designer.cs` y el snapshot del modelo. Estos archivos se versionan y son la fuente de las migraciones.
- Los scripts SQL de migración, como `001-auth-01.sql`, se generan desde EF Core, se versionan y se entregan para revisión y aplicación controlada.
- `002-primer-superadmin.sql` es un procedimiento manual de aprovisionamiento inicial; no es una migración de EF y no se ejecuta como parte de la secuencia de scripts de esquema.

## Flujo para cambios de esquema

Cada cambio de esquema debe incluir en el mismo PR los cambios del modelo, la migración EF y su SQL generado:

1. Actualizar las entidades y la configuración de `HubDbContext`.
2. Generar la migración en `Migraciones/` con un nombre descriptivo. Versionar el archivo principal, el `.Designer.cs` y el snapshot actualizado.
3. Generar un script SQL idempotente para el intervalo entre la migración anterior y la nueva. Guardarlo en la raíz del repositorio con un nombre consecutivo y descriptivo; no sobrescribir archivos existentes. El número `002` ya corresponde al aprovisionamiento inicial.
4. Revisar la migración y el SQL para confirmar que reflejan el mismo cambio, incluidas restricciones, índices y posibles pérdidas de datos. Ejecutar las pruebas unitarias y, cuando haya una base de pruebas autorizada, validar el esquema anterior y el nuevo con datos sintéticos.
5. Incluir los archivos en el mismo PR y registrar cómo se verificaron. Para ambientes compartidos, TI revisa y aplica el script conforme al procedimiento autorizado.

No modificar migraciones ni scripts ya aplicados en ambientes compartidos: crear una nueva migración y su script para cualquier corrección. La API no aplica migraciones al arrancar.

### Comandos de ejemplo

Desde la raíz de GMG-FM-HubDatabase_DB, con el SDK .NET 10 y `dotnet-ef` compatible con la versión de EF Core fijada en `../GMG-FM-BackEndHub_APP/backend/Directory.Packages.props`. Verificar con `dotnet ef --version`; los paquetes se restauran usando `../GMG-FM-BackEndHub_APP/backend/NuGet.Config` sin versionar credenciales.

Para listar migraciones conocidas sin conectarse a una base:

```powershell
dotnet ef migrations list --no-connect `
  --project Hub.Migrations.csproj `
  --startup-project Hub.Migrations.csproj
```

Tras cambiar el modelo, este ejemplo crea una migración llamada `AddExampleField`:

```powershell
dotnet ef migrations add AddExampleField `
  --project Hub.Migrations.csproj `
  --startup-project Hub.Migrations.csproj `
  --output-dir Migraciones
```

Después, este ejemplo genera el SQL desde `Auth01Initial` hasta `AddExampleField`. Sustituir esos nombres por la migración anterior y la nueva, y elegir una ruta que no exista:

```powershell
dotnet ef migrations script Auth01Initial AddExampleField `
  --idempotent `
  --project Hub.Migrations.csproj `
  --startup-project Hub.Migrations.csproj `
  --output 003-add-example-field.sql
```

El script generado incluye únicamente el intervalo indicado. Su comprobación de `__EFMigrationsHistory` omite migraciones ya registradas dentro de ese intervalo; no aplica ni verifica automáticamente los prerrequisitos anteriores ni repara diferencias manuales de esquema. Para una base nueva, aplicar en orden todos los scripts de migración requeridos o generar y revisar uno acumulado desde `0`.

Al integrar AUTH-03 y TIP-01 se conservaron ambas migraciones: `20261223143746_Auth03Coverages` y después `20261223210731_Tip01ActivityTypes`. Sus archivos designer conservan los modelos históricos de las ramas en que se generaron; el snapshot actual reúne ambos modelos. Los scripts correspondientes son `006-auth-03-coberturas.sql` y `007-tip-01-tipos-actividad.sql`. El script de TIP-01 se renombró desde `006-tip-01-tipos-actividad.sql` sin modificar su contenido; EF identifica su aplicación por el ID de migración, no por el nombre del archivo. Si un ambiente recibió TIP-01 antes de AUTH-03, revisar su historial y aplicar únicamente las migraciones faltantes mediante el procedimiento autorizado.

### Aplicación y conexión

La migración inicial fue aplicada a la base local de desarrollo `HubFM` en `.\SQLEXPRESS`. La fábrica de diseño `HubDbContextFactory` usa otra conexión, a `HubDesignTime` en `(local)`, para que EF construya el modelo: no asumir que apunta a la base de la aplicación.

Generar migraciones y scripts no aplica cambios a una base. Antes de ejecutar `dotnet ef database update` o un script, comprobar expresamente servidor, base y ambiente. Para una base local autorizada, `dotnet ef database update` admite `--connection` para seleccionar el destino; las conexiones reales y la aplicación en ambientes compartidos requieren validación institucional. No guardar contraseñas ni secretos en comandos versionados o archivos del repositorio.

## Primera cuenta administrativa

`002-primer-superadmin.sql` es el procedimiento manual controlado por TI para la primera cuenta; no incluye valores reales. Requiere un hash compatible generado fuera del script y un correo válido. `UtilidadHash/` genera el hash con el mismo componente del Hub y solicita la contraseña sin mostrarla en una consola interactiva. Desde la raíz de GMG-FM-HubDatabase_DB, restaurar con `dotnet restore UtilidadHash/UtilidadHash.csproj --configfile ../GMG-FM-BackEndHub_APP/backend/NuGet.Config` y ejecutar `dotnet run --no-restore --project UtilidadHash`. El hash también es sensible: no redirigir ni grabar la consola, no guardar el script con valores reales y limpiar la sesión de trabajo conforme a las prácticas de TI. La cuenta debe cambiar la contraseña al iniciar sesión. La entrega segura de la contraseña, la revisión del script y los controles de ejecución deben acordarse antes de usarlo en un ambiente real.

## Identidad y configuración

El índice filtrado limita el correo entre cuentas no desactivadas y usa una intercalación sensible a acentos y sin distinción de mayúsculas. SQL Server puede tener diferencias lingüísticas frente a otras comparaciones Unicode; las direcciones admitidas y las pruebas de igualdad deben validarse contra la instancia real.

La configuración de desarrollo local usa autenticación de Windows para `.\SQLEXPRESS` y `HubFM`; no contiene contraseñas. Para otros ambientes configurar `ConnectionStrings:Hub` y `Cors:AllowedOrigins` de forma apropiada, sin guardar secretos ni archivos de configuración sensibles en el repositorio.

### TIP-02: plantillas y criterios

La migración `Tip02ActivityTemplates` y el script `009-tip-02-criterios-plantillas.sql` sustituyen los arreglos de propiedades por las plantillas `TypeTemplate` y `ActivityTemplate`, incorporan `IsPlaceholder` con valor inicial falso y eliminan las columnas independientes de Compañía. Las propiedades y opciones existentes se conservan; los criterios múltiples o inválidos quedan vacíos para su corrección y no se selecciona uno arbitrariamente. Los valores anteriores de las columnas de Compañía no se conservan, conforme a la decisión del responsable.

El script corresponde exclusivamente al intervalo desde `Rut01ActivityCatalog` hasta `Tip02ActivityTemplates`. Revisar servidor, base y prerrequisitos con TI antes de aplicarlo; el frontend, la API y el esquema de TIP-02 requieren coordinación de versión. La API no ejecuta migraciones automáticamente.

### Integración de migraciones HUB-01 y RUT-03

Las migraciones provienen de ramas independientes y sus identificadores EF están intercalados por fecha. Los scripts se aplican después de `010-rut-02-rutas.sql` en este orden de dependencias: `011-hub-01-cache.sql`, `012-hub-01-cache-progreso.sql`, `013-rut-03-asignaciones.sql`, `014-rut-03-revisiones-operaciones.sql`, `015-rut-03-selecciones.sql` y `016-rut-03-omisiones.sql`. Los scripts de caché de `main` se conservan sin cambios. Los scripts de RUT-03 solo se renombraron para evitar números duplicados; su contenido y sus IDs EF permanecen iguales. Cada script comprueba su propia migración en `__EFMigrationsHistory`; si un ambiente ya recibió alguna, revisar el historial y aplicar únicamente lo que falte.

El orden anterior prioriza los scripts publicados en `main` y respeta las dependencias de cada rama; los IDs EF mantienen su orden cronológico original. Los archivos designer conservan el modelo de la rama en que se crearon y el snapshot combina ambos modelos. Antes de revertir migraciones o generar una nueva, integrar también los modelos de backend y revisar el esquema e historial del ambiente; no asumir que los designers intermedios incluyen los cambios de la otra rama. No se aplican cambios a una base con esta integración.

### HUB-01-CACHE: proyección y recuperación

Las migraciones `Hub01StudentCache` y `Hub01StudentCacheProgress` corresponden a los scripts incrementales idempotentes `011-hub-01-cache.sql` y `012-hub-01-cache-progreso.sql`, respectivamente. Deben revisarse y aplicarse en ese orden después de `Rut02Routes`; el segundo agrega el cursor del último objetivo confirmado para recuperar un barrido sin duplicar sus conteos. La API actualizada requiere ambos cambios de esquema y no los aplica al iniciar. La aplicación en ambientes compartidos y el uso de datos reales requieren el procedimiento y las validaciones institucionales correspondientes.

### RUT-03: persistencia parcial de asignaciones

La migración `20261228224436_Rut03AssignmentPersistence` y el script `013-rut-03-asignaciones.sql` agregan asignaciones de ruta y actividad, vínculos y exclusiones, con índices filtrados y claves de pertenencia. Se aplicaron dos veces en una base descartable SQL Server con datos sintéticos; no se aplicaron a una base compartida. La confirmación, revisiones y operaciones están implementadas en código local; las fuentes y validaciones institucionales siguen pendientes y la migración por sí sola no habilita la funcionalidad.

Las claves compuestas preservan la correspondencia histórica de actividad y tipo: una actividad con asignaciones no puede cambiar de tipo mientras existan las referencias. Coordinar esta restricción con futuras operaciones de catálogo y no alterar scripts ni migraciones previos. Antes de aplicar en otro ambiente, revisar el historial, el script y los requisitos de integración según el procedimiento de TI.

La migración posterior `20261228225825_Rut03DurableWorkflow` y el script idempotente `014-rut-03-revisiones-operaciones.sql` agregan revisiones, propuestas por negocio, operaciones y resultados. Se aplicaron dos veces solo en SQL sintético. La identidad idempotente requiere que todos los escritores utilicen el bloqueo SQL de aplicación por actor y huella y comparen la clave completa; el índice de huella deliberadamente no es único para manejar colisiones. La consulta con reautorización y el resultado durable de denegación individual se probaron con una fuente de negocio sintética; la fuente productiva permanece deshabilitada por defecto y requiere validación institucional.

### RUT-03: selecciones y omisiones

Las migraciones `20261229001030_Rut03RouteSelections` y `20261229002152_Rut03PreviewOmissions` y sus scripts idempotentes `015-rut-03-selecciones.sql` y `016-rut-03-omisiones.sql` agregan la selección versionada por actor y el código de omisión de cada negocio en una revisión. Se generaron a partir del modelo y se aplicaron dos veces en SQL Server aislado con datos sintéticos. También se probaron selección concurrente y omisiones durables; faltan validaciones integrales y coordinación con TI antes de cualquier despliegue; la API no ejecuta migraciones automáticamente.

### SEG-01 y SEG-02: resultados individuales

Las migraciones `20261229191235_Seg01Seg02ActivityResults` y `20261229191504_Seg01ClosedSyncCapability` y los scripts incrementales `018-seg-01-seg-02-resultados.sql` y `019-seg-01-capacidad-sincronizacion.sql` preparan resultado único por asignación, revisiones y una guardia compartida para la capacidad de sincronización. Los scripts se renombraron sin alterar su contenido para dejar `017-rut-05-retiros.sql` antes; EF identifica las migraciones por su ID. Los archivos designer conservan sus modelos históricos de origen y el snapshot reúne ambos modelos. Los scripts son idempotentes por historial de EF y requieren que las migraciones anteriores ya estén aplicadas. Su generación no aplica cambios a ninguna base; la ejecución idempotente y las carreras deben verificarse en SQL descartable autorizado antes de un despliegue controlado.

La migración de capacidad no inserta ninguna declaración de ausencia: si falta el estado institucional, la API falla cerrada. La declaración de capacidad cerrada solo puede establecerse después de verificar autoritativamente que no existe vía de envío activa ni confirmaciones previas o importadas. Activar SEG-04 o importar confirmaciones exige adquirir el mismo bloqueo sobre `ACTIVITY_SYNC_CAPABILITY` en la transacción, cambiar el estado y sustituir la guardia cerrada por un proveedor confiable de evidencia. No habilitar el envío si ese protocolo no está implementado y verificado.

### Corrección del singleton y envío individual SEG-04

La migración `20261230005137_Seg01InitializeSyncCapability` y el script `020-seg01-inicializacion-capacidad.sql` insertan `Id = 1, State = 1` solo si la fila falta; una fila existente se conserva. La reversión de la migración no elimina el singleton. Como se controla por historial EF, volver a ejecutar el script después de aplicar la migración no recrea una fila eliminada posteriormente.

Las migraciones `Seg04ActivitySend` y `Seg04SendEvidenceIntegrity` y el script incremental `021-seg-04-envios.sql` agregan solicitudes, barreras y evidencia, con referencias que vinculan la evidencia a la asignación y versión de resultado. Los scripts `020` y `021` se aplicaron en ese orden a la base local `HubFM` en `.\SQLEXPRESS` y se ejecutaron una segunda vez sin errores; el singleton existente conservó su estado. Siguen pendientes las pruebas de carreras en SQL descartable autorizado y la aplicación en otros ambientes mediante el procedimiento de despliegue acordado. La inicialización del singleton no demuestra por sí sola ausencia de envíos históricos ni habilita SEG-04.


### REP-02: período de permanencia en caché

La migración Rep02CachePeriod y el script incremental 022-rep-02-cache-periodo.sql agregan la cobertura del período a STUDENT_CRM_CACHE. Los registros existentes inician con PeriodRead en falso; una lectura confirmada vacía se distingue de un campo aún no leído. La fecha del último éxito y los metadatos de fallo se conservan por separado de los demás campos del negocio.

Los artefactos fueron generados con EF Core 10.0.16 y revisados contra el snapshot. A solicitud del usuario, el script 022 se aplicó el 2026-12-30 en la base local HubFM de .\SQLEXPRESS. Se verificaron las cinco columnas, el historial EF y que los 12 registros existentes conservan PeriodRead en falso. No se ha ejecutado dos veces en una base SQL descartable autorizada ni se ha aplicado en otros ambientes. La opción del reporte está habilitada para este usuario mediante User Secrets en Development; el valor predeterminado permanece deshabilitado. El uso con datos reales sigue sujeto a HUB-01-D02 y las validaciones pendientes.
