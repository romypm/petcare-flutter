# PetCare — Gestión Digital de Salud y Cuidados de Mascotas

Aplicación móvil desarrollada en **Flutter** con **Firebase** (Authentication + Cloud Firestore) para administrar los perfiles médicos, vacunas, recordatorios y carnet QR de emergencia de las mascotas.

---

## 1. Definición del MVP (Producto Mínimo Viable)

### Problema que resuelve
Los dueños de mascotas suelen registrar vacunas, desparasitaciones y consultas en carnets de papel o notas dispersas que se pierden fácilmente, generando olvidos en fechas clave y falta de datos rápidos ante una emergencia.

### Alcance del MVP (2 Sprints)
1. **Autenticación y perfil del propietario:** registro, inicio de sesión y teléfono de emergencia.
2. **Gestión de mascotas (CRUD):** creación, listado, detalle, edición y eliminación de mascotas.
3. **Carnet de vacunas e historial médico:** registro de vacunas/consultas y estado visual (*Al día*, *Próxima a vencer*, *Vencida*).
4. **Agenda y recordatorios:** vista cronológica de próximos cuidados (vacunas, desparasitación, baño, medicación).
5. **Carnet QR de emergencia:** código QR por mascota con datos médicos básicos y teléfono del propietario.

### Fuera del alcance del MVP (Versión 2.0)
* Tienda online y pasarela de pagos.
* Chat en tiempo real con veterinarios.
* Mapa GPS de veterinarias o paseadores.
* Red social o adopciones comunitarias.

---

## 2. Integrantes, Roles y Ramas de Trabajo

| Integrante | Rama Git | Roles Asignados | Módulos Responsables |
| :--- | :--- | :--- | :--- |
| **Romina Poma Matías** | `poma` | Líder Técnico / Arquitectura, Firebase Auth & Firestore, Lógica de Agenda y QR | Setup Flutter + Firebase, Autenticación (`HU-02`), Perfil (`HU-05`), Agenda (`HU-08`), Carnet QR (`HU-09`) |
| **Eva Daniela Flores** | `flores` | Diseño UI/UX, Gestión de Mascotas, Historial Médico y QA | Diseño visual, CRUD Mascotas (`HU-03`, `HU-04`), Vacunas (`HU-06`), Estado sanitario (`HU-07`), Pruebas (`HU-10`) |

---

## 3. Planificación en 2 Sprints e Historias de Usuario

El detalle completo (criterios de aceptación, estimación y tareas técnicas) está disponible en:
- [docs/HISTORIAS_DE_USUARIO.md](docs/HISTORIAS_DE_USUARIO.md)

* **Sprint 1:** `HU-01` a `HU-05` (Configuración base, Login/Registro, CRUD Mascotas, Perfil de emergencia).
* **Sprint 2:** `HU-06` a `HU-10` (Carnet de vacunas, Estados sanitarios, Agenda/Recordatorios, Carnet QR y Cierre del MVP).

---

## 4. Estructura del Proyecto Flutter

```text
lib/
├── main.dart         # Punto de entrada de la aplicación PetCare
├── models/           # Modelos de datos (Usuario, Mascota, RegistroMedico, Recordatorio)
├── screens/          # Pantallas principales organizadas por módulo
├── services/         # Servicios de Firebase (Auth, Firestore)
├── utils/            # Utilidades y cálculo de estados de vacunas
└── widgets/          # Componentes visuales reutilizables
docs/
└── HISTORIAS_DE_USUARIO.md
```

---

## 5. Flujo de Trabajo en Git

* `main`: rama principal estable (código integrado y verificado).
* `poma`: rama de trabajo de **Romina Poma Matías**.
* `flores`: rama de trabajo de **Eva Daniela Flores**.

### Comandos básicos para trabajar en tu rama
```bash
git clone https://github.com/romypm/petcare-flutter.git
cd petcare-flutter
git checkout poma    # o: git checkout flores
```

---

## 6. Requisitos y Ejecución Local

1. Tener instalado **Flutter SDK** (`>= 3.x`).
2. Instalar dependencias:
   ```bash
   flutter pub get
   ```
3. Ejecutar la aplicación:
   ```bash
   flutter run
   ```
