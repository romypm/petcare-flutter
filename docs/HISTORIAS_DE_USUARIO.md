# Documento de Historias de Usuario — Proyecto **PetCare**

> **Propósito del documento:** Definir formalmente el alcance del Producto Mínimo Viable (MVP), la organización del equipo de trabajo, la planificación en **2 Sprints** y el detalle de las **Historias de Usuario (HU)** con sus criterios de aceptación y tareas técnicas listas para trasladar a **Trello** y **GitHub**.

---

## 1. Información General del Proyecto

| Campo | Detalle |
| :--- | :--- |
| **Nombre del proyecto** | **PetCare** — Gestión Digital de Salud y Cuidados de Mascotas |
| **Plataforma** | Aplicación móvil multiplataforma en **Flutter** |
| **Base de datos** | **Firebase** (Firebase Authentication + Cloud Firestore) |
| **Metodología** | Ágil (Scrum adaptado en **2 Sprints**) |
| **Tablero de gestión** | Trello (listas por flujo de trabajo + etiquetas por Sprint e integrante) |
| **Repositorio y ramas** | GitHub (`main` como rama principal estable, `poma` y `flores` como ramas de desarrollo) |

---

## 2. Definición del MVP (Producto Mínimo Viable)

### Problema que resuelve
Los dueños de mascotas suelen llevar el control de vacunas, desparasitaciones, visitas veterinarias y rutinas en carnets físicos o notas sueltas que se pierden con facilidad, provocando olvidos en fechas clave y falta de datos rápidos ante una emergencia.

### Objetivo del MVP
Ofrecer una aplicación móvil donde cada propietario pueda registrar sus mascotas, llevar su historial de vacunas con alertas visuales de vencimiento, consultar próximos cuidados y generar un **Carnet QR de emergencia**.

### Alcance incluido en el MVP (Sprints 1 y 2)
1. **Autenticación y perfil del propietario:** registro, inicio de sesión y teléfono de emergencia.
2. **Gestión de mascotas (CRUD):** creación, listado, detalle, edición y eliminación de mascotas.
3. **Carnet de vacunas e historial médico:** registro de vacunas/consultas y cálculo de estado (*Al día*, *Próxima*, *Vencida*).
4. **Agenda y recordatorios:** vista ordenada de próximos cuidados (vacunas, desparasitación, baño, controles).
5. **Carnet QR de emergencia:** código QR único por mascota con información básica y contacto del dueño.

### Fuera del alcance del MVP (Versión 2.0)
* Tienda de productos o pasarela de pagos.
* Chat en tiempo real con veterinarios.
* Mapa GPS de veterinarias o paseadores.
* Red social o módulo de adopciones comunitarias.

---

## 3. Integrantes, Roles y Ramas de Git

| Integrante | Rama Git | Etiqueta Trello | Roles Asignados | Módulos Principales |
| :--- | :--- | :--- | :--- | :--- |
| **Romina Poma Matías** | `poma` | `Poma` | Líder Técnico / Arquitectura, Firebase Auth & BD, Lógica de Agenda y QR | Setup Flutter + Firebase, Autenticación, Perfil, Recordatorios, Carnet QR |
| **Eva Daniela Flores** | `flores` | `Flores` | Diseño UI/UX, Gestión de Mascotas, Historial Médico y QA | Diseño de interfaz, CRUD Mascotas, Carnet de Vacunas, Estados sanitarios, Pruebas |

> **Flujo de trabajo en Git:** cada integrante trabaja en su propia rama (`poma` o `flores`), realiza commits descriptivos (ej. `feat(hu-03): pantalla de registro de mascota`) y al cerrar cada historia o sprint se integran los cambios hacia `main`.

---

## 4. Estructura Estándar de Cada Historia de Usuario

Cada historia en este documento incluye:
* **ID y Título:** identificador único (`HU-01` a `HU-10`).
* **Sprint y Responsable:** asignación a `Sprint 1` o `Sprint 2` y rama (`poma` / `flores`).
* **Prioridad:** `Alta` (indispensable para el MVP) o `Media` (complemento clave del MVP).
* **Estimación:** puntos de historia (escala Fibonacci: `2, 3, 5, 8`).
* **Narrativa:** *Como [usuario], quiero [acción], para [beneficio].*
* **Criterios de Aceptación:** condiciones verificables (*Dado / Cuando / Entonces*) para dar por terminada la historia.
* **Tareas Técnicas (Checklist para Trello):** subtareas concretas de desarrollo.

---

## 5. Backlog y Planificación por Sprints

### Resumen de Distribución (2 Sprints)

| Sprint | Enfoque | Historias Asignadas | Rama `poma` | Rama `flores` |
| :--- | :--- | :--- | :--- | :--- |
| **Sprint 1** | Base técnica, Autenticación, Perfil y CRUD de Mascotas | `HU-01` a `HU-05` | `HU-01`, `HU-02`, `HU-05` | `HU-03`, `HU-04` |
| **Sprint 2** | Vacunas, Estados Sanitarios, Recordatorios, QR y Cierre | `HU-06` a `HU-10` | `HU-08`, `HU-09`, `HU-10` | `HU-06`, `HU-07`, `HU-10` |

---

## 6. Detalle de Historias de Usuario — Sprint 1

### `HU-01` — Configuración base del proyecto, arquitectura y base de datos
* **Sprint:** Sprint 1 | **Responsable / Rama:** `poma` | **Prioridad:** Alta | **Estimación:** 3 pts
* **Narrativa:** Como desarrollador del equipo, quiero contar con el proyecto Flutter configurado, la estructura de carpetas definida y la conexión a la base de datos lista, para que ambos integrantes puedan trabajar en paralelo sin conflictos.
* **Criterios de Aceptación:**
  * **Dado** que se clona el repositorio, **cuando** se ejecute `flutter pub get`, **entonces** el proyecto debe compilar sin errores.
  * **Dado** el proyecto creado, **cuando** se revise su estructura, **entonces** deben existir las carpetas base (`models`, `screens`, `services`, `widgets`), el tema visual inicial y la conexión configurada con la base de datos.
* **Tareas Técnicas (Trello):**
  * [ ] Crear proyecto Flutter y estructura de carpetas.
  * [ ] Configurar dependencias base en `pubspec.yaml` y conexión a BD.
  * [ ] Definir tema global (colores, tipografía) y rutas iniciales.
  * [ ] Crear ramas `poma` y `flores` en GitHub.

---

### `HU-02` — Registro e inicio de sesión de propietario
* **Sprint:** Sprint 1 | **Responsable / Rama:** `poma` | **Prioridad:** Alta | **Estimación:** 5 pts
* **Narrativa:** Como dueño de mascotas, quiero registrarme e iniciar sesión con mi correo y contraseña, para proteger y sincronizar la información de mis mascotas.
* **Criterios de Aceptación:**
  * **Dado** que un usuario nuevo llena correo, nombre y contraseña válida (mínimo 6 caracteres), **cuando** presiona *Registrarse*, **entonces** se crea su cuenta en la BD y accede a la pantalla principal.
  * **Dado** que un usuario ingresa credenciales incorrectas o campos vacíos, **cuando** intenta iniciar sesión, **entonces** el sistema muestra un mensaje claro de error sin cerrar la app.
  * **Dado** que el usuario ya inició sesión, **cuando** presiona *Cerrar sesión*, **entonces** vuelve a la pantalla de Login.
* **Tareas Técnicas (Trello):**
  * [ ] Diseñar pantallas de Login y Registro.
  * [ ] Implementar validaciones de formulario (correo, contraseña).
  * [ ] Conectar servicio de autenticación con la base de datos.
  * [ ] Implementar cierre de sesión y persistencia de sesión activa.

---

### `HU-03` — Registro y listado de mascotas
* **Sprint:** Sprint 1 | **Responsable / Rama:** `flores` | **Prioridad:** Alta | **Estimación:** 5 pts
* **Narrativa:** Como dueño autenticado, quiero registrar mis mascotas con sus datos básicos y verlas en una lista principal, para tener organizado el perfil de cada una.
* **Criterios de Aceptación:**
  * **Dado** que estoy autenticado, **cuando** lleno el formulario de nueva mascota (nombre, especie, raza, sexo, fecha de nacimiento/edad, peso) y guardo, **entonces** la mascota queda almacenada en la BD asociada a mi usuario y aparece en el listado principal.
  * **Dado** que no tengo mascotas registradas, **cuando** entro al inicio, **entonces** veo un estado vacío amigable con un botón directo para agregar la primera mascota.
* **Tareas Técnicas (Trello):**
  * [ ] Crear modelo `Mascota` (`id`, `userId`, `nombre`, `especie`, `raza`, `sexo`, `peso`, `fechaNacimiento`, `alergias`).
  * [ ] Diseñar pantalla de Home / Listado de mascotas con tarjetas limpias.
  * [ ] Diseñar formulario de creación de mascota con validaciones.
  * [ ] Conectar guardado y lectura en tiempo real/listado desde la BD.

---

### `HU-04` — Detalle, edición y eliminación de mascota
* **Sprint:** Sprint 1 | **Responsable / Rama:** `flores` | **Prioridad:** Alta | **Estimación:** 5 pts
* **Narrativa:** Como dueño, quiero ver el detalle completo de una mascota, actualizar sus datos (como su peso o alergias) o eliminarla si es necesario, para mantener la información siempre al día.
* **Criterios de Aceptación:**
  * **Dado** que selecciono una mascota del listado, **cuando** abro su perfil, **entonces** visualizo todos sus datos y accesos a su carnet médico y QR.
  * **Dado** que modifico el peso o alergias y guardo, **cuando** regreso al detalle, **entonces** los cambios persisten en la BD.
  * **Dado** que presiono *Eliminar mascota*, **cuando** confirmo en el diálogo de seguridad, **entonces** la mascota se elimina de la BD y desaparece del listado.
* **Tareas Técnicas (Trello):**
  * [ ] Diseñar pantalla de Detalle de Mascota (resumen + pestañas/botones de salud y QR).
  * [ ] Habilitar formulario en modo edición precargado.
  * [ ] Implementar diálogo de confirmación y borrado en la BD.

---

### `HU-05` — Perfil del propietario y contacto de emergencia
* **Sprint:** Sprint 1 | **Responsable / Rama:** `poma` | **Prioridad:** Media | **Estimación:** 3 pts
* **Narrativa:** Como dueño, quiero gestionar mi nombre, teléfono de contacto y ciudad en mi perfil, para que esos datos aparezcan en caso de extravío o emergencia de mi mascota.
* **Criterios de Aceptación:**
  * **Dado** que entro a *Mi Perfil*, **cuando** actualizo mi teléfono de emergencia y guardo, **entonces** el dato queda guardado en la BD y disponible para el Carnet QR.
  * **Dado** que el campo teléfono tiene un formato inválido o vacío, **cuando** intento guardar, **entonces** se muestra una advertencia de validación.
* **Tareas Técnicas (Trello):**
  * [ ] Crear modelo `UsuarioPerfil`.
  * [ ] Diseñar pantalla de Perfil de Usuario y edición de teléfono de emergencia.
  * [ ] Persistir actualización de datos en la BD.

---

## 7. Detalle de Historias de Usuario — Sprint 2

### `HU-06` — Registro e historial de vacunas y atenciones médicas
* **Sprint:** Sprint 2 | **Responsable / Rama:** `flores` | **Prioridad:** Alta | **Estimación:** 5 pts
* **Narrativa:** Como dueño, quiero registrar cada vacuna, desparasitación o consulta veterinaria de mi mascota con su fecha aplicada y próxima fecha, para conservar su historial médico completo.
* **Criterios de Aceptación:**
  * **Dado** que estoy en el perfil de una mascota, **cuando** registro un evento médico (tipo, nombre de vacuna/tratamiento, fecha aplicación, próxima fecha, veterinario/notas), **entonces** se guarda en la BD vinculado a esa mascota y se muestra ordenado del más reciente al más antiguo.
  * **Dado** que selecciono eliminar o editar un registro médico, **cuando** confirmo la acción, **entonces** el historial se actualiza correctamente.
* **Tareas Técnicas (Trello):**
  * [ ] Crear modelo `RegistroMedico` (`id`, `mascotaId`, `tipo`, `titulo`, `fechaAplicacion`, `proximaFecha`, `veterinaria`, `notas`).
  * [ ] Diseñar formulario modal o pantalla de nuevo registro médico con selector de fechas.
  * [ ] Listar historial médico por mascota con filtros (*Todas*, *Vacunas*, *Desparasitación*, *Consultas*).

---

### `HU-07` — Estado sanitario automático de vacunas
* **Sprint:** Sprint 2 | **Responsable / Rama:** `flores` | **Prioridad:** Alta | **Estimación:** 3 pts
* **Narrativa:** Como dueño, quiero ver rápidamente mediante colores o etiquetas si una vacuna está al día, próxima a vencer o vencida, para actuar a tiempo antes de que mi mascota quede desprotegida.
* **Criterios de Aceptación:**
  * **Dado** un registro con próxima fecha mayor a 15 días desde hoy, **cuando** se muestre en pantalla, **entonces** tendrá etiqueta verde **Al día**.
  * **Dado** un registro cuya próxima fecha está entre hoy y los próximos 15 días, **cuando** se muestre en pantalla, **entonces** tendrá etiqueta amarilla/naranja **Próxima a vencer**.
  * **Dado** un registro cuya próxima fecha es anterior a hoy, **cuando** se muestre en pantalla, **entonces** tendrá etiqueta roja **Vencida**.
* **Tareas Técnicas (Trello):**
  * [ ] Crear función utilitaria pura para calcular estado sanitario según fecha actual.
  * [ ] Crear widget reutilizable de insignia/chip de estado con colores accesibles.
  * [ ] Mostrar resumen de estado sanitario en la tarjeta de la mascota.

---

### `HU-08` — Agenda general y recordatorios de cuidados
* **Sprint:** Sprint 2 | **Responsable / Rama:** `poma` | **Prioridad:** Alta | **Estimación:** 5 pts
* **Narrativa:** Como dueño, quiero tener una vista de Agenda con todos los cuidados próximos de todas mis mascotas (vacunas, baños, medicación), para no olvidar ninguna actividad pendiente.
* **Criterios de Aceptación:**
  * **Dado** que tengo varias mascotas con próximas fechas o recordatorios creados, **cuando** abro la pestaña *Agenda*, **entonces** veo los pendientes ordenados cronológicamente indicando a qué mascota pertenecen.
  * **Dado** que marco un recordatorio como *Completado*, **cuando** se actualiza el estado, **entonces** pasa a completado en la BD y deja de aparecer como pendiente urgente.
* **Tareas Técnicas (Trello):**
  * [ ] Crear modelo `Recordatorio` (`id`, `userId`, `mascotaId`, `titulo`, `categoria`, `fechaHora`, `completado`).
  * [ ] Diseñar pantalla de Agenda unificada (pendientes vs. completados).
  * [ ] Implementar creación rápida de recordatorio y checkbox de completado.

---

### `HU-09` — Carnet QR de emergencia por mascota
* **Sprint:** Sprint 2 | **Responsable / Rama:** `poma` | **Prioridad:** Media | **Estimación:** 5 pts
* **Narrativa:** Como dueño, quiero generar un código QR único en el perfil de mi mascota con su nombre, alergias, vacunas clave y mi teléfono de contacto, para que cualquier persona o veterinaria pueda consultarlo rápido en una emergencia.
* **Criterios de Aceptación:**
  * **Dado** que abro el detalle de una mascota, **cuando** presiono *Ver Carnet QR*, **entonces** se renderiza un código QR legible con los datos básicos de la mascota y el teléfono de emergencia del dueño.
  * **Dado** que actualizo las alergias de la mascota o el teléfono del dueño, **cuando** vuelvo a abrir el QR, **entonces** el código refleja automáticamente la información actualizada.
* **Tareas Técnicas (Trello):**
  * [ ] Agregar paquete generador de QR en `pubspec.yaml` (ej. `qr_flutter`).
  * [ ] Diseñar tarjeta visual tipo "Carnet Digital de Mascota".
  * [ ] Construir el payload estructurado del QR con datos de mascota + contacto de emergencia.

---

### `HU-10` — Pruebas de integración, revisión de ramas y documentación final del MVP
* **Sprint:** Sprint 2 | **Responsable / Rama:** `poma` y `flores` | **Prioridad:** Alta | **Estimación:** 3 pts
* **Narrativa:** Como equipo de desarrollo, queremos verificar todos los flujos del MVP, unir las ramas `poma` y `flores` en `main` sin errores y actualizar el `README.md`, para entregar un producto estable y documentado.
* **Criterios de Aceptación:**
  * **Dado** el flujo completo (Registro -> Crear mascota -> Agregar vacuna -> Ver Agenda -> Ver Carnet QR), **cuando** se pruebe de inicio a fin, **entonces** no debe presentar fallos ni datos huérfanos.
  * **Dado** el repositorio en GitHub, **cuando** se integren las ramas `poma` y `flores` en `main`, **entonces** el historial debe mostrar los commits de ambos integrantes y un `README.md` actualizado.
* **Tareas Técnicas (Trello):**
  * [ ] Ejecutar pruebas unitarias básicas (cálculo de estado de vacunas, validaciones).
  * [ ] Realizar pruebas manuales de extremo a extremo (checklist QA).
  * [ ] Merge de `poma` y `flores` hacia `main` resolviendo posibles conflictos.
  * [ ] Actualizar `README.md` con capturas, arquitectura e instrucciones de ejecución.

---

## 8. Estructura Sugerida para el Tablero de Trello

Para mantener exactamente la misma organización entre **Trello** y **GitHub**:

* **Listas del tablero:**
  1. `📚 Product Backlog (Historias de Usuario)`
  2. `🏃 Sprint 1 - Por hacer`
  3. `🏃 Sprint 2 - Por hacer`
  4. `⚙️ En progreso`
  5. `🔍 En revisión`
  6. `✅ Hecho`
* **Etiquetas de color:**
  * 🔵 `Poma` (rama `poma`)
  * 🟣 `Flores` (rama `flores`)
  * 🟢 `Sprint 1`
  * 🟠 `Sprint 2`
  * 🔴 `Prioridad Alta`
