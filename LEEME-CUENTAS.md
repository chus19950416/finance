# Mis Finanzas con cuentas de usuario

Cada persona crea su cuenta (correo y contrasena) y sus datos se guardan en la nube,
para entrar desde cualquier dispositivo. Sin internet la app sigue funcionando y
sincroniza cuando vuelve la conexion.

## 1. Crear la base de datos (gratis)
1. Entra a https://supabase.com y crea un proyecto.
2. Abre **SQL Editor**, pega el contenido de `supabase.sql` y pulsa **Run**.
   (Esto hace que cada usuario solo pueda ver sus propios datos.)

## 2. Conectar la app
1. En Supabase: **Project Settings > API**. Copia **Project URL** y la clave **anon public**.
2. Pegalas en `config.js`.

## 3. Ajustes de correo (opcional pero recomendado)
- **Authentication > Providers > Email**: si quieres que la gente entre sin confirmar el correo,
  desactiva "Confirm email". Si lo dejas activo, el usuario recibe un correo para confirmar su cuenta.
- **Authentication > URL Configuration**: en **Site URL** pon la direccion de tu app en Vercel.

## 4. Publicar
Reemplaza en tu repositorio de GitHub los archivos por los de esta carpeta
(`index.html`, `config.js`, `supabase.sql`). Vercel publica solo.

## Cosas a tener en cuenta
- Si `config.js` esta vacio, la app funciona sin cuentas, guardando solo en el dispositivo.
- La primera vez que alguien entra con datos ya guardados en ese dispositivo, esos datos pasan a su cuenta.
- Si dos dispositivos editan sin conexion a la vez, gana el cambio mas reciente.
- Todavia no hay "olvide mi contrasena" dentro de la app: se puede restablecer desde el panel de Supabase.
